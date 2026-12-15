# Wooden Lounger Sales in Azerbaijan
## A comparison of the 2025 and 2026 summer seasons

Nur Rzayev

[R analysis](analysis.R) · [SQLite analysis](analysis.sql) · [Seasonal sales](sales.csv) · [Campaign data](ads.csv)

### Summary

Nur Rzayev built a website and managed targeted Meta campaigns for a small wooden lounger business in Azerbaijan. Reported seasonal unit sales increased from 96 in 2025 to about 138 in 2026, a rise of roughly 44%. Three campaigns shown in Meta Ads Manager recorded 403 conversation starts on USD 598.79 in spending, or USD 1.49 per conversation. The business reported approximately AZN 48,000 in total 2026 seasonal revenue, including add-ons.

### Research question

How did wooden lounger sales and the customer mix change between the summers of 2025 and 2026, when Nur took on marketing and advertising?

### What changed

Nur built the business website and ran targeted Meta Ads on Instagram and Facebook, selecting audiences by interests. The business had mainly sold to individuals. It subsequently reported orders from hotels, beach clubs and leisure venues, including an order of 18 loungers from a customer in Lerik. Optional products included mattresses, tables, umbrellas and wheels. Large orders could receive individually negotiated discounts.

| Measure | Summer 2025 | Summer 2026 |
|---|---:|---:|
| Loungers sold | 96 | About 138 |
| Change in unit sales | | About 42 more units, roughly 44% growth |
| Reported lounger-only revenue | Unavailable | About AZN 33,000–34,000 |
| Reported total revenue including add-ons | Unavailable | About AZN 48,000 |
| Sales valued at AZN 240 per lounger | AZN 23,040 | About AZN 33,120 |

The base-price row values each season’s volume at the stated base price. It is a comparison at a common price. The calculation for unit growth is (138 − 96) ÷ 96 = 43.75%, or roughly 44% given the approximate 2026 count.

### Estimated sales by period

| Period | Share used | 2025 modeled units | 2026 estimated units |
|---|---:|---:|---:|
| June | 21% | 20 | 29 |
| July | 43% | 41 | 59 |
| August through September 10 | 36% | 35 | 50 |
| Total | 100% | 96 | 138 |

The 2026 breakdown uses the reported estimates of 20–22% in June and about 43% in July. I used 21% for June and assigned the remaining 36% to the final period. The 2025 column applies the same shares as a modeling assumption because monthly counts were unavailable. Counts were rounded to whole units and reconciled to the seasonal totals. The 2025 seasonality remains unverified.

### Unit economics

The stated base selling price was AZN 240. Estimated production cost, including the protective finish, was AZN 96 per lounger. The difference of AZN 144 represents 60% of the base price, before discounts, advertising and other expenses. Mattresses were priced at AZN 80 for the 5 cm version and AZN 135 for the 10 cm version.

### Estimated revenue by period, 2026

All loungers were sold with mattresses, according to the business. The estimated mix was half 5 cm mattresses at AZN 80 and half 10 cm mattresses at AZN 135. With the AZN 240 base price, this gives an average list price of AZN 347.50 per set.

| Period | Estimated units | Loungers at base price (AZN) | Loungers and mattresses at list prices (AZN) |
|---|---:|---:|---:|
| June | 29 | 6,960 | 10,077.50 |
| July | 59 | 14,160 | 20,502.50 |
| August through September 10 | 50 | 12,000 | 17,375.00 |
| Total | 138 | 33,120 | 47,955.00 |

The model applies the same mattress mix to each period. The reported total of about AZN 48,000 includes mattresses, wheels and tables. Its closeness to the list-price estimate does not establish how much each add-on contributed or how much customers saved through discounts. The monthly figures are estimates pending reconciliation with the order ledger.

### Meta Ads campaign results

| Campaign label | Conversations started | Spend (USD) | Cost per conversation (USD) |
|---|---:|---:|---:|
| Engagement, 13.07 | 314 | 419.95 | 1.34 |
| New messages campaign | 63 | 147.22 | 2.34 |
| Engagement, 25.08 | 26 | 31.62 | 1.22 |
| Three visible campaigns | 403 | 598.79 | 1.49 |

The 13.07 campaign reached 70,916 in Azerbaijan and recorded a 0.21% CTR in the location view. Instagram led Facebook in conversations on the platform chart, and the 35–44 age group led on the demographic chart. The three-campaign cost per conversation is total spend divided by total conversation starts.

Source: Meta Ads Manager screenshots supplied for this case study. The detailed campaign view uses the Maximum date filter. The calendar year and exact reporting dates are not visible. The dashboard also shows USD 2,217.40 in total spend, with no visible reporting period. Campaign conversations are an inquiry metric. Linking them to orders is necessary to measure sales conversion or advertising return.

### What the data support

Unit sales were higher in the second season. The reported corporate orders show that the business served a wider range of customers, although the change in corporate share cannot be measured from the available figures. Two seasonal totals cannot establish how much growth came from advertising, website changes, large orders or other factors.

### Sources and scope

Seasonal sales, prices, costs, and revenue are based on the business’s account. The sales breakdown for 2026 uses the reported seasonal shares. The 2025 breakdown applies those same shares as a model. The campaign metrics come from Meta Ads Manager screenshots and cover only the visible campaigns. The 70,916 reach figure applies to the 13.07 campaign in Azerbaijan. Season-wide reach and impressions are unavailable. The advertising reporting dates and order-level attribution are unavailable, so the case reports advertising response and seasonal sales as separate measures.
### Reproduce the results

From the project directory run `Rscript analysis.R` with base R to print the results and generate results.pdf with two charts. Run `sqlite3 -header -column :memory: < analysis.sql` for a standalone SQL calculation. The SQL input rows mirror the CSV files and store ad costs in cents. Update both copies if the data change.

The expected checks are 43.75% unit growth, AZN 47,955 at list prices for the 2026 sets, and USD 598.79 divided by 403 conversation starts. The weighted cost rounds to USD 1.49.
