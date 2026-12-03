
delta=0.1;
sigma=0.5;
dim=100; %input for dimension goes here. pls give dim divisible by 4 only
B=zeros(dim,dim);
x0=zeros(1,dim);
for i=1:dim
    for j=1:dim
        if j==i+2
            B(i,j)=delta;
        end
    end
    if(mod(i,4)==0)
        x0(i)=1;
    end
end
A=eye(dim)+B;
Q=zeros(dim,dim);
tempQ=[delta^3/3,0,delta^2/2,0;0,delta^3/3,0,delta^2/2;delta^2/2,0,delta,0;0,delta^2/2,0,delta];
for i=1:dim/4
    for j=1:dim/4
        Q(4*i-3:4*i,4*j-3:4*j)=tempQ;
    end
end
H=eye(dim,2);
R=[sigma^2,0;0,sigma^2];
x0a=zeros(1,dim);
for i=1:dim/4
    x0a(4*i-3:4*i)=[0,0,1,1];
end
sxa=size(x0a);
sxa=sxa(2);
p0a=eye(sxa);
n=20;
N=15;

s=rng(1);

A=A.';
tic;
[x,y]=first(x0,A,Q,n,H,R,N);
[xf1,pf1,eps1]=second(x0a,p0a,A,Q,n);
[xa2,pa2,xf2,pf2,eps2]= third(x0a,p0a,y,A,Q,n,H,R,N);

%plot(vecnorm(eps1-eps2,2,2));

%[x1,x2,x3]=fifth(xf1,pf1,xa2,pa2,xf2,pf2,N);
time=toc
%plot(vecnorm(x1-x3,2,2));
%plot(vecnorm(x2,2,2));