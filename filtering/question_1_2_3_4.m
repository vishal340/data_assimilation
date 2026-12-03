delta=0.1;
sigma=0.5;
x0=[0.3,-0.3,1.2,0.8];

A=[1.1,0,delta,0;0,0.9,0,delta;0,0,1.1,0;0,0,0,0.9];
Q=[delta^3/3,0,delta^2/2,0;0,delta^3/3,0,delta^2/2;delta^2/2,0,delta,0;0,delta^2/2,0,delta];
H=eye(2,4);
R=[sigma^2,0;0,sigma^2];
x0a=[0,0,1,1];
sxa=size(x0a);
sxa=sxa(2);
p0a=eye(sxa);
n=20;
N=15;

s=rng(1);

A=A.';
H=H.';
tic;
[x,y]=first(x0,A,Q,n,H,R,N);
[xf1,pf1,eps1]=second(x0a,p0a,A,Q,n);
[xa2,pa2,xf2,pf2,eps2]= third(x0a,p0a,y,A,Q,n,H,R,N);

%plot(vecnorm(eps1-eps2,2,2));

%[x1,x2,x3]=fifth(xf1,pf1,xa2,pa2,xf2,pf2,N);
time=toc
%plot(vecnorm(x1-x3,2,2));
%plot(vecnorm(x2,2,2));