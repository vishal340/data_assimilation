function dx = lorenz_f(~, x, p)
dx = [
    p.sigma * (x(2) - x(1));
    x(1) * (p.rho - x(3)) - x(2);
    x(1) * x(2) - p.beta * x(3)
];
end
