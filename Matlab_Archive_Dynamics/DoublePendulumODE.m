function dTheta = DoublePendulumODE(t, thetaArray)
    % State vector
    theta1    = thetaArray(1);   % angle 1
    theta1Dot = thetaArray(2);   % angular velocity 1
    theta2    = thetaArray(3);   % angle 2
    theta2Dot = thetaArray(4);   % angular velocity 2

    % Parameters
    g = 9.81;
    m1 = 61.6537558266997;
    m2 = 61.6537558266997;
    mp = 0;   
    l1 = 1;
    l2 = 1;
    r1 = 0.5;
    r2 = 0.5;
    Izz = 5.17634658294999;


    
    Ic1 = [0 0 0;
           0 0 0;
           0 0 Izz];
    Ic2 = [0 0 0;
           0 0 0;
           0 0 Izz];

    % Mass matrix
    m11 = (Ic1(3,3) + m1*r1^2) + (Ic2(3,3) + m2*(l1^2 + r2^2 + 2*l1*r2*cos(theta2))) ...
          + mp*(l1^2 + l2^2 + 2*l1*l2*cos(theta2));

    m12 = Ic2(3,3) + m2*(r2^2 + l1*r2*cos(theta2)) + mp*(l2^2 + l1*l2*cos(theta2));
    
    m22 = (Ic2(3,3) + m2*r2^2) + mp*l2^2;

    M = [m11 m12;
         m12 m22];

    % Coriolis
    C = -l1*(m2*r2 + mp*l2)*sin(theta2) * [theta2Dot, (theta1Dot+theta2Dot);
                                           -theta1Dot, 0];

    % Gravity 
    G = g * [(m1*r1 + (m2 + mp)*l1)*cos(theta1)+(mp*l2 + m2*r2)*cos(theta1+theta2);
             (mp*l2 + m2*r2)*cos(theta1+theta2)];

    % Accelerations
    accel = M \ (-C*[theta1Dot; theta2Dot] - G);

    
    dTheta = zeros(4,1);
    dTheta(1) = theta1Dot;
    dTheta(2) = accel(1);
    dTheta(3) = theta2Dot;
    dTheta(4) = accel(2);
end
