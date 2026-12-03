function [xf,pf] = f3(A,Q,xa,pa)
xf=xa*A;
pf=A*pa*A.'+Q;
end