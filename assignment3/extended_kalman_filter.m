omega=1/2;
qc=0.01;
A=[cos(omega),sin(omega)/omega;-omega*sin(omega),cos(omega)];
Q=[(qc*omega-qc*cos(omega)*sin(omega))/(2*omega^3),(qc*sin(omega)^2)/(2*omega^2);(qc*sin(omega)^2)/(2*omega^2),(qc*omega+qc*cos(omega)*sin(omega))/(2*omega)];
H=[1,0];
R=0.1;
x0=[0,0];  %Starting position
x0a=[0,1];
sxa=size(x0a);
sxa=sxa(2);
p0a=eye(sxa);
n=20;
N=20;
s=rng(1);

A=A.';
H=H.';
tic;
[x,y]=first(x0,A,Q,n,H,R,N);
[xf1,pf1,eps1]=second(x0a,p0a,A,Q,n);
[xa2,pa2,xf2,pf2,eps2]= third(x0a,p0a,y,A,Q,n,H,R,N);

%plot(vecnorm(eps1-eps2,2,2));

[x1,x2,x3]=fifth(xf1,pf1,xa2,pa2,xf2,pf2,N);
time=toc
%plot(vecnorm(x1-x3,2,2));
%plot(vecnorm(x2,2,2));