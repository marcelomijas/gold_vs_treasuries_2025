# this function is the default Newey & West (1987) covariance matrix estimator, that is
# with suppression of pre-whitening

NeweyWest87 <- function(x, lag = NULL, order.by = NULL, adjust = FALSE,
                        diagnostics = FALSE, sandwich = TRUE, ar.method = "ols",
                        data = list(), verbose = FALSE) {
  if (is.null(lag)) {
    lag <- ceiling(sandwich::bwNeweyWest(x, kernel = "Bartlett"))
  }
  if (verbose) {
    cat(paste(
      "\nLag truncation parameter chosen:", lag,
      "\n"
    ))
  }
  sandwich:::NeweyWest(x,
    lag = lag, order.by = order.by,
    prewhite = FALSE, adjust = adjust,
    diagnostics = diagnostics, sandwich = sandwich,
    ar.method = ar.method, data = data
  )
}
