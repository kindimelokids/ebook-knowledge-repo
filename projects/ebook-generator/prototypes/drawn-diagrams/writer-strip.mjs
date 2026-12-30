// Card p4-adr-drawn-diagrams.f1-writer-rollout (AC3). No dependencies. Three pieces, each a copy of what it models:
//   schema12(book11)              ADR 0014's proposed schema 1.2: an optional `diagram` beside a course section's `figure`,
//                                 and the rule "a section with a diagram has figure null" as if/then (schema-check.ts
//                                 ENFORCES if/then; it neither enforces nor allows dependentSchemas).
//   writerChapterSchema(book, s)  ebook-app writer/schemas.ts:44-53 at origin/master c6cbc2b: clone the course chapter
//                                 items, drop `openerImage`, require `intro`, then strip the section keys in `s`.
//   writerHowToSchema(book, s)    writer/schemas.ts:146-152 on card/p6-f05-03-write-how-to-book at 95d10b1: clone the
//                                 how-to chapter items, strip the step keys in `s`, add `figureDescription`.
//                                 Not copied in either: the Mcq tweaks and the ordered extras, which touch no place.
//   writerSchemas(book, s)        every writer schema that clones a book-schema place, by name.
//   strictSchema(schema)          book-model/schema-check.ts:336-375 at c6cbc2b: keep only strict keywords, inline $ref,
//                                 oneOf as anyOf, const as enum, and every property of an object required.

export function schema12(book11) {
  const book = structuredClone(book11);
  const d = book.$defs;
  d.DiagramFigure = {
    type: 'object', additionalProperties: false, required: ['diagram', 'caption'],
    properties: { diagram: { $ref: '#/$defs/Diagram' }, caption: { $ref: '#/$defs/Text' } },
  };
  d.Diagram = {
    type: 'object', additionalProperties: false, required: ['kind', 'params'],
    properties: {
      kind: { type: 'string', pattern: '^[a-z][a-z0-9-]{1,47}$' },
      params: { type: 'object' },
      labels: { type: 'object', additionalProperties: { $ref: '#/$defs/Text' } },
    },
  };
  for (const place of [d.CourseBody.properties.chapters.items.properties.sections.items,
    d.HowToBody.properties.chapters.items.properties.steps.items]) {
    place.properties.diagram = { $ref: '#/$defs/DiagramFigure' };
    place.if = { required: ['diagram'] };
    place.then = { properties: { figure: { type: 'null' } } };
  }
  return book;
}

// What today's writer strips from a section, and what the schema card adds to it until the writer's own diagram card.
export const STRIP_TODAY = { properties: ['figure'], keywords: [] };
export const STRIP_UNTIL_WRITER_CARD = { properties: ['figure', 'diagram'], keywords: ['if', 'then'] };

const withDefs = (node, defs) => { // writer/schemas.ts:8-20: only the $defs the node reaches
  const needed = new Set();
  const scan = (value) => {
    for (const [, name] of JSON.stringify(value).matchAll(/"\$ref":"#\/\$defs\/([^"]+)"/g)) {
      if (!needed.has(name)) { needed.add(name); scan(defs[name]); }
    }
  };
  scan(node);
  return { ...node, $defs: Object.fromEntries([...needed].map((name) => [name, defs[name]])) };
};

export function writerChapterSchema(book, strip) {
  const defs = structuredClone(book.$defs);
  const chapter = structuredClone(defs.CourseBody.properties.chapters.items);
  chapter.required = [...chapter.required.filter((k) => k !== 'openerImage'), 'intro'];
  delete chapter.properties.openerImage;
  stripPlace(chapter.properties.sections.items, strip);
  return withDefs(chapter, defs);
}

const stripPlace = (place, strip) => {
  place.required = place.required.filter((k) => !strip.properties.includes(k));
  for (const k of strip.properties) delete place.properties[k];
  for (const k of strip.keywords) delete place[k];
};

const text = { $ref: '#/$defs/Text' };
export function writerHowToSchema(book, strip) {
  const defs = structuredClone(book.$defs);
  const chapter = structuredClone(defs.HowToBody.properties.chapters.items);
  const step = chapter.properties.steps.items;
  stripPlace(step, strip);
  step.required = [...step.required, 'figureDescription'];
  step.properties.figureDescription = { ...text, description: "What the step's picture shows, for the picture maker; not printed." };
  return withDefs(chapter, defs);
}

export const writerSchemas = (book, strip) => ({ chapterSchema: writerChapterSchema(book, strip), howToSchema: writerHowToSchema(book, strip) });

const STRICT_KEYS = new Set(['type', 'enum', 'items', 'properties', 'required', 'additionalProperties', 'anyOf', 'description']);
const resolve = (root, ref) => ref.replace(/^#\//, '').split('/').reduce((n, k) => (n == null ? n : n[k]), root);

export function strictSchema(schema) {
  const following = [];
  const walk = (node) => {
    if (Array.isArray(node)) return node.map(walk);
    if (node === null || typeof node !== 'object') return node;
    const source = { ...node };
    if (typeof source.$ref === 'string') {
      const ref = source.$ref;
      if (following.includes(ref)) throw new Error(`strict mode cannot send a recursive schema ($ref ${ref}).`);
      const target = resolve(schema, ref);
      delete source.$ref;
      following.push(ref);
      try { return walk({ ...(target && typeof target === 'object' ? target : {}), ...source }); } finally { following.pop(); }
    }
    if (source.oneOf && !source.anyOf) source.anyOf = source.oneOf;
    if (source.const !== undefined && !source.enum) source.enum = [source.const];
    const out = {};
    for (const [key, v] of Object.entries(source)) {
      if (!STRICT_KEYS.has(key)) continue;
      out[key] = key === 'properties' ? Object.fromEntries(Object.entries(v).map(([k, p]) => [k, walk(p)])) : walk(v);
    }
    if (out.type === 'object' && out.properties) { out.required = Object.keys(out.properties); out.additionalProperties = false; }
    return out;
  };
  return walk(schema);
}

// The schema card's rule, for any writer schema: no `diagram` key, required entry or leftover if/then anywhere.
export function assertNoDiagramAnywhere(schema, name = 'the writer schema') {
  if (JSON.stringify(schema).includes('"diagram"')) throw new Error(`${name} names diagram`);
}

// The course-only check of the first round: the writer's schema, in either mode, must not name `diagram` anywhere until the writer's card.
export function assertNoDiagram(schema) {
  const section = schema.properties.sections.items;
  if ('diagram' in (section.properties ?? {})) throw new Error('the writer schema offers diagram');
  if ((section.required ?? []).includes('diagram')) throw new Error('the writer schema requires diagram');
  if (JSON.stringify(section).includes('"diagram"')) throw new Error('the writer schema still names diagram (an if/then left behind)');
}
