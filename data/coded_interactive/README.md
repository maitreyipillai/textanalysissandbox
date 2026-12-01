Interactive first-pass outputs (.psv) are written here, one file per document.

## Progress (interactive first pass; scoring_route = interactive_session)

Output format is CSV per prompts/coder_interactive.md (`{doc_id}.csv`, QUOTE_ALL, UTF-8).
To resume a document, read its CSV and skip any unit_seq already present.

| doc_id | units in file | unit_seq done | total units | status |
| :--- | :--- | :--- | :--- | :--- |
| NZ1 | 23 | 1-23 | 23 | complete |
| ICL3 | 8 | 1-8 | 8 | complete |
| ICL2 | 9 | 1-9 | 9 | complete |
| ICL4 | 9 | 1-9 | 9 | complete |
| FIN2 | 11 | 1-11 | 11 | complete |
| SWE3 | 12 | 1-12 | 12 | complete |
| SWE2 | 19 | 1-19 | 19 | complete |
| ICL1 | 25 | 1-25 | 25 | complete |
| SWE1 | 24 | 1-24 | 24 | complete |
| SAU1 | 31 | 1-31 | 31 | complete |
| FIN1 | 32 | 1-32 | 32 | complete |
| US1 | 36 | 1-36 | 36 | complete |
| UAE1 | 39 | 1-39 | 39 | complete |
| SING2 | 45 | 1-45 | 45 | complete |
| AUS1 | 48 | 1-48 | 48 | complete |
| ZAM1 | 48 | 1-48 | 48 | complete |
| ITA2 | 57 | 1-57 | 57 | complete |

Notes: NZ1 unit_seq 1 (imprint/ISBN page) coded as front/back matter (all zeros).
All rows are a non-reproducible first pass and must be superseded by an API run before reporting.
