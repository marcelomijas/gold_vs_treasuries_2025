### General description

* Original extracted data (`START_DATE = "2004-12-01"`, `END_DATE = "2026-01-01"`) is in the root folder (`spy_1d.csv`, `gld_1d.csv`, `ief_1d.csv`).
* Extended extracted data (`START_DATE = "2004-12-01"`, `END_DATE = "2026-11-01"`) is in the `data1` folder.
* All datasets are retrieved from Yahoo Finance (`yfinance`) at a daily (`1d`) frequency with `auto_adjust=False` and `actions=True`.

### Root data

Description of files in the root folder (`END_DATE = "2026-01-01"`):

| File | Ticker | Description |
| --- | --- | --- |
| `spy_1d.csv` | SPY | SPDR S&P 500 ETF Trust - Daily OHLCV, adjusted close, dividends, and stock splits (`2004-12-01` to `2026-01-01`) |
| `gld_1d.csv` | GLD | SPDR Gold Shares - Daily OHLCV, adjusted close, dividends, and stock splits (`2004-12-01` to `2026-01-01`) |
| `ief_1d.csv` | IEF | iShares 7-10 Year Treasury Bond ETF - Daily OHLCV, adjusted close, dividends, and stock splits (`2004-12-01` to `2026-01-01`) |

Description of series in `spy_1d.csv`, `gld_1d.csv`, and `ief_1d.csv`:

| Name | Key | Description |
| --- | --- | --- |
| `Date` | `Date` | Trading date (`YYYY-MM-DD`) |
| `Open` | `Open` | Opening price (USD), unadjusted |
| `High` | `High` | Highest intraday price (USD), unadjusted |
| `Low` | `Low` | Lowest intraday price (USD), unadjusted |
| `Close` | `Close` | Closing price (USD), unadjusted for splits and dividends |
| `Adj Close` | `Adj Close` | Closing price (USD), adjusted for both dividends and stock splits |
| `Volume` | `Volume` | Total number of shares traded during the session |
| `Dividends` | `Dividends` | Cash dividend distribution per share (USD) on ex-dividend dates (`0.0` otherwise) |
| `Stock Splits` | `Stock Splits` | Stock split ratio on split effective dates (`0.0` otherwise) |
| `Capital Gains` | `Capital Gains` | Capital gains distributions per share (USD) (`0.0` otherwise) |

### Extended data

Description of files in the `data1` folder (`END_DATE = "2026-11-01"`):

| File | Ticker | Description |
| --- | --- | --- |
| `spy_1d.csv` | SPY | Same schema as `spy_1d.csv` in root, extended sample (`2004-12-01` to `2026-11-01`) |
| `gld_1d.csv` | GLD | Same schema as `gld_1d.csv` in root, extended sample (`2004-12-01` to `2026-11-01`) |
| `ief_1d.csv` | IEF | Same schema as `ief_1d.csv` in root, extended sample (`2004-12-01` to `2026-11-01`) |

Description of series in `data1` files:

| Name | Description |
| --- | --- |
| `Date` | Same as `Date` (extended up to `2026-11-01`) |
| `Open` | Same as `Open` |
| `High` | Same as `High` |
| `Low` | Same as `Low` |
| `Close` | Same as `Close` |
| `Adj Close` | Same as `Adj Close` |
| `Volume` | Same as `Volume` |
| `Dividends` | Same as `Dividends` |
| `Stock Splits` | Same as `Stock Splits` |
| `Capital Gains` | Same as `Capital Gains` |