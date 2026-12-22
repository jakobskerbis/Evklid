// Črnilo je del senčenja neprosojnega modela. Obris in gostota šrafure
// sledita normalam v pogledu kamere, položajev in hitrosti ne spreminjamo.
// Uporabimo samo obstoječi korak izrisa, brez druge scene ali kopiranja platna.
const fragment = `
  if (uFolioPero > 0.5) {
    vec2 p = gl_FragCoord.xy;
    float facing = abs(normal.z);
    float lit = dot(normal, vec3(-0.49, 0.69, 0.53));
    float tint = .79 + .12 * smoothstep(-.30, -.21, lit) + .09 * smoothstep(.44, .54, lit);
    float cut = 1.0 - smoothstep(.10, .25, facing);
    float lines = smoothstep(.77, .97, sin(p.x * .91 + p.y * .57 + .19 * sin(p.y * .15)));
    float crossLines = smoothstep(.83, .98, sin(p.y * 1.04 - p.x * .56));
    float ink = lines * (1.0 - smoothstep(-.2, .40, lit))
      + crossLines * (1.0 - smoothstep(-.48, -.10, lit));
    outgoingLight *= tint * (1.0 - .18 * ink) * (1.0 - .60 * cut);
  }
  #include <opaque_fragment>`;

export function periMaterial(m, standard, vklop) {
  // Posebni senčilniki, barvne karte, steklo in naravoslovne teksture imajo
  // svoje oznake. Programov s svojo logiko ali ključem predpomnilnika ne prepisujemo.
  if (!m || !(m.isMeshStandardMaterial || m.isMeshPhongMaterial || m.isMeshLambertMaterial)
    || m.transparent || m.opacity < 1 || m.transmission > 0 || m.map || m.vertexColors ||
    m.onBeforeCompile !== standard.onBeforeCompile || m.customProgramCacheKey !== standard.customProgramCacheKey) return;
  m.onBeforeCompile = function folioPero(shader) {
    const src = shader.fragmentShader;
    if (!src.includes("#include <opaque_fragment>") || !src.includes("#include <common>")) return;
    shader.uniforms.uFolioPero = vklop;
    shader.fragmentShader = src.replace("#include <common>", "#include <common>\nuniform float uFolioPero;")
      .replace("#include <opaque_fragment>", fragment);
  };
  m.needsUpdate = true;
}

export function risaniPogled(THREE, model, vklop) {
  if (!model?.group || model.postavitev === "organ" || typeof model.group.traverse !== "function") return;
  model.group.traverse((o) => {
    if (!o.isMesh || o.instanceColor) return;
    if (Array.isArray(o.material)) {
      for (const m of o.material) periMaterial(m, THREE.Material.prototype, vklop);
    } else periMaterial(o.material, THREE.Material.prototype, vklop);
  });
}
