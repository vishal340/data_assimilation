function J = lorenz_jacobian(x, p)
J = [
    -p.sigma,  p.sigma,  0;
    p.rho - x(3), -1,   -x(1);
    x(2),      x(1),   -p.beta
];
end
