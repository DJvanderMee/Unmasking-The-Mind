"""Prepare original SCI items from the private SVS1 export (requires pyreadstat, pandas).

Usage: python prepare_SCI_items.py PROJECT_ROOT GITHUB_ROOT
The raw export stays outside the sharing folder. No scoring is performed here.
"""
from pathlib import Path
import sys
import pandas as pd
import pyreadstat

def prepare(project_root, output_root):
    source = project_root / 'Data/Raw/Questionnaires/AUT-NL-SVS1_March 24, 2026_03.21.sav'
    raw, _ = pyreadstat.read_sav(str(source))
    raw['source_row'] = range(1, len(raw) + 1)
    raw['subject_id'] = raw['ExternalReference.0'].str.strip().str.lower()
    raw = raw[raw.subject_id.notna() & ~raw.subject_id.isin(['', 'test'])].copy()
    raw['subject_id'] = 'sub-' + raw.subject_id.replace({'utm601':'utm054','utm602':'utm114'})
    raw = raw.rename(columns={'SCI_1_1':'sci_1','SCI_2_1':'sci_2'})
    selected = []
    audit = []
    for pid, group in raw.groupby('subject_id', sort=False):
        if len(group) > 1 and pid not in ['sub-utm032','sub-utm316','sub-utm494']:
            raise ValueError(f'Unreviewed duplicate participant: {pid}')
        if pid == 'sub-utm032':
            # Explicit researcher decision: the submission on the laboratory day is true.
            eligible = group[group.EndDate.dt.strftime('%Y-%m-%d').eq('2026-01-13')]
            assert len(eligible) == 1
            chosen = eligible.iloc[0]
            assert chosen[['sci_1','sci_2']].tolist() == [2,5]
            reason = 'Researcher confirmed 13 January submission; exclude 14 January submission.'
        else:
            # Retain first submitted response containing SCI data; an empty attempt
            # cannot replace observed answers. Identical SCI repeats contribute once.
            eligible = group[group[['sci_1','sci_2']].notna().any(axis=1)]
            if eligible.empty:
                eligible = group
            elif len(eligible) > 1:
                assert len(eligible[['sci_1','sci_2']].drop_duplicates()) == 1, pid
            chosen = eligible.sort_values(['EndDate','source_row'],kind='stable').iloc[0]
            reason = 'First submitted nonempty SCI response, or first empty record if no answers.'
        selected.append(chosen[['subject_id','sci_1','sci_2']])
        for _, row in group.iterrows():
            audit.append(dict(subject_id=pid,source_row=row.source_row,
                StartDate=row.StartDate,EndDate=row.EndDate,sci_1=row.sci_1,sci_2=row.sci_2,
                retained=row.source_row == chosen.source_row,reason=reason))
    data = pd.DataFrame(selected).reset_index(drop=True)
    people = pd.read_csv(output_root/'participants.tsv',sep='\t')
    assert not data.subject_id.duplicated().any()
    lookup = people.set_index('subject_id')
    assert data.subject_id.isin(lookup.index).all()
    assert lookup.loc[data.subject_id,'participation_type'].eq('laboratory_completed').all()
    assert lookup.loc[data.subject_id,'batch'].astype(str).eq('2025').all()
    assert data[['sci_1','sci_2']].stack().dropna().isin(range(1,8)).all()
    for c in ['sci_1','sci_2']: data[c] = data[c].astype('Int64')
    (output_root/'phenotype').mkdir(parents=True,exist_ok=True)
    data.to_csv(output_root/'phenotype/sci_items.tsv',sep='\t',index=False,na_rep='n/a')
    (output_root/'documentation/Source_Selection').mkdir(parents=True,exist_ok=True)
    pd.DataFrame(audit).to_csv(output_root/'documentation/Source_Selection/sci_response_selection.tsv',sep='\t',index=False,na_rep='n/a')
    return data

if __name__ == '__main__':
    if len(sys.argv)!=3: raise SystemExit(__doc__)
    prepare(Path(sys.argv[1]),Path(sys.argv[2]))
