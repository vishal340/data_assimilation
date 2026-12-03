f= @(t,x) [10*(x(1)-x(2));x(1)*(350- x(3))-x(2);x(1)*sign(x(2))- 8/3 * x(3)];
[t,X]= ode45(f,[0 1.5],[0 1 0]);
[t,X1]=ode45(f,[0 1.5],[1e-10 1 0]);
C=minus(X1,X);
clear X X1
C=vecnorm(C,2,2)
semilogy(C)
legend('periodic linearized lorenz equations')
