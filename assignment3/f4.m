function [xa,pa] = f4(H,R,xf,pf,y)
temp3=y - xf*H;
temp1 = H.'*pf*H+R;
temp2 = H.'*pf;
xa = xf + temp3*(temp1\temp2);
pa = pf - temp2.'*(temp1\temp2);
end
