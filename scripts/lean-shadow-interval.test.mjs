import assert from "node:assert/strict";
import {test} from "node:test";
import {normalizeIntervalUnion as n} from "./lean-shadow-interval.mjs";
test("separators are not decimals",()=>{assert.equal(n("[-3,3]"),"[-3, 3]");assert.equal(n("(-3,3)"),"(-3, 3)");});
test("unions and infinity",()=>assert.equal(n("(-oo,-1] U [1,oo)"),"(-oo, -1] U [1, oo)"));
test("exact decimal and rational endpoints",()=>assert.equal(n("[0.5,3/2)"),"[0.5, 3/2)"));
test("ambiguous comma or invalid infinity fails closed",()=>{for(const s of ["[0,5,1,5]","[-oo,3]","[3,oo]","[oo,3]","(1,-oo)"])assert.throws(()=>n(s));});
