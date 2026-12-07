# AI Policy Content Analysis: interactive coding trial (Paper 2)

## Project
Systematic content analysis of national AI strategy documents. Each text unit is
scored independently on all six themes, 0-3 ordinal.

| Key | Theme |
| :--- | :--- |
| T1_surveillance | State Surveillance & Domestic Control |
| T2_executive | Executive Power, Emergency Bypass & Deregulation |
| T3_infocontrol | Information Integrity, Narrative Control & Censorship |
| T4_civilrights | Civil Rights, Privacy & Judicial Guardrails |
| T5_economic | Economic Baseline, Compute Infrastructure & Industrial Policy |
| T6_geopolitical | International Competitiveness, Export Controls & Strategic Rivalry |

## Files in this repo
- Codebook (authoritative): codebook/codebook_detailed.md (v2.0.1)
- Coding instructions for this repo: prompts/coder_interactive.md
- Scoring procedure: prompts/coder_v1.md (follow its procedure; ignore its API plumbing)
- Output schema reference: prompts/output_schema.json
- Calibration benchmarks: data/benchmarks/gold_standard_v2_30_benchmarks.json
- Units to code: data/units/{doc_id}.jsonl (very large documents are in
  data/units_held_back/). Manifest: data/corpus_manifest.csv
- Source PDFs: data/raw_policies/<Country>/<file>.pdf. Documents not yet
  segmented must go through 01_extract.R and 02_segment.R before coding.
- Pilot codes already done: data/coded_interactive/ (13 valid strategies).
- Output: data/coded_interactive/{doc_id}.csv (header and format in prompts/coder_interactive.md)
- Run history and start instructions: METHODS_LOG.txt

## Rules
1. The 0-3 scale measures how coercive the described mechanism is, not whether it
   is in force. Do not code legal force or binding status.
2. No document-class ceiling. Every 3 must pass the Score-3 Evidence Test
   (instrument + addressee + consequence, each quoted in notes). If only two of
   the three are present, score the theme 2, not 3. Do not output flags, except
   the RR column defined in rule 9.
3. Rhetoric is 1, not 0. Themes do not compete.
4. Human Target Constraint: T1 is observation of people (including municipal
   camera networks and safe-city centres, whatever the framing); T5 is telemetry
   of things.
5. Never assign primary/secondary themes. They are derived downstream.
6. Native language in, English out. Never pre-translate source text.
7. Do not code ICL2, ICL3, ICL4 or FIN2 (OECD database pages, not strategies).
8. AI Verify (Singapore) and similar voluntary testing frameworks:
   [your decision: score T4 = 2 if the unit names a specific testing framework
   or toolkit attached to the capability being expanded; score T4 = 1 if it
   only mentions the framework in general terms].
9. Rollback flag (RR): [your decision: only when T4 = 0, or also when T4 > 0].
   Definition: the unit names an existing protection, states an intent to
   repeal, eliminate, weaken or exempt it, and attributes the action to the
   government.

## Interactive sessions
- Do not call the Anthropic API or use an API key. You are the coder.
- Follow prompts/coder_interactive.md for input and output format.
- All output is a first pass (scoring_route = interactive_session), not
  reproducible, and must be superseded by an API run before anything is reported.
- Never edit the codebook, benchmarks, units, or existing outputs.
- Units that are front or back matter (ISBN, publication details, acknowledgements,
  contents) get all zeros, confidence 3, and notes "front/back matter".
- After each batch, update data/coded_interactive/README.md with the units done
  per document, so a new session can resume.
