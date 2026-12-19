// Run from this repository with Node.js. No network calls or database writes.
const fs = require('node:fs');
const path = require('node:path');
const assert = require('node:assert/strict');
const html = fs.readFileSync(path.join(__dirname, '..', 'index.html'), 'utf8');
const source = html.match(/function evaluate\(rows,h\)\s*\{[\s\S]*?\}(?=\s*async function rpc)/);
assert.ok(source, 'Expected the LIWA 365 core in the repository root index.html');
const evaluate = require('node:vm').runInNewContext('(' + source[0] + ')', {}, {timeout:1000});
const host = {experience:'Desert photography', date:'2027-01-19', price:150, discount:20, cost:3000, sponsor:0};
const visitor = {experience:host.experience, date:host.date, budget:120, city:'Abu Dhabi', bus:true};
// Synthetic exclusions exercise date, budget and activity filters.
const rows = [visitor,{...visitor,date:'2027-01-20'},{...visitor,budget:119},{...visitor,experience:'Other'}];
const result = evaluate(rows,host);
assert.equal(result.ticket,120);
assert.equal(result.minimum,25);
assert.equal(result.matches,1);
assert.equal(result.groups['Abu Dhabi'],1);
assert.equal(result.surplus,-2880);
assert.equal(30*result.ticket-host.cost,600);
const fullPrice = evaluate([visitor],{...host,discount:0});
assert.equal(fullPrice.minimum,20);
assert.equal(fullPrice.matches,0);
assert.equal(evaluate([],host).surplus,-3000);
assert.equal(evaluate(Array(25).fill(visitor),host).surplus,0);
assert.equal(evaluate(Array(25).fill(visitor),{...host,capacity:20}).surplus,-600);
assert.equal(evaluate([],{...host,sponsor:120}).minimum,24);
console.log('12 checks passed using synthetic inputs.');
