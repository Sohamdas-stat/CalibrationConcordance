functions {
  real integrand(real x, real xc, real[] theta, real[] x_r, int[] x_i) {
    return exp((1 - theta[1] + theta[2]*log(x))*log(x));
  }
}

data {
  int<lower=0> N;
  int<lower=0> I;
  int<lower=0> S;
  int<lower=0> P;
  int<lower=0> Tg;
  int<lower=0> IP;
  int<lower=0> SP;
  int<lower=1, upper=Tg> S2T[S];
  int<lower=1, upper=P> SP2P[SP];
  int<lower=1, upper=S> SP2S[SP];
  int<lower=1, upper=I> I_index[N];
  int<lower=1, upper=IP> IP_index[N];
  int<lower=1, upper=SP> SP_index[N];
  real N_H[Tg];
  real sigma_p[P];
  cov_matrix[IP] Sigma;
  real<lower=0> alpha;
  real<lower=0> beta[I];
  real<lower=0> u;
  real<lower=0> v;
  int<lower=0> source_vec_length[S];
  real lb[P];
  real ub[P];
  real y[N];
}

transformed data {
  matrix[IP,IP] L_Sigma;  
  L_Sigma = cholesky_decompose(Sigma);
}

parameters {
  vector[IP] B_effect;
  vector[SP] G_effect;
  real a[S];
  real<lower=1.5, upper=3> b[Tg];
  real<lower=-0.3, upper=0.5> c[Tg];
  real<lower=0> sigma2[I];
  vector<lower=0>[S] psi2;
}

transformed parameters {
  real theta[Tg,2];
  real integral[Tg,P];
  real mu_G[S,P];
  vector[N] mu;
  for(t in 1:Tg) {
    theta[t,1] = b[t];
    theta[t,2] = c[t];
    for(p in 1:P) {
      integral[t,p] = integrate_1d(integrand, lb[p], ub[p], theta[t,], rep_array(0.0, 0), rep_array(1, 0));
    }
  }
  for(s in 1:S) {
    for(p in 1:P) {
      mu_G[s,p] = a[s] - N_H[S2T[s]] * sigma_p[p] + log(integral[S2T[s],p]);
    }
  }
  for(n in 1:N) {
    mu[n] = B_effect[IP_index[n]] + G_effect[SP_index[n]] - sigma2[I_index[n]] / 2;
  }
}

model {
  a ~ normal(0, 1000);
  b ~ uniform(1.5, 3);
  c ~ uniform(-0.3, 0.5);
  B_effect ~ multi_normal_cholesky(rep_vector(0, IP), L_Sigma);
  psi2 ~ inv_gamma(u,v);
  for (sp in 1:SP) {
    G_effect[sp] ~ normal(mu_G[SP2S[sp], SP2P[sp]], sqrt(psi2[SP2S[sp]]));
  }
  sigma2 ~ inv_gamma(alpha, beta);
  y ~ normal(mu, sqrt(sigma2[I_index]));    // likelihood
}
