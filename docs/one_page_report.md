# Blinkit Delivery SLA Diagnostic

## 1. Headline

Overall SLA compliance was 79.01% against the 80% target, declining 4.83 percentage points between the first and last seven days.

## 2. Audience and Timeline

Mumbai and Bengaluru operations leadership; proposed decision date: 12 December 2026.

## 3. Data Source and Period

Simulated Blinkit data, 5 October to 1 November 2026: 6,000 orders, including 5,616 delivered and 384 cancelled. SLA compliance is the share of delivered orders completed within 10 minutes inclusive; cancellations are excluded.

## 4. Decision Required

Head of Operations: approve targeted investigations before operational changes.

## 5. What We Found

- **F1:** Overall compliance missed the 80% target by 0.99 percentage points.
- **F2:** First seven days: 80.97%; last seven: 76.14%; lowest day: 31 October, 72.86%, below the 80% target; cause unknown.
- **F3:** 8 of 24 cells missed the 80% target; three fell below 60%: Whitefield - Lunch 42.63%, Andheri - Evening 48.49%, Koramangala - Evening 59.54%. Thane - Morning exceeded 80% at 93.40%; cause unknown.
- **F4:** Andheri - Evening mean 11.95 minutes and median 11 minutes exceed the 10-minute threshold; SD 3.71 minutes; cause unknown.
- **F5:** Fruits & Vegetables compliance was 62.40% versus the 80% target; cause unknown.

## 6. Evidence

- F1: `kpi_summary.csv`; `docs/requirements.md`
- F2: `kpi_summary.csv`; `daily_compliance.csv`
- F3: `cluster_band_cells.csv`; `blinkit_statistics.xlsx`
- F4: `blinkit_statistics.xlsx`
- F5: `category_compliance.csv`

## 7. Recommendation (Proposed)

- **Investigate** Whitefield - Lunch and Andheri - Evening delays.
- **Review** Koramangala - Evening against Thane - Morning practices.
- **Audit** Fruits & Vegetables fulfilment.

## 8. Next Steps (Proposed)

| Action | Owner role | Due date |
|---|---|---|
| Hotspot investigation | Regional Operations Manager | 19 Dec 2026 |
| Cross-cluster review | Regional Operations Lead | 19 Dec 2026 |
| Category audit | Category Operations Lead | 23 Dec 2026 |

## 9. Limitations

Simulated four-week data may not generalise. Single-day estimates are noisy (approximately 200 delivered orders daily). Staffing, demand and fulfilment delays are untested explanations; cause unknown. Cancellation effects are not assessed.
