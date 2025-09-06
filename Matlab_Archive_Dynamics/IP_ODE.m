function thetaDotArray = IP_ODE(tArray, thetaArray)
    g=9.81; m=0.06; a=0.1; r = a/2; I0_zz = 0.000051 + (m*a*a/4);
    theta = thetaArray(1); c=0.001;
    thetaDot = thetaArray(2);
    % thetaDDot = [-3*g*cos(theta)]/(2*a);
    % thetaDDot = (-g*a*cos(theta))/(2*(a*a/3 + r*r/16));
    T = a*m*g*cos(theta) - c*thetaDot;
    thetaDDot = (T - m*g*r*cos(theta))/(2*I0_zz);
    thetaDotArray = zeros(2,1);
    thetaDotArray(1) = thetaDot;
    thetaDotArray(2) = thetaDDot;
end