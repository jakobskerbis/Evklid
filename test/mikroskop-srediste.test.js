// Mikroskop: središče celice (cc) in jedra (jc) morata biti v vsaki celici stalna, sicer TEM nariše organele in
// kromatin kot proge (raztegnjene pasove). Merimo Jacobijevo matriko p − cc in p − jc v mreži 64 × 64 točk okoli
// izbranih mest (kot harness »srediste« v docs/mikroskop.md). Mesta so tista, kjer je bila napaka (krog 2. 12. 2026):
// slinavka – jedra acinusov so se v vogalih premikala s točko (12 % slabih točk); jajčnik – stroma okoli foliklov in
// šiv pasu (-550, -177); sapnik – mukozne žleze. Drugi del: v večjem oknu (19 µm) ima vsaka celica (cid) eno samo središče.
import { test } from "node:test";
import assert from "node:assert/strict";
import { createRequire } from "node:module";
import path from "node:path";
import express from "express";

const require = createRequire(import.meta.url);
let playwright = null;
for (const p of ["playwright", process.env.PLAYWRIGHT, "/opt/npm-tools/node_modules/playwright"].filter(Boolean)) {
  try {
    playwright = require(p);
    break;
  } catch {}
}

const MESTA = {
  zleza: [[-132.4, -36.1], [241, 688.2], [-159.2, 649.5], [1177.1, -32.1], [648.4, -563.5]],
  jajcnik: [[200, 250], [-300, 745], [-550, -177], [600, -300], [195, 250]],
  sapnik: [[60, 1075], [40, 1058], [82, 1092], [66, 1050], [45, 1090]],
};

test("mikroskop: središče celice in jedra stalno v celici (slinavka, jajčnik, TEM)", { skip: playwright ? false : "Playwright ni nameščen", timeout: 240000 }, async (t) => {
  let browser;
  try {
    browser = await playwright.chromium.launch({ args: ["--use-angle=swiftshader", "--enable-unsafe-swiftshader", "--ignore-gpu-blocklist"] });
  } catch {
    return t.skip("Chromium ni nameščen");
  }
  const app = express();
  app.get("/", (_q, r) => r.type("html").send("<!doctype html><canvas id=c width=64 height=64></canvas>"));
  app.use(express.static(path.join(import.meta.dirname, "..", "public")));
  const server = app.listen(0);
  try {
    const pg = await browser.newPage();
    await pg.goto(`http://127.0.0.1:${server.address().port}/`);
    const rez = await pg.evaluate(async (MESTA) => {
      const { fragmentPreparata } = await import("/mikroskop/glsl.js");
      const { naloziPreparat } = await import("/mikroskop/preparati/index.js");
      const N = 64, PX = 0.05;
      const gl = document.getElementById("c").getContext("webgl2");
      if (!gl || !gl.getExtension("EXT_color_buffer_float")) return null;
      const VS = "#version 300 es\nin vec2 a; void main(){ gl_Position = vec4(a,0.,1.); }";
      const MAIN = `
uniform vec2 uC; uniform float uP; uniform int uK;
void main() {
  vec2 p = uC + (gl_FragCoord.xy - 32.0) * uP;
  T t = tkivo(p, uP);
  float ob = smoothstep(0.08, 0.3, t.meja) * smoothstep(0.05, 0.25, t.jedro);
  if (uK == 0) o = vec4(t.cc - p, t.snov, ob);
  else if (uK == 1) o = vec4(t.jc - p, t.jedro, t.tip);
  else o = vec4(t.cid, t.meja, 0.0);
}`;
      const buf = gl.createBuffer();
      gl.bindBuffer(gl.ARRAY_BUFFER, buf);
      gl.bufferData(gl.ARRAY_BUFFER, new Float32Array([-1, -1, 3, -1, -1, 3]), gl.STATIC_DRAW);
      const tex = gl.createTexture();
      gl.bindTexture(gl.TEXTURE_2D, tex);
      gl.texImage2D(gl.TEXTURE_2D, 0, gl.RGBA32F, N, N, 0, gl.RGBA, gl.FLOAT, null);
      const fb = gl.createFramebuffer();
      gl.bindFramebuffer(gl.FRAMEBUFFER, fb);
      gl.framebufferTexture2D(gl.FRAMEBUFFER, gl.COLOR_ATTACHMENT0, gl.TEXTURE_2D, tex, 0);
      gl.viewport(0, 0, N, N);
      // singularni vrednosti Jacobijeve matrike q = p − cc: v togi celici obe ~1
      const sv = (M, i, j, k) => {
        const a = (M[i] - M[j]) / PX, c = (M[i + 1] - M[j + 1]) / PX, b = (M[i] - M[k]) / PX, d = (M[i + 1] - M[k + 1]) / PX;
        const s1 = a * a + b * b + c * c + d * d, det = Math.abs(a * d - b * c), r = Math.sqrt(Math.max(0, (s1 * s1) / 4 - det * det));
        return [Math.sqrt(Math.max(0, s1 / 2 - r)), Math.sqrt(s1 / 2 + r)];
      };
      const slabo = ([a, b]) => a < 0.4 || b > 2.5;
      const out = {};
      for (const [id, mesta] of Object.entries(MESTA)) {
        const p = await naloziPreparat(id);
        const src = fragmentPreparata(p.glsl).replace("void main() {", "void mainStari() {") + MAIN;
        const sh = (tip, s) => {
          const x = gl.createShader(tip);
          gl.shaderSource(x, s);
          gl.compileShader(x);
          if (!gl.getShaderParameter(x, gl.COMPILE_STATUS)) throw new Error(id + gl.getShaderInfoLog(x));
          return x;
        };
        const pr = gl.createProgram();
        gl.attachShader(pr, sh(gl.VERTEX_SHADER, VS));
        gl.attachShader(pr, sh(gl.FRAGMENT_SHADER, src));
        gl.bindAttribLocation(pr, 0, "a");
        gl.linkProgram(pr);
        gl.useProgram(pr);
        gl.enableVertexAttribArray(0);
        gl.vertexAttribPointer(0, 2, gl.FLOAT, false, 0, 0);
        const nac = gl.getUniformLocation(pr, "uNacin");
        const ber = (k, c) => {
          gl.uniform2f(gl.getUniformLocation(pr, "uC"), c[0], c[1]);
          gl.uniform1f(gl.getUniformLocation(pr, "uP"), PX);
          gl.uniform1i(gl.getUniformLocation(pr, "uK"), k);
          if (nac) gl.uniform1i(nac, 1); // TEM
          gl.drawArrays(gl.TRIANGLES, 0, 3);
          const a = new Float32Array(N * N * 4);
          gl.readPixels(0, 0, N, N, gl.RGBA, gl.FLOAT, a);
          return a;
        };
        const st = { cito: 0, citoSlabo: 0, jedro: 0, jedroSlabo: 0, celic: 0, celicRazlicnih: 0 };
        // ena celica (cid) = eno središče jedra: v oknu 19 µm (px 0,3) primerjamo jc vseh točk iste celice
        const VP = 0.3, SLUZ = 16;
        for (const c of mesta) {
          gl.uniform1f(gl.getUniformLocation(pr, "uP"), VP);
          const tocke = (k) => {
            gl.uniform2f(gl.getUniformLocation(pr, "uC"), c[0], c[1]);
            gl.uniform1f(gl.getUniformLocation(pr, "uP"), VP);
            gl.uniform1i(gl.getUniformLocation(pr, "uK"), k);
            if (nac) gl.uniform1i(nac, 1);
            gl.drawArrays(gl.TRIANGLES, 0, 3);
            const a = new Float32Array(N * N * 4);
            gl.readPixels(0, 0, N, N, gl.RGBA, gl.FLOAT, a);
            return a;
          };
          const B = tocke(1), C = tocke(2), A = tocke(0);
          const prvi = new Map();
          for (let y = 0; y < N; y++)
            for (let x = 0; x < N; x++) {
              const i = (y * N + x) * 4;
              if (![1, 2, SLUZ].includes(A[i + 2])) continue; // citoplazma, jedro, sluz (mukozne celice)
              const px = c[0] + (x + 0.5 - 32) * VP, py = c[1] + (y + 0.5 - 32) * VP;
              const jc = [B[i] + px, B[i + 1] + py];
              const k = C[i] + "," + C[i + 1];
              const p0 = prvi.get(k);
              if (!p0) { prvi.set(k, jc); st.celic++; continue; }
              if (Math.hypot(jc[0] - p0[0], jc[1] - p0[1]) > 0.05) { st.celicRazlicnih++; prvi.set(k, [NaN, NaN]); }
            }
        }
        for (const c of mesta) {
          const A = ber(0, c), B = ber(1, c), C = ber(2, c);
          for (let y = 0; y < N - 1; y++)
            for (let x = 0; x < N - 1; x++) {
              const i = (y * N + x) * 4, j = i + 4, k = i + N * 4;
              if (C[i] !== C[j] || C[i] !== C[k] || C[i + 1] !== C[j + 1] || C[i + 1] !== C[k + 1]) continue;
              if (A[i + 2] === 1 && A[j + 2] === 1 && A[k + 2] === 1 && A[i + 3] > 0.5 && A[j + 3] > 0.5 && A[k + 3] > 0.5) {
                st.cito++;
                if (slabo(sv(A, i, j, k))) st.citoSlabo++;
              }
              if (B[i + 2] < -0.05 && B[j + 2] < -0.05 && B[k + 2] < -0.05) {
                st.jedro++;
                if (slabo(sv(B, i, j, k))) st.jedroSlabo++;
              }
            }
        }
        gl.deleteProgram(pr);
        out[id] = st;
      }
      return out;
    }, MESTA);
    if (!rez) return t.skip("WebGL2 s plavajočimi teksturami ni na voljo");
    for (const [id, s] of Object.entries(rez)) {
      assert.ok(s.celic > 15, `${id}: premalo celic v oknih ${JSON.stringify(s)}`);
      assert.ok(id === "sapnik" || (s.cito > 300 && s.jedro > 1000), `${id}: premalo izmerjenih točk ${JSON.stringify(s)}`);
      assert.ok(!s.cito || s.citoSlabo / s.cito < 0.02, `${id}: citoplazma ni toga ${JSON.stringify(s)}`);
      assert.ok(!s.jedro || s.jedroSlabo / s.jedro < 0.02, `${id}: jedro se premika s točko ${JSON.stringify(s)}`);
      assert.ok(s.celicRazlicnih / s.celic < 0.03, `${id}: ista celica ima več središč jedra ${JSON.stringify(s)}`);
    }
  } finally {
    await browser.close();
    server.close();
  }
});
