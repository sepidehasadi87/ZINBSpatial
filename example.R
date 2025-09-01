# Example usage of ZINBSpatial

library(ZINBSpatial)

set.seed(123)

# Number of observations and covariates
N <- 100
K <- 2

# Covariates for count model
X <- matrix(rnorm(N * K), nrow = N, ncol = K)

# Covariates for zero-inflation model
Z <- matrix(rnorm(N * K), nrow = N, ncol = K)

# Simulated count data
y <- rnbinom(N, size = 1, mu = exp(X %*% rnorm(K)))

# Random spatial coordinates
coords <- cbind(runif(N), runif(N))

# Spatial weight matrix
dists <- as.matrix(dist(coords))
W <- exp(-dists)

# Fit the ZINB model
fit <- fit_zinb(y, X, Z, W)

# Print summary of the fit
print(fit)
