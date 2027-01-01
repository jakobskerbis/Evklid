import test from "node:test";
import assert from "node:assert/strict";
import {createDisplayGate,displayTextSha} from "./lean-shadow-display.mjs";
const text="2+2=4";
const claim={id:"a",besedilo:text,zapis:text,predpostavke:[],obmocje:"",enote:"",prejsnji:null,pravilo:"",dokazi:[],dokaz:null,vrsta:"racun"};
const bridge={preveri:()=>({diagnostika:"drzi",primerjava:"ni_primerljivo",dokazi:[]})};
function setup(value=text,standalone=true,engine=bridge){
 const gate=createDisplayGate({text:value,blocks:[{id:"a",start:0,end:value.length,standalone}]},engine);
 return [gate,{id:"a",revision:gate.revision,start:0,end:value.length,textSha:displayTextSha(value)}];
}
test("exact full standalone block",()=>{const [g,r]=setup();assert.equal(g.preveri(claim,r).diagnostika,"drzi");});
test("reject omitted trailing false statement",()=>{const [g,r]=setup(text+" in 3+3=7");assert.equal(g.preveri(claim,{...r,end:text.length,textSha:displayTextSha(text)}).diagnostika,"brez_sodbe");});
test("reject stale revision and altered hash",()=>{const [g,r]=setup();for(const change of [{revision:"old"},{textSha:"wrong"},{id:"b"}])assert.equal(g.preveri(claim,{...r,...change}).diagnostika,"brez_sodbe");});
test("reject contextual blocks",()=>{const [g,r]=setup(text,false);assert.equal(g.preveri(claim,r).diagnostika,"brez_sodbe");});
test("reject nonempty unsupported context",()=>{const [g,r]=setup();for(const c of [{predpostavke:["x>0"]},{obmocje:"R"},{enote:"m"},{prejsnji:"b"},{pravilo:"pogoj"}])assert.equal(g.preveri({...claim,...c},r).diagnostika,"brez_sodbe");});
test("reject proof promotion",()=>{const [g,r]=setup(text,true,{preveri:()=>({diagnostika:"drzi",primerjava:"ujemanje",dokazi:[{}]})});assert.equal(g.preveri(claim,r).diagnostika,"brez_sodbe");});
test("reject overlapping blocks",()=>assert.throws(()=>createDisplayGate({text,blocks:[{id:"a",start:0,end:4,standalone:true},{id:"b",start:3,end:5,standalone:true}]},bridge)));
test("snapshot copied and frozen",()=>{const s={text,blocks:[{id:"a",start:0,end:5,standalone:true}]};const g=createDisplayGate(s,bridge);s.text="2+2=5";s.blocks[0].standalone=false;assert.equal(g.preveri(claim,{id:"a",revision:g.revision,start:0,end:5,textSha:displayTextSha(text)}).diagnostika,"drzi");});
