from pathlib import Path

import yfinance as yf

TICKERS = ["SPY", "GLD", "IEF"]
START_DATE = "2004-12-01"
END_DATE = "2026-11-01"
INTERVAL = "1d"
OUTPUT_DIR = ".\\data\\data1\\"

for ticker in TICKERS:
    data = yf.download(
        ticker,
        start=START_DATE,
        end=END_DATE,
        interval=INTERVAL,
        auto_adjust=False,
        actions=True,
        progress=False,
    )

    if data is None or data.empty:
        raise RuntimeError(f"No data returned for {ticker}")

    # yfinance may return MultiIndex columns (e.g., Price/Ticker); flatten to one header row.
    if getattr(data.columns, "nlevels", 1) > 1:
        data.columns = data.columns.get_level_values(0)

    output_path = OUTPUT_DIR + f"{ticker.lower()}_{INTERVAL}.csv"
    data.reset_index().to_csv(output_path, index=False)

print(f"Saved individual files to {OUTPUT_DIR}")
