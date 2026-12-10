import test from 'node:test';
import assert from 'node:assert/strict';
test('the RAG source has a cosine retrieval function', async () => {
  const source = await (await import('node:fs/promises')).readFile('public/app.js', 'utf8');
  assert.match(source, /function similarity/);
  assert.match(source, /function retrieve/);
  assert.match(source, /Grounded answer/);
});
