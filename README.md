# Data Assimilation MATLAB Codes

MATLAB demos for chaotic dynamics and data assimilation: Lorenz-63, Kalman filtering, RTS smoothing, EKF/EnKF, and multi-step prediction.

## Layout

| Directory | Contents |
|-----------|----------|
| `config/` | Shared Lorenz / filter parameters (`lorenz_params.m`) |
| `lorenz/` | Lorenz-63 dynamics, attractor, IC sensitivity |
| `filtering/` | 1-D KF / RTS / prediction; EKF & EnKF on Lorenz; linear KF helpers |
| `docs/` | Problem sets and written reports |

## Quick start

From the repository root in MATLAB:

```matlab
addpath('config');
addpath('lorenz');
addpath('filtering');

% Dynamics
lorenz_attractor;
sensitivity_ic;

% Linear-Gaussian filter / smoother / forecast
kalman_filter_1d;
rts_smoother_1d;
predict_compare_1d;

% Lorenz data assimilation
ekf_lorenz;
enkf_lorenz;
predict_lorenz_ensemble;
```

Tune defaults in `config/lorenz_params.m` (time step, observation noise, ensemble size, inflation, …).

## Main examples

| Script | Description |
|--------|-------------|
| `lorenz/lorenz_attractor.m` | Integrate and plot the Lorenz butterfly |
| `lorenz/sensitivity_ic.m` | Exponential separation of nearby ICs |
| `filtering/kalman_filter_1d.m` | Scalar linear Kalman filter |
| `filtering/rts_smoother_1d.m` | Rauch–Tung–Striebel smoother vs filter |
| `filtering/predict_compare_1d.m` | Open-loop forecast RMSE vs lead time |
| `filtering/ekf_lorenz.m` | Extended KF on Lorenz (observe \(x\)) |
| `filtering/enkf_lorenz.m` | Ensemble KF + inflation |
| `filtering/predict_lorenz_ensemble.m` | Ensemble forecast after EnKF spin-up |



## Problem sets and reports

| Path | Description |
|------|-------------|
| `docs/lorenz/problem_set.pdf` | Lorenz / chaotic dynamics problem set |
| `docs/lorenz/report.docx` | Written report for the Lorenz exercises |
| `docs/filtering/problem_set.pdf` | Kalman / EKF / 4D-Var problem set |
| `docs/filtering/report.pdf` | Written report for the filtering exercises |

## Requirements

MATLAB with core ODE / linear algebra support (`ode45` optional for older scripts; RK4 helpers are included).
