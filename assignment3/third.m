function [xa,pa,xf,pf,eps2]= third(x0a,p0a,y,A,Q,n,H,R,N)
sQ=size(Q);
sQ=sQ(1);
pa=zeros(N+1,sQ,sQ);
xa=zeros(N+1,sQ);
pa(1,:,:)=Q;
pf=zeros(n,sQ,sQ);
xf=zeros(n,sQ);
eps2=zeros(n,sQ);
temp1=p0a;
xa(1,:)=x0a;
temp4=x0a;
for i=1:N
    [temp3,temp2] =f3(A,Q,temp4,temp1);
    eps2(i,:)=mvnrnd(temp3,temp2);
    [temp4,temp1] =f4(H,R,temp3,temp2,y(i,:));
    pf(i,:,:)=temp2;
    pa(i+1,:,:)=temp1;
    xf(i,:)=temp3;
    xa(i+1,:)=temp4;
end
for i=N+1:n
    [temp3,temp2]=f3(A,Q,temp3,temp2);
    eps2(i,:)=mvnrnd(temp3,temp2);
    pf(i,:,:)=temp2;
    xf(i,:)=temp3;
end
end