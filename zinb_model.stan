data {
    int<lower=0> N;                      // Number of observations
    int<lower=0> K;                      // Number of predictors
    matrix[N, K] X;                      // Design matrix for mean
    matrix[N, K] Z;                      // Design matrix for inflation
    int<lower=0> y[N];                   // Response variable
    real<lower=0> phi;                   // Dispersion parameter
    int<lower=1> num_neighbors;          // Number of neighbors for spatial correlation
    matrix[N, N] W;                      // Spatial weight matrix
}

parameters {
    vector[K] beta;                      // Coefficients for mean
    vector[K] gamma;                     // Coefficients for inflation
    real<lower=0> theta;                 // Shape parameter for negative binomial
    real<lower=0> sigma;                 // Standard deviation for random effects
    vector[N] u;                         // Random effects for spatial correlation
}

model {
    // Priors
    beta ~ normal(0, 5);
    gamma ~ normal(0, 5);
    theta ~ gamma(0.01, 0.01);
    sigma ~ cauchy(0, 5);
    u ~ normal(0, sigma);

    for (n in 1:N) {
        // Zero-Inflated component
        target += log_mix(0.5,
            bernoulli_lpmf(0 | dot_product(Z[n], gamma)),
            neg_binomial_2_log(y[n] | exp(dot_product(X[n], beta) + u[n]), theta));
    }
}
