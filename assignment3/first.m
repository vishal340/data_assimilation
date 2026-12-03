function [x,y]=first(x0,A,Q,n,H,R,N)
sx=size(x0);
sx=sx(2);
sQ=size(Q);
sQ=sQ(1);
mu1=zeros(1,sQ);
x=zeros(n,sx);
sR=size(R);
sR=sR(1);
mu2=zeros(1,sR);
y=zeros(N,sR);
x(1,:)=x0;
y(1,:)=f2(H,x(1,:),mvnrnd(mu2,R));
for i=2:n
    x(i,:)=f1(A,x(i-1,:),mvnrnd(mu1,Q));
    if i<=N
        y(i,:)=f2(H,x(i,:),mvnrnd(mu2,R));
    end
end
end
