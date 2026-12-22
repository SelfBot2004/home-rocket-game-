const assert=require('node:assert/strict'),R=require('../web/sim.js');
let seeds=0;for(let i=0;i<64;i++){const s=R.defaults(),f=R.auto(s,0,i);assert(f.done&&f.soft&&f.score>=R.levels[0].goal,JSON.stringify(f));seeds++}
const s=R.defaults();assert(R.pick(s,'core','nova'));assert.equal(s.credits,10);assert(R.pick(s,'core','nova'));assert.equal(s.credits,10);assert(!R.pick(s,'core','aurora'));assert(!R.pick(s,'fake','fake'));
let f=R.auto(R.defaults(),0,3);let d=R.defaults();let a=R.award(d,f);assert(a.success&&d.unlocked===1);let old=d.credits;assert.equal(R.award(d,f),null);assert.equal(d.credits,old);
let max=R.defaults();for(let k of R.keys){max.credits=999;R.pick(max,k,R.parts[k][2].id)}for(let l=1;l<4;l++)for(let i=0;i<16;i++){let f=R.auto(max,l,i);assert(f.done&&f.soft&&f.score>=R.levels[l].goal,JSON.stringify(f));seeds++}
assert.deepEqual(R.load(JSON.stringify(d)),d);assert.deepEqual(R.load('{broken'),R.defaults());assert.equal(R.load(JSON.stringify({version:1,credits:-20,owned:{shell:['bad']},build:{shell:'bad'}})).build.shell,'tin');
let bad=R.createFlight(R.defaults(),0,8);for(let i=0;i<6000&&!bad.done;i++)R.tick(bad,1,false);assert(bad.done&&!bad.soft);
console.log('PASS',seeds,'seeded flights; progression, purchases, invalid saves, landing and rewards');
