import assert from "node:assert/strict";
import {test} from "node:test";
import {mkdtempSync,writeFileSync,symlinkSync,rmSync} from "node:fs";
import {tmpdir} from "node:os";
import {join} from "node:path";
import {readBounded} from "./lean-shadow-input.mjs";
test("bounded regular input",()=>{const d=mkdtempSync(join(tmpdir(),"shadow-"));try{
 const p=join(d,"input");writeFileSync(p,"1234");
 assert.equal(readBounded(p,4),"1234");assert.throws(()=>readBounded(p,3));
 assert.throws(()=>readBounded(d,100));
 symlinkSync(p,join(d,"link"));assert.throws(()=>readBounded(join(d,"link"),100));
}finally{rmSync(d,{recursive:true,force:true});}});
