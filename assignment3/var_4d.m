
x0=[0.3,-0.3,1.2,0.8];
sx0=size(x0);
sx0=sx0(2);
dim_in=sx0;
A=[1.1,0,delta,0;0,0.9,0,delta;0,0,0.9,0;0,0,0,0.9];

Q=[delta^3/3,0,delta^2/2,0;0,delta^3/3,0,delta^2/2;delta^2/2,0,delta,0;0,delta^2/2,0,delta];
R=[sigma^2,0;0,sigma^2];
sR=size(R);
sR=sR(2);
dim_out=sR;
H=eye(dim_out,dim_in);
x0a=[0,0,1,1];
p0a=eye(dim_in);

n=20;

s=rng(1);
A=A.';
j0=zeros(1,dim_out);
mu1=zeros(1,dim_in);
mu2=zeros(1,dim_out);
[x,y]=first(x0,A,Q,n,H.',R,n);
x1=zeros(size(x));
for i=1:n
    temp=linsolve(H,R\(y(i,:).'));
    x1(i,:)=temp.';
end
z=zeros(1,n);
plot(vecnorm(x-x1,2,2))
legend('4d var-state trajectory x');
