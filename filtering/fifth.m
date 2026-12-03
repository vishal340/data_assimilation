function [x1,x2,x3]=fifth(xf1,pf1,xa2,pa2,xf2,pf2,N)
sx1=size(xf1);
sx1=sx1(2);
x1=zeros(0,sx1);
sx2=size(xf2);
sx2=sx2(2);
x3=zeros(0,sx2);
sx3=size(xa2);
sx3=sx3(2);
x2=zeros(0,sx3);
for i=1:N
    temp1=reshape(pf1(i,:,:),[sx1,sx1]);
    temp=mvnrnd(xf1(i,:),temp1,floor(1000/N));
    x1=vertcat(x1,temp);
    temp2=reshape(pf2(i,:,:),[sx2,sx2]);
    temp=mvnrnd(xf2(i,:),temp2,floor(1000/N));
    x3=vertcat(x3,temp);
end
for i=1:N
    temp1=reshape(pa2(i,:,:),[sx3,sx3]);
    temp=mvnrnd(xa2(i,:),temp1,floor(1000/N));
    x2=vertcat(x2,temp);
end
end