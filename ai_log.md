# AI-Assisted Drafting and Validation Log

## 1. Original Prompt

## Task

Draft a one-page business decision report titled "Blinkit Delivery SLA Diagnostic" using only the verified findings provided below.

## Context

The project analyses simulated Blinkit delivery data for Mumbai and Bengaluru from 5 October to 1 November 2026.

SLA compliance means the percentage of delivered orders completed within 10 minutes, including exactly 10 minutes. Cancelled orders are excluded. The compliance target is 80%.

### Verified data

| Metric | Verified value |
|---|---:|
| Total orders | 6,000 |
| Delivered orders | 5,616 |
| Cancelled orders | 384 |
| SLA target | 80% |
| Overall compliance | 79.01% |
| Overall target shortfall | 0.99 percentage points |
| First 7 days | 80.97% |
| Last 7 days | 76.14% |
| Weekly decline | 4.83 percentage points |
| Lowest day (31 October) | 72.86% |
| Whitefield - Lunch | 42.63% |
| Andheri - Evening | 48.49% |
| Koramangala - Evening | 59.54% |
| Thane - Morning | 93.40% |
| Fruits & Vegetables | 62.40% |
| Cells below 60% | 3 of 24 |
| Cells below 80% | 8 of 24 |
| Andheri - Evening mean | 11.95 minutes |
| Andheri - Evening median | 11 minutes |
| Andheri - Evening standard deviation | 3.71 minutes |
| Approximate delivered orders per day | 200 |

### Evidence files

- docs/requirements.md
- kpi_summary.csv
- daily_compliance.csv
- cluster_band_cells.csv
- category_compliance.csv
- blinkit_statistics.xlsx
- docs/dashboard_spec.md

## Constraints

- Maximum 350 words.
- Use AI for writing only, not recomputation.
- Use only the supplied verified numerical findings.
- Do not invent causes or additional statistics.
- Write "cause unknown" wherever causation cannot be established.
- Identify the benchmark for every comparison.
- Include no more than five concise findings.
- Provide at least three actionable recommendations tied to specific cells, clusters or categories.
- Each recommendation must begin with an action verb.
- Acknowledge that single-day figures are noisy because there are approximately 200 delivered orders per day.
- Clearly distinguish proposed actions from established findings.
- Reference evidence using plain repository file paths.

## Format

Use the following labelled sections:

1. Headline
2. Audience and Timeline
3. Data Source and Period
4. Decision Required
5. What We Found
6. Evidence
7. Recommendation
8. Next Steps (include an owner role and proposed due date for each action)
9. Limitations

Use professional, concise business language and Markdown formatting.

## 2. AI Tools Used

- Claude (Free plan): Initial report drafting
  and prompt-based revision, as required by
  the assignment.

- ChatGPT (Plus): Additional draft review,
  feedback and final editorial refinements.
  Also provided step-by-step technical guidance
  during the project.

- Numerical findings were calculated using
  SQL and Excel and checked against the
  Tableau views.

## 3. Problems Identified in the First Draft

| Problem | Prompt Change |
|---|---|
| Headline contained three sentences. | Require exactly one sentence containing the main numerical findings. |
| Evidence files were listed without mapping them to specific findings. | Require each finding to be mapped to its supporting repository file. |
| The concentration of the overall shortfall was asserted without sufficient supporting evidence. | Remove the unsupported claim and state only verified cell-level findings. |
| The report contained repetitive information. | Reduce the report to approximately 300 words. |
| The decision-maker was not explicitly identified. | Require explicit identification of who must approve the decision. |

## 4. Revised Prompt

Revise your previous draft using the same verified data.

Correct the following problems:

1. Replace the three-sentence headline with exactly one sentence containing overall compliance, the 80% target and the weekly decline.
2. Map each finding to its specific supporting repository file in the Evidence section instead of providing a generic list of files.
3. Remove the unsupported claim that the overall shortfall is concentrated in a few cells. State only the verified cell-level findings.
4. Reduce the report to approximately 300 words, with an absolute maximum of 350 words, including headings and next steps.
5. Ensure the Decision Required section explicitly identifies who must approve the decision.
6. Include the exact phrase "cause unknown" wherever causation cannot be established.

Retain all nine required labelled sections, at least three verb-led recommendations, owner roles, proposed due dates and the limitation concerning noisy daily figures.

Use the original verified numbers without recomputing or inventing any statistics. Keep recommendations clearly distinguished from established findings.

Return only the revised Markdown report.

## 5. Validation Note

### Title

Blinkit Delivery SLA Diagnostic - Report Validation

### Sources

- docs/requirements.md
- blinkit_sla.db
- 01_foundations.sql
- 02_aggregation_joins.sql
- 03_segments.sql
- 04_trend.sql
- kpi_summary.csv
- daily_compliance.csv
- cluster_band_cells.csv
- category_compliance.csv
- focus_delivery_minutes.csv
- blinkit_statistics.xlsx
- docs/dashboard_spec.md

### AI Usage

Claude Free was used to generate the initial
report and revise it using a structured
correction prompt.

ChatGPT Plus provided additional review,
technical guidance and final editorial
refinements.

The report drafting prompt used previously
verified numerical findings rather than asking
AI to recompute the results.

### Manual Checks Actually Performed

- Verified 6,000 total orders, including
  5,616 delivered and 384 cancelled orders.
- Checked the overall SLA compliance of 79.01%.
- Verified all five exported CSV files and
  their row counts.
- Checked descriptive statistics and confidence
  intervals for the three focus cells.
- Confirmed that three cluster-band cells were
  below 60% and eight were below 80%.
- Confirmed that XLOOKUP reconciliation returned
  Yes for all three focus cells.
- Tested the Tableau Worst N parameter at
  N = 3 and N = 5.
- Confirmed that the City filter affected W2
  only, while W3 retained its global ranking.
- Tested the W2-to-W3 filter action by selecting
  Whitefield - Lunch and clearing the selection.

### Changes Made

- Replaced the original headline with a
  single numerical sentence.
- Removed unsupported claims.
- Mapped individual findings to evidence files.
- Added the KPI summary as evidence for the
  weekly compliance comparison.
- Clarified the SLA denominator and benchmarks.
- Identified the decision-maker.
- Refined recommendations, proposed owner roles
  and due dates.
- Added untested alternative explanations
  without presenting them as established causes.
- Removed repetitive information.

### Analysis Limits

- The dataset is simulated and covers only
  four weeks.
- Single-day compliance estimates are noisy,
  with approximately 200 delivered orders
  per day.
- The analysis identifies performance patterns
  but does not establish causation.
- Staffing, demand and fulfilment delays are
  possible but untested explanations.
- Cancelled orders are excluded from compliance.
- Recommendations, owner roles and due dates
  are proposed, not actual company commitments.
- The findings may not generalise to real-world
  Blinkit operations.