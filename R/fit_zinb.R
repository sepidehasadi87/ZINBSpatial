#' @title ZINB Spatial Regression
#' @description A package for fitting Zero-Inflated Negative Binomial regression models with spatial correlation.
#' @name ZINBSpatial-package
#' @importFrom rstan stan
#' @importFrom spdep nb2listw

NULL
#' Fit a Zero-Inflated Negative Binomial Regression Model with Spatial Correlation
#'
#' @param y A numeric vector of response variable.
#' @param X A matrix of predictors for the mean.
#' @param Z A matrix of predictors for the inflation.
#' @param W A spatial weight matrix.
#' @return A StanFit object containing the results of the model fitting.
#' @import rstan
#' @import spdep
#' @export
fit_zinb <- function(y, X, Z, W) {
  N <- length(y)
  K <- ncol(X)

  # Prepare data for Stan
  stan_data <- list(
    N = N,
    K = K,
    X = X,
    Z = Z,
    y = y,
    phi = 1,  # Set a prior for dispersion
    num_neighbors = nrow(W),
    W = W
  )

  # Fit the model
  fit <- rstan::stan(
    file = "zinb_model.stan",
    data = stan_data,
    iter = 2000,
    chains = 4
  )

  return(fit)
}




