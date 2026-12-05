// compile every .sol under <dir> with the manifest's settings; write artifacts to <out>/artifacts.json
const solc = require('solc'); const fs = require('fs'); const path = require('path');
const dir = path.resolve(process.argv[2]); const out = path.resolve(process.argv[3]);
const runs = parseInt(process.argv[4] || '200'); const viaIR = process.argv[5] === 'ir';
const sources = {};
(function walk(d){ for (const f of fs.readdirSync(d)) { const p = path.join(d,f); const st = fs.lstatSync(p); if (st.isSymbolicLink()) continue; if (st.isDirectory()) walk(p); else if (f.endsWith('.sol')) sources[path.relative(dir,p).split(path.sep).join('/')] = {content: fs.readFileSync(p,'utf8')}; } })(dir);
const input = {language:'Solidity', sources, settings:{optimizer:{enabled:true,runs}, viaIR, evmVersion:'cancun', outputSelection:{'*':{'*':['abi','evm.bytecode.object','evm.bytecode.linkReferences','evm.deployedBytecode.object','evm.deployedBytecode.immutableReferences','evm.methodIdentifiers']}}}};
const res = JSON.parse(solc.compile(JSON.stringify(input), {import: (p)=>({error:'no file outside the pack is read: '+p})}));
const msgs = (res.errors||[]).map(e=>({severity:e.severity, type:e.type, msg:e.formattedMessage}));
const arts = {};
for (const f of Object.keys(res.contracts||{})) for (const c of Object.keys(res.contracts[f])) {
  const o = res.contracts[f][c];
  arts[f+':'+c] = {file:f, name:c, abi:o.abi, init:o.evm.bytecode.object, runtime:o.evm.deployedBytecode.object, links:Object.keys(o.evm.bytecode.linkReferences||{}).length, immutables:Object.keys(o.evm.deployedBytecode.immutableReferences||{}).length, methods:o.evm.methodIdentifiers};
}
fs.mkdirSync(out,{recursive:true});
fs.writeFileSync(path.join(out,'artifacts.json'), JSON.stringify({solc:solc.version(), settings:input.settings, messages:msgs, artifacts:arts}));
const errs = msgs.filter(m=>m.severity==='error');
console.log('solc', solc.version(), '| sources', Object.keys(sources).length, '| contracts', Object.keys(arts).length, '| errors', errs.length, '| warnings', msgs.length-errs.length);
for (const e of errs.slice(0,12)) console.log('ERROR: '+e.msg.split('\n').slice(0,7).join('\n'));
const wt = {}; for (const m of msgs) if (m.severity!=='error') { const k = (m.msg.match(/Warning: ([^\n]{0,70})/)||[])[1] || m.type; wt[k] = (wt[k]||0)+1; }
console.log('warning kinds', JSON.stringify(wt));
const rows = Object.values(arts).filter(a=>a.init).map(a=>[a.file+':'+a.name, a.init.length/2, a.runtime.length/2, a.links, a.immutables]).sort((x,y)=>y[2]-x[2]);
for (const r of rows) console.log(String(r[2]).padStart(6), 'runtime', String(r[1]).padStart(6), 'init', r[3]?'LINKS':'', r[0]);
