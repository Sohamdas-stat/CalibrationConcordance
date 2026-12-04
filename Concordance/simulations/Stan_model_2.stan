data {
  int<lower=0> N;
  int<lower=0> I;
  int<lower=0> S;
  int<lower=0> P;
  int<lower=0> IP;
  int<lower=0> SP;
  int<lower=1, upper=I> I_index[N];
  int<lower=1, upper=S> S_index[N];
  int<lower=1, upper=P> P_index[N];
  int<lower=1, upper=IP> IP_index[N];
  int<lower=1, upper=SP> SP_index[N];
  cov_matrix[IP] Sigma;
  real<lower=0> alpha;
  real<lower=0> beta[I];
  real y[N];
}

transformed data {
  matrix[IP,IP] L_Sigma;  
  L_Sigma = cholesky_decompose(Sigma);
}

parameters {
  vector[IP] B_effect;
  vector[SP] G_effect;
  vector<lower=0>[I] sigma2;
}

transformed parameters {
  vector[N] mu;
  mu = - 0.5 * sigma2[I_index] + B_effect[IP_index] 
                               + G_effect[SP_index];
}

model {
  B_effect ~ multi_normal_cholesky(rep_vector(0, IP), L_Sigma);
  G_effect ~ normal(0, 1000);
  sigma2   ~ inv_gamma(alpha, beta);
  y ~ normal(mu, sqrt(sigma2[I_index]));
}
