function p = lorenz_params()
% Shared Lorenz / filter parameters for notes demos.

p.sigma = 10;
p.rho   = 28;
p.beta  = 8/3;

p.dt        = 0.01;
p.t_end     = 40;
p.burn_in   = 10;
p.x0        = [1; 1; 1];
p.eps_ic    = 1e-8;

p.obs_every = 10;
p.obs_noise = 2.0;
p.Q_diag    = [0.01; 0.01; 0.01];
p.R         = 4.0;
p.P0_diag   = [1; 1; 1];

p.N_ens     = 20;
p.inflation = 1.05;
end
