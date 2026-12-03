dataset=xlsread('Book1.xlsx','Sheet1','A2:B16');
x=dataset(:,1);
y=dataset(:,2);
plot(x,y)