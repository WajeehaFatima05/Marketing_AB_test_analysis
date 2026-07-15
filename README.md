# Marketing A/B Test: Does Advertising Increase Conversion Rate?

## Business Question
A company ran a marketing campaign where most users were shown an advertisement, 
while a smaller control group saw a Public Service Announcement (PSA) instead. 
This project analyzes whether the ad campaign actually drives more conversions, 
or whether any observed difference could be due to random chance — and whether 
the effect is large enough to justify scaling the campaign.

## Dataset
- Source: [Marketing A/B Testing (Kaggle)](https://www.kaggle.com/datasets/faviovaz/marketing-ab-testing)
- 588,101 users, 7 columns (test group, conversion status, total ads seen, 
  most-active ad day/hour)
- No missing values after cleaning (1 corrupted row removed during import)

## Tools
- **MySQL** — data cleaning, exploration, and aggregation (group sizes, conversion rates, segmentation)
- **Python (statsmodels)** — statistical significance testing (z-test, confidence interval), 
  since MySQL isn't built for hypothesis testing

## Method
1. Cleaned and loaded data into MySQL, verified group sizes and data integrity
2. Calculated conversion rate per group directly in SQL
3. Ran a two-proportion z-test in Python to test whether the difference in 
   conversion rates is statistically significant
4. Calculated a 95% confidence interval to estimate the true size of the effect
5. Translated the statistical result into an estimated business impact

## Key Findings

| Group | Users | Conversions | Conversion Rate |
|-------|-------|-------------|------------------|
| Ad    | 564,577 | 14,423 | 2.55% |
| PSA   | 23,524  | 420    | 1.79% |

- **Observed lift:** 0.77 percentage points
- **Statistical significance:** z = 7.37, p < 0.001 (effectively p ≈ 0) — 
  the difference is extremely unlikely to be due to random chance
- **95% Confidence Interval:** 0.60 to 0.94 percentage points — even at the 
  conservative lower bound, the effect is meaningful
- **Note on sample imbalance:** the PSA group is considerably smaller (23,524 
  vs 564,577), which widens its confidence interval and warrants caution in 
  over-interpreting PSA-specific segments

## Business Impact (Illustrative)
Using a hypothetical audience of 1,000,000 users and an assumed $15 value per 
conversion (illustrative — actual revenue data wasn't available in this dataset):

- Extra conversions from the ad lift: ~7,700
- Estimated incremental value: ~$115,500

*This is a projection based on stated assumptions, not real financial data — 
intended to demonstrate how a statistical result would translate into a 
business decision.*

## Recommendation
The ad campaign shows a statistically robust and practically meaningful 
increase in conversion rate. Recommend continuing and scaling the campaign, 
pending real cost and revenue figures from the business to refine the 
impact estimate.

## Repository Structure
- `sql/sql_file` — table creation, cleaning, and aggregation queries
- `analysis_significance_test.py` — significance testing and confidence interval calculation
- `README.md` — this file
