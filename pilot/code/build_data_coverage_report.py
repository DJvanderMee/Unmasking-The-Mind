"""Build the pilot coverage report from shared files, without scoring or preprocessing.

Usage: python code/build_data_coverage_report.py --root .
Requires h5py and openpyxl. The default root is the parent of this script's code folder.
"""
from pathlib import Path
import argparse,csv,json,collections,re,hashlib,html
from datetime import date
import h5py
from openpyxl import load_workbook

parser=argparse.ArgumentParser(description=__doc__)
parser.add_argument('--root',type=Path,default=Path(__file__).resolve().parents[1])
parser.add_argument('--output',type=Path)
parser.add_argument('--date',default=date.today().isoformat())
args=parser.parse_args();R=args.root.resolve();O=(args.output or R).resolve();O.mkdir(parents=True,exist_ok=True)
missing={'','n/a','na','nan','null','none'};fingerprints={}
def read(p):
 with p.open(encoding='utf-8-sig',newline='') as f:rows=list(csv.DictReader(f,delimiter='\t'))
 fingerprints[p.relative_to(R).as_posix()]=hashlib.sha256(p.read_bytes()).hexdigest()
 return rows
def filled(v):return str(v).strip().lower() not in missing
people=read(R/'participants.tsv');P={x['subject_id']:x for x in people};assert len(P)==len(people)
all_ids=set(P);lab={s for s,x in P.items() if x['participation_type']=='laboratory_completed'};qonly=all_ids-lab
assert all(P[s]['participation_type']=='questionnaire_only' for s in qonly)
pairs=set()
for s in lab:
 partner=P[s]['partner_id'];assert partner in lab and P[partner]['partner_id']==s,(s,partner)
 pairs.add(tuple(sorted([s,partner])))
assert len(pairs)*2==len(lab)
folders={p.name:p for p in R.glob('dyad-*/sub-*') if p.is_dir()}
assert set(folders)==lab,'Recording folders and registered laboratory participants differ; resolve before reporting dyads.'
for s,p in folders.items():assert {s,P[s]['partner_id']}=={'sub-'+v for v in re.findall(r'utm\d{3}',p.parent.name)}
def paired(ids):
 counts=collections.Counter(sum(s in ids for s in pair) for pair in pairs)
 return [counts[2],counts[1],counts[0]]
def coverage(by,cols,eligible):
 complete=set();partial=set();empty=set();absent=set();observed=0
 for s in eligible:
  if s not in by:absent.add(s);continue
  n=sum(filled(by[s][c]) for c in cols);observed+=n
  (complete if n==len(cols) else partial if n else empty).add(s)
 return dict(complete=complete,partial=partial,empty=empty,absent=absent,observed=observed,possible=len(eligible)*len(cols))
definitions=[('AQ','aq_items',50,'trait'),('CAT-Q','catq_items',25,'trait'),('WHOQOL-BREF','who_qol_items',26,'trait'),('SCS','scs_items',30,'trait'),('SCI','sci_items',2,'lab'),('IOS','ios_items',1,'lab'),('SIEM','siem_items',7,'lab'),('Affiliation and rapport','iar_items',13,'lab'),('State self-representation','sr_items',9,'lab'),('Stress (three occasions)','stress_items',3,'lab'),('Autism perceptions (numeric items)','autism_perceptions_items',3,'lab')]
questionnaires={};Q={};outsiders=[]
for name,stem,n,group in definitions:
 rows=read(R/'phenotype'/f'{stem}.tsv');by={x['subject_id']:x for x in rows};assert len(by)==len(rows)
 assert set(by)<=all_ids,(stem,set(by)-all_ids)
 cols=[c for c in rows[0] if c!='subject_id' and not (stem=='autism_perceptions_items' and c=='autism_id_partner_text')];assert len(cols)==n,(stem,cols)
 eligible=all_ids if group=='trait' else lab
 stats=coverage(by,cols,eligible);Q[stem]=stats
 questionnaires[stem]=dict(name=name,by=by,cols=cols,group=group)
 for s in set(by)-eligible:
  if any(filled(by[s][c]) for c in cols):outsiders.append((stem,s))
assert not outsiders,outsiders
signal={t:set() for t in ['conversation','fingertapping']};containers={t:set() for t in signal};empty_signal={t:set() for t in signal};vu=set();triggers={};nirs_errors=[]
for s,p in folders.items():
 for task in signal:
  files=list((p/'nirs').glob(f'*_task-{task}_nirs.snirf'));assert len(files)<=1
  if not files:continue
  containers[task].add(s)
  try:
   with h5py.File(files[0],'r') as f:
    n=f['nirs'];present=any(re.fullmatch(r'data\d+',k) and 'dataTimeSeries' in n[k] and n[k]['dataTimeSeries'].size>0 for k in n)
   (signal[task] if present else empty_signal[task]).add(s)
  except Exception as e:nirs_errors.append((s,task,str(e)))
 vf=list((p/'vuams').glob('*.7fs'));assert len(vf)<=1
 if vf and vf[0].stat().st_size>0:vu.add(s)
 tf=p/'events'/f'{s}_triggers.xlsx'
 if tf.exists():
  fingerprints[tf.relative_to(R).as_posix()]=hashlib.sha256(tf.read_bytes()).hexdigest()
  w=load_workbook(tf,read_only=True,data_only=True);rows=list(w['Triggers'].values);w.close();counts=collections.Counter()
  for row in rows[1:]:
   if not row[0]:continue
   assert row[0]==s
   counts['conversation' if row[6]=='conversation' else 'break' if 'Break' in row[2] else 'tapping']+=1
  triggers[s]=counts
assert not nirs_errors,nirs_errors
rawbeh={};reviewed={};beh_rows=[]
for label,pattern,target in [('Original behavioural log','dyad-*/beh/*_beh.tsv',rawbeh),('Reviewed behavioural table','derivatives/fingertapping/dyad-*/beh/*_beh.tsv',reviewed)]:
 for p in R.glob(pattern):
  pair=tuple(sorted('sub-'+x for x in re.findall(r'utm\d{3}',p.parent.parent.name)));assert pair in pairs
  rows=read(p);assert pair not in target
  if not rows:target[pair]=dict(rows=0,rounds=0,paired=0,unpaired=0);continue
  if label.startswith('Original'):
   starts={int(x['type'].rsplit('_',1)[1]) for x in rows if re.fullmatch('start_session_[1-4]',x['type'])}
   target[pair]=dict(rows=len(rows),rounds=len(starts),paired=0,unpaired=0)
  else:
   rounds={int(x['round']) for x in rows if filled(x['round'])}
   pairedrows=sum(filled(x['time_z_s']) and filled(x['time_m_s']) for x in rows)
   target[pair]=dict(rows=len(rows),rounds=len(rounds),paired=pairedrows,unpaired=len(rows)-pairedrows)
score_stats=[]
for p in sorted((R/'derivatives/Questionnaire scores').glob('*.tsv')):
 rows=read(p);by={x['subject_id']:x for x in rows};assert len(by)==len(rows);assert set(by)<=all_ids
 cols=[c for c in rows[0] if c!='subject_id'];eligible=all_ids if p.stem in ['aq_scores','catq_scores','who_qol_scores','scs_scores'] else lab
 st=coverage(by,cols,eligible);score_stats.append([p.stem,len(eligible),len(cols),len(st['complete']),len(st['partial']),len(st['empty'])+len(st['absent'])])

blocks=[]
def text(s):blocks.append(('p',s))
def heading(s,level=2):blocks.append(('h'+str(level),s))
def table(headers,rows):blocks.append(('table',(headers,rows)))
def ids(values):return ', '.join(s.removeprefix('sub-') for s in sorted(values)) or 'None'
def intersect(sets):return set.intersection(*sets) if sets else set()
def pcell(n,d):return f'{n} ({100*n/d:.1f}%)' if d else 'n/a'
heading('Unmasking the Mind pilot data coverage report',1)
text(f'Snapshot: {args.date}. Pilot batch 2025. This report quantifies complete, partial and missing data in the shared repository. It uses the corrected participant register and the files present at the time of inspection; it does not estimate data held only in private source folders.')
heading('At a glance')
table(['Population','Participants','Dyads'],[['Registered participants',len(all_ids),'Not applicable'],['Laboratory-completed',len(lab),len(pairs)],['Questionnaire-only',len(qonly),'Not applicable']])
traitstems=[s for _,s,_,g in definitions if g=='trait'];alltrait=intersect([Q[s]['complete'] for s in traitstems]);anytrait=set.union(*[Q[s]['complete']|Q[s]['partial'] for s in traitstems])
both=signal['conversation']&signal['fingertapping'];anyn=signal['conversation']|signal['fingertapping'];phys=both&vu
text(f'All four trait questionnaires are fully answered for {len(alltrait)} of {len(all_ids)} participants; {len(anytrait)} have at least one observed trait response and {len(all_ids-anytrait)} have none. Both fNIRS tasks and a full-session VU-AMS file are available for {len(phys)} laboratory participants, including {paired(phys)[0]} complete dyads. These are different completeness definitions and are not interchangeable.')
text(f'The participant register contains {len(lab)} laboratory participants in {len(pairs)} reciprocal dyads. Questionnaire-only participants are excluded from all laboratory missing-data denominators. The confirmed human-error corrections, including removal of the nonexistent utm004 entry and reclassification of utm336, are recorded in the cleaning notes. No data are imputed in this report.')
heading('How completeness is defined')
text('A questionnaire is complete when every specified item field is observed, partial when at least one but not all items are observed, and entirely missing when no item response is available. Entirely missing is separated into an existing all-missing row and no row in the file. This is response completeness, not a claim that a scale score is valid. A complete dyad has the required data for both registered partners; a partial dyad has data for one partner only. A dyad with neither partner represented has no coverage for that measure.')
text('Blank values and n/a, NA, NaN, null and none are treated as missing, irrespective of case. Numeric zero is an observed value. Optional open-ended autism-perception text is reported separately and does not make the three numeric items incomplete. For physiology, availability means a nonempty SNIRF signal array or a nonempty native .7fs file; no signal-quality or cross-device synchronisation threshold has been applied.')
heading('Trait questionnaire coverage')
text('The denominator is all registered participants, including both laboratory and questionnaire-only participants. The four scales comprise 131 item fields in total (50 AQ, 25 CAT-Q, 26 WHOQOL-BREF and 30 SCS).')
traitrows=[]
for stem in traitstems:
 st=Q[stem];q=questionnaires[stem];traitrows.append([q['name'],len(q['cols']),pcell(len(st['complete']),len(all_ids)),len(st['partial']),len(st['empty']),len(st['absent']),st['possible']-st['observed']])
table(['Measure','Items','Complete / all participants','Partial','All-missing row','No row','Missing item fields'],traitrows)
cohortrows=[]
for group,eligible in [('Laboratory',lab),('Questionnaire-only',qonly)]:
 for stem in traitstems:
  q=questionnaires[stem];st=coverage(q['by'],q['cols'],eligible);cohortrows.append([group,q['name'],len(eligible),len(st['complete']),len(st['partial']),len(st['empty'])+len(st['absent'])])
table(['Group','Measure','Eligible','Complete','Partial','Entirely missing'],cohortrows)
table(['Combined trait coverage','All participants','Laboratory','Questionnaire-only'],[['All four fully answered',len(alltrait),len(alltrait&lab),len(alltrait&qonly)],['Some trait responses, but not all four complete',len(anytrait-alltrait),len((anytrait-alltrait)&lab),len((anytrait-alltrait)&qonly)],['No observed trait responses',len(all_ids-anytrait),len(lab-anytrait),len(qonly-anytrait)]])
heading('Laboratory questionnaire coverage')
text(f'These measures are evaluated only among the {len(lab)} laboratory participants. Complete means every listed item is answered; a row with no responses is not counted as an available questionnaire.')
labrows=[]
for _,stem,_,group in definitions:
 if group!='lab':continue
 st=Q[stem];q=questionnaires[stem];labrows.append([q['name'],len(q['cols']),len(st['complete']),len(st['partial']),len(st['empty']),len(st['absent']),st['possible']-st['observed']])
table(['Measure','Items','Complete','Partial','All-missing row','No row','Missing item fields'],labrows)
individual=[]
for stem in ['stress_items','autism_perceptions_items']:
 q=questionnaires[stem]
 for c in q['cols']:
  n=sum(s in q['by'] and filled(q['by'][s][c]) for s in lab);individual.append([c,n,len(lab)-n])
text('Stress was measured on three separate occasions. Reporting each occasion avoids treating a participant with one stress response as having complete repeated measurements. Autism-perception numeric items are also shown separately.')
table(['Item or occasion','Observed participants','Missing participants'],individual)
ap=questionnaires['autism_perceptions_items']['by'];ntext=sum(s in ap and filled(ap[s].get('autism_id_partner_text','')) for s in lab)
text(f'The optional open-ended autism-perception item has {ntext} nonempty responses and {len(lab)-ntext} participants without text. These absent optional responses are not counted as incomplete numeric questionnaires.')
heading('Physiological recordings')
physrows=[]
for title,available in [('Conversation fNIRS',signal['conversation']),('Finger-tapping fNIRS',signal['fingertapping']),('Both fNIRS tasks',both),('At least one fNIRS task',anyn),('Full-session VU-AMS',vu),('Both fNIRS tasks and VU-AMS',phys)]:
 pc=paired(available);physrows.append([title,pcell(len(available),len(lab)),len(lab-available),*pc])
table(['Measurement / combination','Available participants','Missing required coverage','Complete dyads','One partner only','Neither partner'],physrows)
text('Combination rows overlap. For “both tasks”, missing required coverage includes having only one task. A full-session VU-AMS file is not evidence that each task window has usable physiological signal. The shared physiological data have not undergone signal preprocessing or quality assessment as part of this inventory.')
table(['fNIRS task','Files present','Files with signal samples','Containers without signal samples','Participants without a file'],[[t,len(containers[t]),len(signal[t]),len(empty_signal[t]),len(lab-containers[t])] for t in signal])
table(['Unavailable physiological data','Participant IDs'],[['Conversation: file absent',ids(lab-containers['conversation'])],['Conversation: container has no signal data',ids(empty_signal['conversation'])],['Finger tapping: file absent',ids(lab-containers['fingertapping'])],['VU-AMS: file absent',ids(lab-vu)]])
heading('Behavioural and trigger coverage')
for label,data in [('Original finger-tapping logs',rawbeh),('Reviewed finger-tapping tables',reviewed)]:
 present={p for p,v in data.items() if v['rows']>0};four={p for p,v in data.items() if v['rounds']==4};beh_rows.append([label,len(present),len(pairs-present),len(four),len(present)*2])
table(['Data','Dyads with rows','Dyads without data','Dyads with all four rounds represented','Participants represented'],beh_rows)
text('Behavioural files describe dyads and are counted once per pair. For original logs, four-round representation means that start markers for rounds 1–4 are present. For reviewed tables, it means that rows for each round are present; this does not imply that every tap has an observed partner response.')
nr=sum(x['rows'] for x in reviewed.values());np=sum(x['paired'] for x in reviewed.values());nu=sum(x['unpaired'] for x in reviewed.values())
text(f'The reviewed tables contain {nr:,} tap-position rows: {np:,} with both Z and M times observed and {nu:,} with at least one of those times missing. These are row-level pairing counts, not an additional sample-size estimate or a new behavioural quality assessment.')
text('Dyads without original finger-tapping logs: '+('; '.join('–'.join(s.removeprefix('sub-') for s in p) for p in sorted(pairs-set(rawbeh))) or 'none')+'.')
triggerrows=[]
for name,key,expected in [('Conversation intervals','conversation',5),('Tapping rounds','tapping',4),('Tapping breaks','break',3)]:
 available={s for s,c in triggers.items() if c[key]==expected};partial={s for s,c in triggers.items() if 0<c[key]<expected};triggerrows.append([name,expected,len(available),len(partial),len(lab-available-partial),paired(available)[0]])
table(['Timing component','Expected rows per person','Complete sets','Partial sets','No intervals','Complete dyads'],triggerrows)
text(f'There are {len(triggers)} per-person trigger workbooks, of which {sum(not sum(c.values()) for c in triggers.values())} contain headers only. Starts are absolute acquisition-clock times. Endpoints use documented protocol durations; tapping lasts 24 seconds with 3-second breaks. Breaks are calculated intervals, not separate recorded triggers. Approved restart selections and timing corrections are documented in the cleaning notes.')
heading('Overlapping complete measurements')
interaction_stems=['sci_items','ios_items','siem_items','iar_items','sr_items'];interaction=intersect([Q[s]['complete'] for s in interaction_stems])
all_lab=intersect([Q[s]['complete'] for _,s,_,g in definitions if g=='lab']);all_question=alltrait&all_lab;beh_ids={s for pair,data in reviewed.items() if data['rounds']==4 for s in pair}
combos=[('All four trait questionnaires fully answered',alltrait&lab),('All five interaction-specific measures fully answered',interaction),('All listed laboratory questionnaire items answered',all_lab),('All four traits and all listed laboratory questionnaire items answered',all_question),('Both fNIRS tasks and VU-AMS',phys),('All four traits plus both fNIRS tasks and VU-AMS',alltrait&phys),('All listed questionnaires, both fNIRS tasks, VU-AMS and reviewed tapping with four rounds',all_question&phys&beh_ids)]
table(['Required combination (laboratory participants only)','Participants meeting all requirements','Participants missing at least one requirement','Complete dyads'],[[name,len(s),len(lab-s),paired(s)[0]] for name,s in combos])
text('The five interaction-specific measures are SCI, IOS, SIEM, affiliation/rapport and state self-representation. “All listed laboratory questionnaire items” additionally requires all three stress occasions and the three numeric autism-perception items; optional text is excluded. These strict intersections describe coverage only. They are not recommended default analysis samples: each outcome should use its own justified eligibility, missing-data and quality-control rules.')
heading('Existing score-file coverage')
text('This table describes the score values currently stored, without recalculating them or validating their scoring. All-missing placeholder rows and absent rows are combined under “No values”. Complete means all non-ID score fields in that file are observed, not that every underlying questionnaire item was answered. Existing scientific summary tables and figures were not rerun during this availability audit.')
table(['Score file stem','Eligible participants','Score fields','All fields present','Some fields present','No values'],score_stats)
heading('What these counts do and do not establish')
text('The report establishes which registered participants and dyads have files, responses, existing scores and overlapping measurements in the shared repository. It distinguishes entirely absent observations from partial questionnaires and empty physiological containers. It does not establish why an individual response is missing, whether missingness is random, whether a device clock is accurate, or whether physiological signals are usable. No missing response or recording is reconstructed. The final analysable sample must be established separately for each outcome after the relevant preprocessing and quality checks.')
heading('Files and reproducibility')
text('Per-person coverage is listed in data_availability.xlsx, with interpretation in data_availability_README.md. Variable and timing definitions are in documentation/Codebooks/codebook_phys.xlsx and the questionnaire codebooks. Preparation decisions are in documentation/Notes/cleaning_notes.md. This report can be regenerated with Python, h5py and openpyxl using: python code/build_data_coverage_report.py --root . --date '+args.date+'. Run from the pilot root. It reads the source tables and recording metadata and writes the coverage report, an HTML reading copy and aggregate supporting JSON; it does not alter source data.')

md=[];body=[]
for kind,value in blocks:
 if kind.startswith('h'):
  level=int(kind[1:]);md.append('#'*level+' '+value);body.append(f'<{kind}>{html.escape(value)}</{kind}>')
 elif kind=='p':md.append(value);body.append('<p>'+html.escape(value)+'</p>')
 else:
  heads,rows=value;md.append('| '+' | '.join(map(str,heads))+' |\n| '+' | '.join('---' for _ in heads)+' |\n'+'\n'.join('| '+' | '.join(str(v).replace('|','/') for v in row)+' |' for row in rows))
  body.append('<div class="table-wrap"><table><thead><tr>'+''.join('<th>'+html.escape(str(v))+'</th>' for v in heads)+'</tr></thead><tbody>'+''.join('<tr>'+''.join('<td>'+html.escape(str(v))+'</td>' for v in row)+'</tr>' for row in rows)+'</tbody></table></div>')
(O/'data_coverage_report.md').write_text('\n\n'.join(md)+'\n',encoding='utf8')
style='''body{font:16px/1.6 system-ui,Segoe UI,sans-serif;color:#20333e;background:#f0f4f6;margin:0}main{max-width:1160px;margin:36px auto;padding:48px;background:white;border-top:8px solid #26495c}h1{font-size:34px;line-height:1.2;margin:0 0 20px}h2{font-size:23px;color:#26495c;margin-top:42px;border-bottom:1px solid #d6e0e5;padding-bottom:8px}p{max-width:100ch}.table-wrap{overflow-x:auto;margin:22px 0}table{border-collapse:collapse;width:100%;font-size:14px}th{background:#26495c;color:white;text-align:left;padding:12px}td{padding:10px 12px;border-bottom:1px solid #dce5ea;vertical-align:top}tr:nth-child(even){background:#f3f7f9}td:not(:first-child){font-variant-numeric:tabular-nums}footer{margin-top:40px;color:#536875;font-size:13px}@media print{body{background:white;font-size:10pt}main{margin:0;padding:0;border:0}h2{break-after:avoid}tr{break-inside:avoid}thead{display:table-header-group}table{font-size:8pt}}'''
(O/'data_coverage_report.html').write_text('<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Unmasking the Mind data coverage</title><style>'+style+'</style><main>'+''.join(body)+'<footer>Unmasking the Mind · Pilot 2025 · Coverage snapshot '+html.escape(args.date)+'</footer></main></html>',encoding='utf8')
summary={'date':args.date,'participants':len(all_ids),'laboratory':len(lab),'questionnaire_only':len(qonly),'dyads':len(pairs),'trait_complete_all_four':len(alltrait),'trait_any':len(anytrait),'trait_none':len(all_ids-anytrait),'physiology_rows':physrows,'trait_rows':traitrows,'cohort_rows':cohortrows,'lab_questionnaire_rows':labrows,'behaviour_rows':beh_rows,'overlap_rows':[[n,len(s),paired(s)[0]] for n,s in combos],'score_rows':score_stats,'source_table_sha256':fingerprints}
(O/'data_coverage_summary.json').write_text(json.dumps(summary,indent=2),encoding='utf8')
print(json.dumps({k:v for k,v in summary.items() if k!='source_table_sha256'},indent=2))
