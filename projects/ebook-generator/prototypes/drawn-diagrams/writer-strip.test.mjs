// node --test writer-strip.test.mjs   (no dependencies, no Typst). Card p4-adr-drawn-diagrams.f1-writer-rollout, AC3.
// Applies ADR 0014's proposed schema 1.2 to the book schema (architecture/book-schema.json, byte-identical to the app's
// src/modules/book-model/book-schema.json at ebook-app origin/master c6cbc2b), then the writer's own clone and strip
// (writer/schemas.ts:44-53 at c6cbc2b) and strict mode's every-property-required rule (book-model/schema-check.ts:361-373).
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { schema12, writerChapterSchema, strictSchema, STRIP_TODAY, STRIP_UNTIL_WRITER_CARD, assertNoDiagram } from './writer-strip.mjs';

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
