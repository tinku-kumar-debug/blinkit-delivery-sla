# Blinkit Delivery SLA Diagnostic

## 1. Stakeholder Grid

| Stakeholder | Interest | Influence | Quadrant | Action |
|---|---|---|---|---|
| Regional Operations Director | High | High | Manage Closely | Review weekly SLA performance and approve operational decisions. |
| Dark-Store Managers | High | High | Manage Closely | Validate cluster performance and implement staffing changes. |
| Rider-Fleet Lead | High | High | Manage Closely | Review rider availability and adjust allocation. |
| Finance Team | Low | High | Keep Satisfied | Provide cost implications of additional staffing and riders. |
| Data Team | High | High | Manage Closely | Validate delivery timestamps, data quality and KPI calculations. |
| Category Team | High | Low | Keep Informed | Share category-level performance to support promotion planning. |

### Official Number Owners

- Data Team: Delivery timestamps, order status and delivery duration.
- Regional Operations Director: Official SLA compliance KPI and its target.

The KPI must reconcile with the validated delivery records and the agreed SLA definition.
## 2. Questions and Playback

### Reframing Poor Questions

| Original Question | Improved Open-ended Question | Why the Original Question Is Poor |
|---|---|---|
| Do you want a bar chart or a line chart? | What information do you need to identify underperforming clusters and make operational decisions? | It focuses on chart selection before understanding the business problem. |
| Should it be real-time? | How frequently do you review delivery performance, and how often can you act on the findings? | It assumes real-time reporting may be necessary without understanding the decision-making frequency. |
| Do you need every late order listed? | What level of detail would help you identify where additional riders or staff are needed? | It assumes individual order details are useful without establishing the required level of analysis. |

### Playback

The regional operations director initially requested a real-time dashboard listing every late order across all stores. However, her actual need is to identify underperforming dark-store clusters and hour bands to support decisions about rider allocation, staffing and new-customer promotions. The current city-wide weekly average hides local performance problems. We will build a weekly SLA diagnostic with cluster, hour-band and product-category analysis, highlighting areas below the 80% compliance target. Real-time monitoring and individual late-order listings are not required for the weekly operational review.

## 3. Ask → Need → Build

| Stakeholder Ask | Actual Business Need | Proposed Solution |
|---|---|---|
| Real-time dashboard | Identify underperforming areas in time for the weekly operational review. | A weekly SLA dashboard with daily compliance trends. |
| List every late order | Identify recurring delivery bottlenecks rather than reviewing individual orders. | Ranked cluster and hour-band compliance views highlighting the worst-performing segments. |
| Monitor all stores | Determine which clusters and hours require targeted operational intervention. | Cluster and hour-band analysis with a city filter and comparison against the 80% SLA target. |

### Need Statement

The regional operations director needs to identify underperforming dark-store clusters and hour bands every week so that she can allocate riders and staff where needed, make informed promotion decisions, and achieve at least 80% SLA compliance in every cluster and hour band by the end of the next quarter.

## 4. KPI Definition

| Field | Specification |
|---|---|
| Name | Sub-10-Minute Compliance |
| Definition | Percentage of delivered orders completed within 10 minutes, including orders taking exactly 10 minutes. |
| Question Answered | Are delivered orders meeting the 10-minute delivery promise across clusters and hour bands, and where is intervention required? |
| Formula | (Number of delivered orders with delivery_minutes <= 10 / Total number of delivered orders) × 100 |
| Counted On | Individual delivered orders. Cancelled orders are excluded from both numerator and denominator. |
| Date Used | order_date |
| Cut By | City, dark-store cluster, hour band and product category. |
| Target | At least 80% compliance in every cluster and hour band. |
| Deadline | End of the next quarter. |
| Starting Point | 79.01% overall SLA compliance, calculated in Part B, Task 3(a), for the four-week period from 2026-10-05 to 2026-11-01. |
| Owner | Regional Operations Director |
| Source | orders table in blinkit_sla.db |

### Boundary Note

Under the agreed SLA rule (delivery_minutes <= 10), overall compliance is 79.01%. If the rule were changed to delivery_minutes < 10, compliance would fall to 57.75%.

The difference between the two reported figures is 21.26 percentage points. This demonstrates why the treatment of orders delivered in exactly 10 minutes must be explicitly documented.

The official KPI uses delivery_minutes <= 10 and excludes cancelled orders from the denominator. The current overall compliance is 0.99 percentage points below the 80% target.

## 5. Decision Log and Scope

### Decision Log

| Date | Decision | Roles Agreeing | Why It Matters |
|---|---|---|---|
| 2026-12-02 | Orders delivered in exactly 10 minutes are counted as on time. | Regional Operations Director, Data Team | Ensures consistent SLA measurement across SQL, spreadsheets and dashboards. |
| 2026-12-02 | Cancelled orders are excluded from SLA compliance calculations. | Regional Operations Director, Data Team | Prevents orders without delivery times from distorting compliance. |
| 2026-12-02 | Reporting will support a weekly operational review rather than real-time monitoring. | Regional Operations Director | Aligns reporting frequency with the director's ability to take action. |

The decisions above are documented from the supplied simulated business scenario. No actual stakeholder meetings were conducted.

### In Scope

- Analysis of four weeks of simulated delivery data.
- SLA compliance by city, cluster, hour band and product category.
- Identification and ranking of underperforming segments.
- Statistical analysis of selected focus cells.
- Dashboard specification and actionable operational recommendations.

### Out of Scope

| Item | Reason |
|---|---|
| Real-time dashboard refresh | The director reviews performance weekly and cannot act on daily updates. |
| Individual late-order monitoring | The operational decision requires segment-level bottleneck identification rather than individual order tracking. |
| Automated rider allocation | The project supports operational decisions but does not implement staffing or allocation systems. |
| Root-cause confirmation | The supplied dataset does not contain sufficient evidence to establish the causes of delivery delays. |
