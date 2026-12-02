# Health-Insurance Claims Cost Analysis

Prepared for **EXL**: Data & AI Internship 2027 (London). A short analysis showing how I take a business question from raw data to SQL, an Excel model and an executive recommendation.

**Question:** which policyholders drive claims cost, and what should an insurer do about it?

**Data:** 1,338 US health-insurance policies (age, sex, BMI, children, smoker, region, annual charges in USD). Public dataset from B. Lantz, *Machine Learning with R*: https://github.com/stedy/Machine-Learning-with-R-datasets

## Key findings
- Smokers are **20.5%** of policies but **49.5%** of claims cost.
- Smokers with BMI 30+ are **10.8%** of policies but **33.9%** of claims cost, at **3.1x** the average claim.
- Average charge rises with every age band, from $9.2k (18-29) to $17.9k (50+).

## Recommendations
1. **Target obese smokers first** with a cessation and weight-management programme.
2. **Move to risk-tiered pricing:** cost relativities range from 0.6x to 3.1x of the average policy.
3. **Screen before age 50**, when cost starts to climb steeply.

## Files
| File | Contents |
|---|---|
| `insurance_cost_drivers.xlsx` | Live-formula workbook: Summary, Pivots, Scenario and Data sheets |
| `segmentation_queries.sql` | SQL segmentation queries behind the pivots |
| `insurance_cost_drivers_deck.pdf` | 6-slide executive deck |

## Method
SQL segmentation (smoking status, BMI band, age band, region), then pivot-style summaries rebuilt in Excel with formulas so every figure recalculates. A three-scenario (low/base/high) model sizes the programme in recommendation 1.

## Limits
- One year of cross-sectional data: it shows where cost concentrates, not what causes it.
- The Scenario sheet's take-up, savings rate and programme cost ($1,000 per participant) are **illustrative assumptions**, not findings from the data. Replace them with trial evidence before relying on the savings figures.

## Author
George Sorial, MEng Robotics Engineering, Queen Mary University of London
