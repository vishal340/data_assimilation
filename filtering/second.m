function [xf,pf,eps1]=second(x0a,p0a,A,Q,n)
sQ=size(Q);
sQ=sQ(1);
xf=zeros(n,sQ);
pf=zeros(n,sQ,sQ);
eps1=zeros(n,sQ);
temp1=x0a;
temp=p0a;
for i=1:n
   [temp1,temp] =f3(A,Q,temp1,temp);
   eps1(i,:)=mvnrnd(temp1,temp);
   pf(i,:,:)=temp;
   xf(i,:)=temp1;
end
end