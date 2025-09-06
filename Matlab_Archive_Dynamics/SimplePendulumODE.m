function thetaDotArray = SimplePendulumODE(tArray, thetaArray)
g=9.806;m=493.230046613598;a=2; d=0.2;Izz = 165.6430906544;% Initializations
theta = thetaArray(1);                  %Variable (order 1)
thetaDot = thetaArray(2);               %Variable (order 2)
%thetaDDot = [-3*g*cos(theta)]/(2*a);                            %option 1   
%thetaDDot = (-g*a*cos(theta))/(2*(a*a/3+d*d/16));               %option 2 
thetaDDot = m*g*a*cos(theta)/(2 * (165.6430906544 + m*a*a/4));   %option 3
thetaDotArray = zeros(2,1);
thetaDotArray(1) = thetaDot;
thetaDotArray(2) = thetaDDot;
retu




