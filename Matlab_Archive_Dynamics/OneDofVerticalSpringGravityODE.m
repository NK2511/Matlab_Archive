function yDotArray = OneDofVerticalSpringGravityODE(tArray,yArray)
g = 9.81; m=1; k=20; b =-1;
y = yArray(1);
yDot = yArray(2);
yDDot = (-m*g-(k*y)-(b*yDot))/m;%EOM
%for next iteration
yDotArray = zeros(2,1);
yDotArray(1) = yDot;
yDotArray(2)= yDDot;