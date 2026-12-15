# Gold versus U.S. Treasuries

Reproducible analysis of the ability of gold and intermediate-term U.S. Treasury bonds to act as safe-haven assets during U.S. equity market downturns.

**Associated article:** [Gold versus Intermediate-Term U.S. Treasuries as Safe-Haven Assets: Tail-Risk Evidence from the Post-2022 Inflationary and Geopolitical Regime]

Journal: International Journal of Financial Studies

## Objective

This project compares the performance of:

- **GLD**: physical gold represented by the SPDR Gold Shares ETF.
- **IEF**: 7–10 year U.S. Treasury bonds represented by the iShares 7-10 Year Treasury Bond ETF.
- **SPY**: U.S. equities represented by the SPDR S&P 500 ETF Trust.

The analyses examine whether both assets cushion SPY downturns, paying special attention to the shift observed from 2022 onward and to episodes located in the lower return percentiles.

## Repository Contents

- `Rmd/1. Main analysis.Rmd`: main analysis.
- `Rmd/2. Main analysis checks.Rmd`: robustness checks, linear hypothesis tests, and structural break tests.
- `Rmd/3. Analysis increasing sample.Rmd`: analysis with an extended sample.
- `Rmd/4. Analysis using band-specific intercepts.Rmd`: analysis using band-specific intercepts.
- `Rmd/5. Analysis excluding April 2025.Rmd`: analysis excluding April 2025.
- `Rmd/*.pdf`: rendered PDF versions of the reports.
- `R/NeweyWest8794.R`: Newey-West covariance estimator with automatic lag selection.
- `scripts/download_market_data.py`: data download script through January 1, 2026.
- `scripts/download_market_data-1.py`: data download script through November 1, 2026.
- `data/`: daily data used by the reports.
- `requirements.txt`: Python dependencies for data retrieval.
- `renv.lock`: R package versions managed with `renv`.

## Data

Daily data is sourced from Yahoo Finance via `yfinance`. The main available sample begins on December 1, 2004, and the historical data period ends on January 1, 2026.

For each asset, the following variables are retrieved:

- open, high, low, and close prices;
- trading volume;
- dividends;
- stock splits;
- capital gains distributions;
- adjusted close price.

Detailed documentation of the data files is available in [data/Readme.md](data/Readme.md).

## Methodology

The reports compute daily log returns, dummy variables for the lower percentiles of SPY, and a post-2022 indicator variable. They then estimate dynamic regression models and conduct hypothesis tests on:

- the behavior of GLD and IEF on ordinary down days;
- performance during the bottom 10%, 5%, and 1% return percentiles;
- differences between the pre-2022 and post-2022 periods;
- differences between gold and U.S. Treasury bonds;
- potential structural breaks.

Standard errors and hypothesis tests use heteroskedasticity- and autocorrelation-consistent (HAC) covariances via the Newey-West estimator defined in `R/NeweyWest8794.R`.

## Requirements

### Python

The included environment uses Python and `yfinance`. You can install the dependencies with:

```powershell
python -m pip install -r requirements.txt
```

The project includes a local virtual environment in `.venv/`, although it does not need to be distributed or reused across machines.

### R

The project is configured for RStudio and uses `renv`. To restore the declared dependencies, run:

```r
renv::restore()
```

Main packages used:

- `readr`
- `zoo`
- `sandwich`
- `dynlm`
- `lmtest`
- `car`
- `modelsummary`
- `strucchange`
- `foreach`
- `doParallel`

## Reproducing the Data

From the project root directory, run:

```powershell
python scripts/download_market_data.py
```

This downloads the primary dataset and saves it to `data/spy_1d.csv`, `data/gld_1d.csv`, and `data/ief_1d.csv`.

To download the extended sample through November 1, 2026:

```powershell
python scripts/download_market_data-1.py
```

The extended download generates files in `data/data1/`, which is not currently used by the main reports.

## Running the Analyses

Open `gold_vs_treasuries_2025.Rproj` in RStudio and click the **Knit** button on each `.Rmd` file inside `Rmd/`, or run from R:

```r
rmarkdown::render("Rmd/1. Main analysis.Rmd")
rmarkdown::render("Rmd/2. Main analysis checks.Rmd")
```

The reports expect to find the main data files inside `data/`.

## Notes

- The results describe historical relationships and do not constitute investment advice.
- Yahoo Finance may modify data availability, metadata, or retroactively adjust historical figures.
- The GLD and IEF ETFs should not be interpreted as exact equivalents to direct holdings of physical gold or underlying Treasury bonds.