// node --test writer-strip.test.mjs   (no dependencies, no Typst). Card p4-adr-drawn-diagrams.f1-writer-rollout, AC3.
// Applies ADR 0014's proposed schema 1.2 to the book schema (architecture/book-schema.json, byte-identical to the app's
// src/modules/book-model/book-schema.json at ebook-app origin/master c6cbc2b), then the writer's own clone and strip
// (writer/schemas.ts:44-53 at c6cbc2b; the how-to writer's writer/schemas.ts:146-152 on card/p6-f05-03-write-how-to-book at
// 95d10b1) and strict mode's every-property-required rule (book-model/schema-check.ts:361-373).
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { schema12, writerChapterSchema, writerHowToSchema, writerSchemas, strictSchema, STRIP_TODAY, STRIP_UNTIL_WRITER_CARD, assertNoDiagram, assertNoDiagramAnywhere } from './writer-strip.mjs';

const book11 = JSON.parse(readFileSync(new URL('../../architecture/book-schema.json', import.meta.url), 'utf8'));
const book12 = schema12(book11);
const sectionOf = (chapter) => chapter.properties.sections.items;

test('schema 1.2 adds diagram to a course section as an optional field, and the figure-must-be-null rule as if/then', () => {
  const s = book12.$defs.CourseBody.properties.chapters.items.properties.sections.items;
  assert.ok(s.properties.diagram);
  assert.equal(s.required.includes('diagram'), false);
  assert.deepEqual(s.if, { required: ['diagram'] });
  assert.deepEqual(s.then, { properties: { figure: { type: 'null' } } });
  assert.equal(JSON.stringify(book12).includes('dependentSchemas'), false); // known-issues-adr §ADR 0014 r2 f2: if/then, not dependentSchemas
  assert.deepEqual(book11.$defs.CourseBody.properties.chapters.items.properties.sections.items.required, s.required); // 1.1 status kept
});

test('the defect: today\'s writer strip (figure only) offers diagram as soon as schema 1.2 ships', () => {
  const chapter = writerChapterSchema(book12, STRIP_TODAY);
  assert.ok(sectionOf(chapter).properties.diagram, 'JSON mode: diagram is in the prompt schema');
  const strict = strictSchema(chapter);
  assert.ok(sectionOf(strict).required.includes('diagram'), 'strict mode: diagram becomes required');
  assert.throws(() => assertNoDiagram(chapter), /diagram/); // the regression check fails without the strip
  assert.throws(() => assertNoDiagram(strict), /diagram/);
});

test('with the strip the schema card ships (diagram, if, then), neither mode offers or requires diagram', () => {
  const chapter = writerChapterSchema(book12, STRIP_UNTIL_WRITER_CARD);
  assertNoDiagram(chapter);
  const s = sectionOf(chapter);
  assert.equal('if' in s || 'then' in s, false);
  const strict = strictSchema(chapter);
  assertNoDiagram(strict);
  assert.deepEqual(sectionOf(strict).required, ['heading', 'paragraphs', 'callouts']); // figure and diagram both absent
});

test('the strip changes nothing on schema 1.1: the writer schema is what today\'s code builds', () => {
  assert.deepEqual(writerChapterSchema(book11, STRIP_UNTIL_WRITER_CARD), writerChapterSchema(book11, STRIP_TODAY));
});

const stepOf = (chapter) => chapter.properties.steps.items;

test('schema 1.2 adds diagram to a how-to step too, optional, with the same if/then', () => {
  const st = book12.$defs.HowToBody.properties.chapters.items.properties.steps.items;
  assert.ok(st.properties.diagram);
  assert.equal(st.required.includes('diagram'), false);
  assert.deepEqual(st.if, { required: ['diagram'] });
  assert.deepEqual(st.then, { properties: { figure: { type: 'null' } } });
});

test('the defect, how-to: a figure-only strip offers diagram in JSON mode and requires it in strict mode', () => {
  const chapter = writerHowToSchema(book12, STRIP_TODAY);
  assert.ok(stepOf(chapter).properties.diagram);
  assert.ok('if' in stepOf(chapter));
  assert.deepEqual(stepOf(strictSchema(chapter)).required, ['title', 'text', 'diagram', 'figureDescription']); // as round 1 reproduced
  assert.throws(() => assertNoDiagramAnywhere(chapter), /diagram/);
  assert.throws(() => assertNoDiagramAnywhere(strictSchema(chapter)), /diagram/);
});

test('with the schema card\'s strip, the how-to step schema neither offers nor requires diagram', () => {
  const chapter = writerHowToSchema(book12, STRIP_UNTIL_WRITER_CARD);
  assertNoDiagramAnywhere(chapter);
  assertNoDiagramAnywhere(strictSchema(chapter));
  assert.deepEqual(stepOf(strictSchema(chapter)).required, ['title', 'text', 'figureDescription']);
});

test('the schema card\'s rule: no writer schema, in JSON or strict mode, contains diagram (and the rule fails without the strip)', () => {
  const all = writerSchemas(book12, STRIP_UNTIL_WRITER_CARD);
  assert.deepEqual(Object.keys(all).sort(), ['chapterSchema', 'howToSchema']); // every writer schema that clones a book-schema place
  for (const [name, sch] of Object.entries(all)) {
    assertNoDiagramAnywhere(sch, name);
    assertNoDiagramAnywhere(strictSchema(sch), `${name} (strict)`);
  }
  for (const [name, sch] of Object.entries(writerSchemas(book12, STRIP_TODAY)))
    assert.throws(() => assertNoDiagramAnywhere(sch, name), /diagram/, `${name} with a figure-only strip`);
});
