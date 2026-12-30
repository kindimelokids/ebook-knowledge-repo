// Card p4-adr-drawn-diagrams.f1-writer-rollout (AC3). No dependencies. Three pieces, each a copy of what it models:
//   schema12(book11)              ADR 0014's proposed schema 1.2: an optional `diagram` beside a course section's `figure`,
//                                 and the rule "a section with a diagram has figure null" as if/then (schema-check.ts
//                                 ENFORCES if/then; it neither enforces nor allows dependentSchemas).
//   writerChapterSchema(book, s)  ebook-app writer/schemas.ts:44-53 at origin/master c6cbc2b: clone the course chapter
//                                 items, drop `openerImage`, require `intro`, then strip the section keys in `s`.
//                                 Not copied: the Mcq answer tweak and the ordered extras, which touch no section.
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
  const section = d.CourseBody.properties.chapters.items.properties.sections.items;
  section.properties.diagram = { $ref: '#/$defs/DiagramFigure' };
  section.if = { required: ['diagram'] };
  section.then = { properties: { figure: { type: 'null' } } };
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
  const section = chapter.properties.sections.items;
  section.required = section.required.filter((k) => !strip.properties.includes(k));
  for (const k of strip.properties) delete section.properties[k];
  for (const k of strip.keywords) delete section[k];
  return withDefs(chapter, defs);
}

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

// The regression check: the writer's schema, in either mode, must not name `diagram` anywhere until the writer's card.
export function assertNoDiagram(schema) {
  const section = schema.properties.sections.items;
  if ('diagram' in (section.properties ?? {})) throw new Error('the writer schema offers diagram');
  if ((section.required ?? []).includes('diagram')) throw new Error('the writer schema requires diagram');
  if (JSON.stringify(section).includes('"diagram"')) throw new Error('the writer schema still names diagram (an if/then left behind)');
}
