# Blinkit Delivery SLA Diagnostic - Dashboard Specification

## 1. Worksheet Specifications

### W1 - Daily Trend

- Data source: daily_compliance.csv
- Columns: Order Date (Exact Date, Continuous)
- Rows: SUM(Compliance Pct)
- Marks type: Line
- Colour: Blue
- Mark labels: Off
- Sort: Order Date, chronological ascending
- Filters: None
- Total marks: 28 daily observations

#### Annotations

Point annotation:
"31 Oct: 72.86%
7.14 pp below 80% target."

Area annotation:
"Last 7 days (26 Oct – 1 Nov)
76.14% vs 80.97% in first 7 days.
Decline: 4.83 pp."

#### Displayed Values

| Metric | Date | Compliance |
|---|---|---:|
| First day | 2026-10-05 | 76.50% |
| Last day | 2026-11-01 | 73.91% |
| Lowest day | 2026-10-31 | 72.86% |

#### Interpretation

Compliance declined from 80.97% in the first seven
days to 76.14% in the last seven days, a decrease
of 4.83 percentage points. The cause is unknown.

### W2 - Cluster-Band Cells

- Data source: cluster_band_cells.csv
- Columns: SUM(Compliance Pct)
- Rows: Cell Label
- Marks type: Bar
- Colour: Bottleneck Highlight
- Mark labels: Show all compliance values
- Sort: Ascending by SUM(Compliance Pct)
- Filter: City (Bengaluru and Mumbai)
- Default filter selection: All
- Filter scope: Only this worksheet
- Annotations: None
- Total marks: 24 cluster-band cells

#### Calculated Field - Bottleneck Highlight

IF [Rank Overall] <= 3 THEN
    "Bottleneck"
ELSE
    "Other"
END

#### Colour Settings

- Bottleneck: Red (three lowest-ranked cells)
- Other: Grey (remaining 21 cells)

#### Highlighted Values

| Overall Rank | Cell Label | Compliance |
|---:|---|---:|
| 1 | Whitefield - Lunch | 42.63% |
| 2 | Andheri - Evening | 48.49% |
| 3 | Koramangala - Evening | 59.54% |

#### Interpretation

Three of the 24 cluster-band cells have compliance
below 60%. Whitefield - Lunch is the lowest-performing
cell at 42.63%, which is 37.37 percentage points
below the 80% SLA target.

The highlighted cells are priorities for operational
investigation. The cause of their low compliance
is unknown.

### W3 - Worst N

- Data source: cluster_band_cells.csv
- Columns: SUM(Compliance Pct)
- Rows: Cell Label
- Marks type: Bar
- Colour: Bottleneck Highlight
- Bottleneck: Red
- Other: Grey
- Mark labels: Show compliance values
- Sort: Ascending by SUM(Compliance Pct)
- Axis range: Fixed, 0 to 100
- Annotations: None

#### Parameter Settings

- Parameter name: Worst N
- Data type: Integer
- Current value: 3
- Allowable values: Range
- Minimum: 3
- Maximum: 7
- Step size: 1
- Parameter control: Visible on dashboard

#### Filter Settings

- Filter field: Cell Label
- Filter tab: Top
- Filter method: By field
- Selection: Bottom
- Number of cells: Worst N parameter
- Measure: Compliance Pct
- Aggregation: SUM
- City filter: Not applied

#### Verified Results - N = 3

| Rank | Cell Label | Compliance |
|---:|---|---:|
| 1 | Whitefield - Lunch | 42.63% |
| 2 | Andheri - Evening | 48.49% |
| 3 | Koramangala - Evening | 59.54% |

#### Verified Results - N = 5

| Rank | Cell Label | Compliance |
|---:|---|---:|
| 1 | Whitefield - Lunch | 42.63% |
| 2 | Andheri - Evening | 48.49% |
| 3 | Koramangala - Evening | 59.54% |
| 4 | Powai - Evening | 74.26% |
| 5 | Powai - Lunch | 77.87% |

#### Validation

Both parameter settings were tested in Tableau.
N = 3 displayed three bars and N = 5 displayed
five bars, matching the SQL export.

The parameter was restored to 3 after testing.

W3 is deliberately excluded from the City filter
to preserve the global lowest-N ranking.

### W4 - Category

- Data source: category_compliance.csv
- Columns: SUM(Compliance Pct)
- Rows: Category
- Marks type: Bar
- Colour: Category Highlight
- Mark labels: Show compliance values
- Sort: Ascending by SUM(Compliance Pct)
- Filters: None
- Annotations: None
- Total marks: 5 categories

#### Calculated Field - Category Highlight

IF [Category] = "Fruits & Vegetables" THEN
    "Bottleneck"
ELSE
    "Other"
END

#### Colour Settings

- Bottleneck: Red (Fruits & Vegetables)
- Other: Grey (remaining four categories)

#### Displayed Values

| Category | Compliance |
|---|---:|
| Fruits & Vegetables | 62.40% |
| Household | 81.63% |
| Snacks & Beverages | 83.56% |
| Personal Care | 84.57% |
| Dairy & Bread | 84.74% |

#### Interpretation

Fruits & Vegetables is the lowest-performing
category at 62.40%, which is 17.60 percentage
points below the 80% SLA target.

The remaining four categories exceed the 80%
target. The cause of the lower compliance in
Fruits & Vegetables is unknown.

### W5 - Big Numbers

- Data source: kpi_summary.csv
- Columns: Measure Names
- Rows: None
- Marks type: Text
- Text: Measure Values
- Colour: Dark grey
- Font size: 28 pt
- Font style: Bold
- Number format: Two decimal places with % suffix
- Fit: Entire View
- Sort: Manual measure order
- Filter: Measure Names
- Annotations: None
- Total marks: 3

#### Selected Measures

- SUM(Overall Compliance Pct)
- SUM(First 7 Days Pct)
- SUM(Last 7 Days Pct)

#### Displayed Values

| KPI | Compliance |
|---|---:|
| Overall Compliance | 79.01% |
| First 7 Days | 80.97% |
| Last 7 Days | 76.14% |

#### Interpretation

Overall compliance is 79.01%, which is 0.99
percentage points below the 80% SLA target.

Compliance declined by 4.83 percentage points
from the first seven days to the last seven days.

The percentages are taken directly from the
SQL-generated KPI summary rather than calculated
as simple averages of daily compliance.

## 2. Dashboard Assembly and Interactivity

### Dashboard Settings

- Dashboard name: Blinkit SLA Dashboard
- Size: Fixed, 1400 x 1100 pixels
- Layout type: Tiled
- Title object: Text
- Title text: Blinkit — Delivery SLA Diagnostic

### Worksheet Arrangement

- Top: Dashboard title
- Below title: W5 Big Numbers
- Middle: W1 Daily Trend
- Bottom left: W2 Cluster-Band Cells
- Bottom right (upper): W3 Worst N
- Bottom right (lower): W4 Category
- Right sidebar: Bottleneck Highlight legend,
  Worst N parameter and City filter

### City Filter

- Filter field: City
- Available values: Bengaluru and Mumbai
- Default selection: All
- Apply to Worksheets: Only This Worksheet
- Applicable worksheet: W2 Cluster-Band Cells

| Worksheet | Affected | Reason |
|---|---|---|
| W1 | No | Daily data has no city field |
| W2 | Yes | City filter is applied directly |
| W3 | No | Deliberately excluded |
| W4 | No | Category data has no city field |
| W5 | No | KPI summary has no city field |

W3 shares the same data source as W2 but is
deliberately excluded from the City filter.

Applying the City filter to W3 could return
fewer than N bars rather than the selected city's
own lowest N cells. W3 therefore preserves the
global lowest-N ranking.

### City Filter Validation

Selecting Bengaluru only reduced W2 from
24 bars to 12 bars.

W3 continued to display the same three global
bottleneck cells, including Andheri - Evening
(48.49%), which belongs to Mumbai.

W1, W4 and W5 remained unchanged.

Restoring All returned W2 to 24 bars.

### Dashboard Filter Action

- Action name: W2 to W3 Filter
- Action type: Filter
- Source worksheet: W2 Cluster-Band Cells
- Target worksheet: W3 Worst N
- Run action on: Select
- Target filter: Selected fields
- Source field: Cell Label
- Target field: Cell Label
- Clearing selection: Show all values

### Filter Action Validation

With Worst N set to 3, selecting the
Whitefield - Lunch bar in W2 resulted in
W3 displaying only Whitefield - Lunch (42.63%).

Clearing the selection restored the three
global worst cells:

- Whitefield - Lunch: 42.63%
- Andheri - Evening: 48.49%
- Koramangala - Evening: 59.54%

Both filter tests were performed in Tableau.

Final dashboard state:
- City: All
- Worst N: 3
- No active bar selection

## 3. Five-Point Data Story

### Story Point 1 - Overall SLA Performance

- Caption: Overall SLA compliance is 79.01%,
  falling 0.99 percentage points below the 80% target.
- View: W5 Big Numbers
- Annotation: None

### Story Point 2 - Declining Compliance

- Caption: Compliance declined from 80.97% in
  the first seven days to 76.14% in the last
  seven days, a decline of 4.83 percentage points.
- View: W1 Daily Trend
- Point annotation:
  "31 Oct: 72.86%
  7.14 pp below 80% target."
- Area annotation:
  "Last 7 days (26 Oct – 1 Nov)
  76.14% vs 80.97% in first 7 days.
  Decline: 4.83 pp."

### Story Point 3 - Operational Bottlenecks

- Caption: Three of the 24 cluster-band cells
  have compliance below 60%.
- View: W2 Cluster-Band Cells
- Highlighted cells:
  - Whitefield - Lunch: 42.63%
  - Andheri - Evening: 48.49%
  - Koramangala - Evening: 59.54%
- Annotation: None

### Story Point 4 - Prioritising the Worst Cells

- Caption: Whitefield - Lunch is the lowest-performing
  cell at 42.63%, compared with the 80% SLA target.
- View: W3 Worst N
- Parameter: Worst N = 3
- Annotation: None

### Story Point 5 - Category-Level Risk

- Caption: Fruits & Vegetables achieves only 62.40%
  compliance, while the other four categories
  exceed the 80% target.
- View: W4 Category
- Annotation: None