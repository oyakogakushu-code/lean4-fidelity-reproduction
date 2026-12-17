import pathlib,csv,sys,concurrent.futures,subprocess,re,tempfile
root=pathlib.Path(__file__).resolve().parent
lean=pathlib.Path(sys.argv[1]).resolve()
out=root/'sealed/evidence';out.mkdir(exist_ok=True)
m=list(csv.DictReader((root/'sealed/mapping.csv').open()))
(out/'lean_version.txt').write_text(subprocess.check_output([str(lean),'--version'],text=True))
banned=re.compile(r'\b(sorry|admit|axiom|unsafe|native_decide|trustCompiler|run_cmd|run_tac|elab|macro|set_option|extern|initialize|IO|System|lake|ofReduceBool|sorryAx|#eval)\b|^\s*#',re.M)
def compile(row):
 rid,arm,tid=row['review_id'],row['model'],row['task']
 if row['submission']!='PRESENT':
  return [rid,'MISSING','','']
 path=pathlib.Path('gen_'+arm,tid+'.lean')
 raw=(root/path).read_text()
 import_lines=[s.strip() for s in raw.splitlines() if s.strip().startswith('import ')]
 if import_lines!=['import Lean']:
  return [rid,'NONCONFORMING_IMPORT','','']
 # Strip Lean line comments for policy checking, not for the compiler.
 code='\n'.join(s.split('--',1)[0] for s in raw.splitlines())
 if banned.search(code):
  (out/(rid+'.log')).write_text('Nonconforming token, no compilation attempted: '+banned.search(code)[0])
  return [rid,'NONCONFORMING_TOKEN','','']
 try:
  p=subprocess.run([str(lean),str(path)],cwd=root,text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=50)
 except subprocess.TimeoutExpired:
  return [rid,'TIMEOUT','','']
 (out/(rid+'.log')).write_text(p.stdout)
 if p.returncode!=0:
  return [rid,'FAIL',p.returncode,'']
 if re.search(r'uses.*sorry|sorryAx',p.stdout):
  return [rid,'PROOF_HOLE',0,'']
 names=re.findall(r'^\s*theorem\s+([A-Za-z_][A-Za-z_0-9]*)',code,re.M)
 # Observe kernel dependencies of named top-level theorem declarations.
 if not names or re.search(r'^\s*namespace\b',code,re.M):
  return [rid,'COMPILED_AUDIT_UNAVAILABLE',0,'']
 with tempfile.TemporaryDirectory() as d:
  ap=pathlib.Path(d,'Audit.lean')
  ap.write_text(raw+'\n'+'\n'.join('#print axioms '+name for name in names)+'\n')
  try:
   v=subprocess.run([str(lean),str(ap)],text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=50)
  except subprocess.TimeoutExpired:
   return [rid,'COMPILED_AUDIT_TIMEOUT',0,'']
 if str(ap) in v.stdout: v.stdout=v.stdout.replace(str(ap),'Audit.lean')
 (out/(rid+'.axioms')).write_text(v.stdout)
 if v.returncode!=0:
  return [rid,'COMPILED_AUDIT_UNAVAILABLE',0,'']
 if re.search('sorryAx|Lean.ofReduceBool',v.stdout):
  return [rid,'UNTRUSTED_DEPENDENCY',0,v.stdout.strip()]
 observed=set(a.strip() for inner in re.findall(r'depends on axioms:\s*\[([^\]]*)\]',v.stdout) for a in inner.split(',') if a.strip())
 if observed-{'propext','Quot.sound','Classical.choice'}:
  return [rid,'UNTRUSTED_DEPENDENCY',0,v.stdout.strip()]
 return [rid,'PASS',0,'; '.join(sorted(observed))]
with concurrent.futures.ThreadPoolExecutor(max_workers=3) as executor:
 rows=list(executor.map(compile,m))
with (out/'compiler.csv').open('w') as f:
 w=csv.writer(f);w.writerow(['review_id','check','exit_status','kernel_dependencies']);w.writerows(rows)
from collections import Counter
print(Counter(row[1] for row in rows))
