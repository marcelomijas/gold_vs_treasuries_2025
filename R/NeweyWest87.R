# this function is the default Newey-West (1987) covariance matrix estimator,
# that is, prewhite = FALSE, adjust = FALSE on NeweyWest();
# with automatic lag selection as in Newey-West (1994), that is,
# kernel = "Bartlett, prewhite = 1 on bwNeweyWest();
# Newey-West (1987) uses floor, while gretl uses ceiling for the bandwidth
# selection (no lag cut off)

NeweyWest87 <- function(x, lag = NULL, order.by = NULL,
                        diagnostics = FALSE, sandwich = TRUE, ar.method = "ols",
                        data = list(), verbose = FALSE) {
  if (is.null(lag)) {
    lag <- ceiling(sandwich::bwNeweyWest(
      x,
      order.by = order.by,
      kernel = "Bartlett",
      prewhite = 1,
      data = data
    ))
  }
  if (verbose) {
    cat(paste(
      "\nLag truncation parameter chosen:", lag,
      "\n"
    ))
  }
  sandwich:::NeweyWest(
    x,
    lag = lag,
    order.by = order.by,
    prewhite = FALSE,
    adjust = FALSE,
    diagnostics = diagnostics,
    sandwich = sandwich,
    ar.method = ar.method,
    data = data
  )
}
