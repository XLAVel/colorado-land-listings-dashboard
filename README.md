# Colorado Land Listings Dashboard (Power BI)

![Overview page](screenshots/overview.jpg)

A three-page Power BI dashboard on 1,200 ranch and land listings across 30 Colorado counties: what land costs, what goes with a higher price, and how sales turn out.

> **Sample data.** Every listing is randomly generated to look like a ranch and land database. The properties, prices and dates are not real, so the findings show the method, not the Colorado market.

## Findings

- **Location sets the price.** The median is $4,548 an acre overall, but $16,904 in Pitkin County and $1,070 in Kit Carson County.
- **A residence matters most.** Land with a residence has a median of $7,556 an acre, against $2,873 without one.
- **Some feature premiums fade.** Hunting and fishing seem to add 12% to 13%, but the gap falls to 2% or less when each listing is compared with its own county.
- **Bigger properties cost less per acre.** The median falls from $8,417 under 100 acres to $2,672 at 1,000 acres or more.
- **Waiting does not change the discount.** Sold listings closed at 93.7% of list price on average, whether they took under 90 days or over a year.

## Pages

| Price drivers | Sales |
|---|---|
| ![Price drivers page](screenshots/price-drivers.jpg) | ![Sales page](screenshots/sales.jpg) |

## How it is built

- **Data model:** a listings table, a calendar with active (listed) and inactive (sold) date links, and a features table with one row per listing and feature.
- **Power Query:** typing, size and time-to-sell bands, prices per acre worked out from unrounded values, and features unpivoted for side-by-side comparison.
- **DAX:** medians for prices, so a few very expensive listings do not pull the figure up, and a price relative to the county median for like-for-like comparison.
- **Checks:** the headline and chart figures were compared with a separate calculation in Python (pandas).

## Files

| File | What it is |
|---|---|
| `colorado_land_listings.csv` | The 1,200 generated listings |
| `dax_measures.dax` | The DAX measures |
| `power_query.m` | The data preparation steps |
| `screenshots/` | The three dashboard pages |

## Author

**Xavier Veloso** · [Portfolio](https://xavierveloso.com/) · [LinkedIn](https://www.linkedin.com/in/xavierveloso/)
