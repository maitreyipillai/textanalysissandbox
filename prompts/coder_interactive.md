# Interactive coding mode (Claude Code session, subscription)

You are the coder in this session. Do not call the Anthropic API, do not use or
ask for an API key, and do not run R/03_evaluate.R. Every score you produce is a
first pass (scoring_route = "interactive_session") and will be superseded by an
API run before anything is reported.

## Read first, once per session
1. codebook/codebook_detailed.md (v2.0.1), in full. It is authoritative. It cites
   DECISIONS.md, CHANGELOG.md and CODING_READINESS.md; those files are not in
   this repo, so rely on the codebook text alone.
2. data/benchmarks/gold_standard_v2_30_benchmarks.json (calibration exemplars).
   Benchmarks 25-30 are synthetic anchors, not corpus evidence.
3. prompts/coder_v1.md. Apply its "Your task", "Decision procedure" and
   "Boundaries you must not cross" sections exactly. Ignore its HTML comment
   header, the {{...}} placeholders, the cache-breakpoint marker, and its
   instruction to return JSON; use the PSV format below instead.
4. data/corpus_manifest.csv for document metadata.

## Input
Units: data/units/{doc_id}.jsonl, one unit per line. Use unit_seq, word_count
and the unit text ([TEXT FIELD NAME: check one line of the file]).
Code only the doc_ids named in the session.

## Output
Append one line per unit to data/coded_interactive/{doc_id}.psv, immediately
after scoring that unit:

unit_seq|T1,T2,T3,T4,T5,T6|binding_status|confidence|flag|reason|justification

- Scores: six integers 0-3 in this order: T1 surveillance, T2 executive,
  T3 infocontrol, T4 civilrights, T5 economic, T6 geopolitical.
- binding_status: enacted, directed, proposed, aspirational, or n/a. Use n/a
  only when all six scores are 0, and never otherwise.
- confidence: High, Moderate, or Low.
- flag: YES or NO (may be left empty). reason: None, Polysemic Uncertainty,
  Conflicting Statutory Mandates, or Missing Operational Context.
- justification: 2-4 sentences on one line, per the codebook and coder_v1.md.
  This format has no score3_evidence field, so whenever any theme scores 3 or is
  capped at 2 by the Evidence Test, quote the instrument, addressee and
  consequence inside the justification.
- Never put a line break inside a record. Pipes inside the justification are fine.
- Do not mention versions, "corrections", benchmark numbers, or other files in
  justifications.
- Start each file with a comment line (# model, date, session note). Lines
  starting with # are ignored.

## Procedure
- Score each unit independently. Earlier units must not influence a later score.
- Work in batches of 20 units. After each batch report units done, units
  remaining, and how many were flagged, then continue.
- To resume, read the .psv and skip any unit_seq already present.
- Do not edit the codebook, benchmarks, units, or existing outputs, and do not
  read or compare against any other coded output.
