// Compiles every .sol file under a directory (read as text only). Usage: node compile.js <dir> <out.json> <runs> <ir|noir>
const solc = require('solc'); const fs = require('fs'); const path = require('path');
const dir = process.argv[2], outFile = process.argv[3], runs = parseInt(process.argv[4] || '200'), viaIR = process.argv[5] === 'ir';
const sources = {};
(function walk(d){ for (const f of fs.readdirSync(d).sort()) { const p = path.join(d,f); const st = fs.lstatSync(p); if (st.isSymbolicLink()) continue; if (st.isDirectory()) walk(p); else if (f.endsWith('.sol')) sources[path.relative(dir,p).split(path.sep).join('/')] = {content: fs.readFileSync(p,'utf8')}; } })(dir);
const input = {language:'Solidity', sources, settings:{optimizer:{enabled:true,runs}, viaIR, evmVersion:'cancun', outputSelection:{'*':{'*':['abi','evm.bytecode.object','evm.deployedBytecode.object','evm.deployedBytecode.immutableReferences','evm.methodIdentifiers']}}}};
const out = JSON.parse(solc.compile(JSON.stringify(input), {import: (p)=>({error:'imports from outside the zip are not read: '+p})}));
const msgs = (out.errors||[]).map(e => ({severity:e.severity, text:e.formattedMessage}));
const res = {solc: solc.version(), runs, viaIR, files: Object.keys(sources), messages: msgs, contracts: {}};
for (const f of Object.keys(out.contracts||{})) for (const c of Object.keys(out.contracts[f])) {
  const o = out.contracts[f][c]; if (!o.evm || !o.evm.bytecode) continue;
  res.contracts[f+':'+c] = {file:f, name:c, abi:o.abi, initcode:o.evm.bytecode.object, runtime:o.evm.deployedBytecode.object, immutables:Object.keys(o.evm.deployedBytecode.immutableReferences||{}).length, methods:o.evm.methodIdentifiers};
}
fs.writeFileSync(outFile, JSON.stringify(res));
const errs = msgs.filter(m=>m.severity==='error').length;
console.log(JSON.stringify({solc:res.solc, files:res.files.length, contracts:Object.keys(res.contracts).length, errors:errs, warnings:msgs.length-errs}));
process.exit(errs?1:0);
