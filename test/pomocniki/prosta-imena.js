// Prosta imena modula (reference, ki se v modulu ne razrešijo: globalna imena brskalnika ali napake) za drevo acorn.
// test/jedro/app-sestava.test.js: ime, ki je v delu app.js prosto (globalno), ne sme biti v sestavljenem /app.js
// deklarirano na vrhu drugega dela (server/jedro/sestava-app.js), sicer bi se nanj nanašalo drugače kot prej.
import * as acorn from "acorn";

export const razcleni = (src) => acorn.parse(src, { ecmaVersion: "latest", sourceType: "module", locations: true });

function patNames(p, out = []) {
  if (!p) return out;
  switch (p.type) {
    case "Identifier": out.push(p.name); break;
    case "ObjectPattern": for (const q of p.properties) patNames(q.type === "RestElement" ? q.argument : q.value, out); break;
    case "ArrayPattern": for (const q of p.elements) patNames(q, out); break;
    case "RestElement": patNames(p.argument, out); break;
    case "AssignmentPattern": patNames(p.left, out); break;
  }
  return out;
}
// Deklaracije var v funkciji (ne prečka gnezdenih funkcij).
function varNames(node, out) {
  if (!node || typeof node.type !== "string") return;
  if (/Function/.test(node.type)) return;
  if (node.type === "VariableDeclaration" && node.kind === "var") for (const d of node.declarations) patNames(d.id, out);
  for (const k in node) {
    if (k === "loc") continue;
    const v = node[k];
    if (Array.isArray(v)) v.forEach((x) => x && typeof x.type === "string" && varNames(x, out));
    else if (v && typeof v.type === "string") varNames(v, out);
  }
}
function blockDecls(stmts) {
  const out = [];
  for (const s of stmts) {
    if (s.type === "VariableDeclaration" && s.kind !== "var") for (const d of s.declarations) patNames(d.id, out);
    else if ((s.type === "FunctionDeclaration" || s.type === "ClassDeclaration") && s.id) out.push(s.id.name);
    else if (s.type === "ImportDeclaration") for (const sp of s.specifiers) out.push(sp.local.name);
    else if ((s.type === "ExportNamedDeclaration" || s.type === "ExportDefaultDeclaration") && s.declaration) {
      const d = s.declaration;
      if (d.type === "VariableDeclaration") for (const x of d.declarations) patNames(x.id, out);
      else if (d.id) out.push(d.id.name);
    }
  }
  return out;
}

// free: Map ime -> [vrstice]; scopes: seznam množic.
export function prostaImena(root, initialScopes = []) {
  const free = new Map();
  const add = (n, line) => { if (!free.has(n)) free.set(n, []); free.get(n).push(line); };
  const has = (scopes, n) => scopes.some((s) => s.has(n));
  function ref(id, scopes) { if (!has(scopes, id.name)) add(id.name, id.loc.start.line); }
  function pattern(p, scopes) { // reference v vzorcih: privzete vrednosti, izračunani ključi
    if (!p) return;
    switch (p.type) {
      case "ObjectPattern": for (const q of p.properties) { if (q.type === "RestElement") pattern(q.argument, scopes); else { if (q.computed) walk(q.key, scopes); pattern(q.value, scopes); } } break;
      case "ArrayPattern": for (const q of p.elements) pattern(q, scopes); break;
      case "RestElement": pattern(p.argument, scopes); break;
      case "AssignmentPattern": pattern(p.left, scopes); walk(p.right, scopes); break;
      case "MemberExpression": walk(p, scopes); break; // cilj prirejanja
      case "Identifier": break;
    }
  }
  function assignTarget(p, scopes) { // levi del prirejanja / for-in: identifikatorji so reference
    if (!p) return;
    switch (p.type) {
      case "Identifier": ref(p, scopes); break;
      case "ObjectPattern": for (const q of p.properties) { if (q.type === "RestElement") assignTarget(q.argument, scopes); else { if (q.computed) walk(q.key, scopes); assignTarget(q.value, scopes); } } break;
      case "ArrayPattern": for (const q of p.elements) assignTarget(q, scopes); break;
      case "RestElement": assignTarget(p.argument, scopes); break;
      case "AssignmentPattern": assignTarget(p.left, scopes); walk(p.right, scopes); break;
      default: walk(p, scopes);
    }
  }
  function fn(node, scopes) {
    const s = new Set();
    if (node.type === "FunctionExpression" && node.id) s.add(node.id.name);
    for (const p of node.params) patNames(p, [...[]]).forEach((n) => s.add(n));
    if (node.type !== "ArrowFunctionExpression") s.add("arguments");
    if (node.body.type === "BlockStatement") { const v = []; varNames(node.body, v); v.forEach((n) => s.add(n)); }
    const inner = [...scopes, s];
    for (const p of node.params) pattern(p, inner);
    if (node.body.type === "BlockStatement") block(node.body.body, inner); else walk(node.body, inner);
  }
  function block(stmts, scopes) {
    const inner = [...scopes, new Set(blockDecls(stmts))];
    for (const st of stmts) walk(st, inner);
  }
  function walk(node, scopes) {
    if (!node) return;
    switch (node.type) {
      case "Program": { const v = []; varNames(node, v); block(node.body, [...scopes, new Set(v)]); return; }
      case "Identifier": ref(node, scopes); return;
      case "FunctionDeclaration": case "FunctionExpression": case "ArrowFunctionExpression": fn(node, scopes); return;
      case "ClassDeclaration": case "ClassExpression": {
        const inner = node.id ? [...scopes, new Set([node.id.name])] : scopes;
        walk(node.superClass, scopes);
        for (const m of node.body.body) { if (m.computed) walk(m.key, inner); if (m.type === "StaticBlock") block(m.body, inner); else walk(m.value, inner); }
        return;
      }
      case "BlockStatement": block(node.body, scopes); return;
      case "StaticBlock": block(node.body, scopes); return;
      case "VariableDeclaration": for (const d of node.declarations) { pattern(d.id, scopes); walk(d.init, scopes); } return;
      case "MemberExpression": walk(node.object, scopes); if (node.computed) walk(node.property, scopes); return;
      case "Property": if (node.computed) walk(node.key, scopes); walk(node.value, scopes); return;
      case "PropertyDefinition": case "MethodDefinition": if (node.computed) walk(node.key, scopes); walk(node.value, scopes); return;
      case "LabeledStatement": walk(node.body, scopes); return;
      case "BreakStatement": case "ContinueStatement": return;
      case "MetaProperty": return;
      case "AssignmentExpression": assignTarget(node.left, scopes); walk(node.right, scopes); return;
      case "UpdateExpression": assignTarget(node.argument, scopes); return;
      case "CatchClause": { const s = new Set(patNames(node.param)); const inner = [...scopes, s]; pattern(node.param, inner); block(node.body.body, inner); return; }
      case "ForStatement": case "ForInStatement": case "ForOfStatement": {
        const decl = node.type === "ForStatement" ? node.init : node.left;
        const s = new Set();
        if (decl && decl.type === "VariableDeclaration" && decl.kind !== "var") for (const d of decl.declarations) patNames(d.id, []).forEach((n) => s.add(n));
        const inner = [...scopes, s];
        if (node.type === "ForStatement") { walk(node.init, inner); walk(node.test, inner); walk(node.update, inner); }
        else { if (decl.type === "VariableDeclaration") walk(decl, inner); else assignTarget(decl, inner); walk(node.right, inner); }
        walk(node.body, inner); return;
      }
      case "SwitchStatement": { walk(node.discriminant, scopes); const all = node.cases.flatMap((c) => c.consequent); const inner = [...scopes, new Set(blockDecls(all))]; for (const c of node.cases) { walk(c.test, inner); for (const st of c.consequent) walk(st, inner); } return; }
      case "ImportDeclaration": return;
      case "ExportNamedDeclaration": if (node.declaration) walk(node.declaration, scopes); else if (!node.source) for (const sp of node.specifiers) ref(sp.local, scopes); return;
      case "ExportDefaultDeclaration": walk(node.declaration, scopes); return;
    }
    for (const k in node) {
      if (k === "loc" || k === "type" || k === "start" || k === "end") continue;
      const v = node[k];
      if (Array.isArray(v)) v.forEach((x) => x && typeof x.type === "string" && walk(x, scopes));
      else if (v && typeof v.type === "string") walk(v, scopes);
    }
  }
  walk(root, initialScopes);
  return free;
}
export { blockDecls as imenaNaVrhu };
