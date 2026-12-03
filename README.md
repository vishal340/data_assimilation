# Data Assimilation MATLAB Codes

MATLAB demos for chaotic dynamics and data assimilation (Kalman / EKF / 4D-Var).

## Layout

| Directory | Contents |
|-----------|----------|
| `lorenz/` | Lorenz-63 integration and linearized / sensitivity experiments |
| `filtering/` | Extended Kalman filter, 4D-Var, and related helper scripts |

## Requirements

MATLAB with `ode45` (and standard linear algebra). No toolboxes required beyond core MATLAB for most scripts.

## Notes

Scripts under `filtering/` call local helpers such as `f1.m`–`f4.m`; run them with that folder on the MATLAB path:

```matlab
addpath('lorenz');
addpath('filtering');
```
