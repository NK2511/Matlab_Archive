% Inverse Kinematics function
function [theta1_out1, theta1_out2, theta2_out1, theta2_out2] = IKin2Rfunction(a1, a2, px, py)
    r_sq = px^2 + py^2;
    r = sqrt(r_sq);

    if r > a1 + a2
        warning('Target position out of reach!');
        theta2_out1 = NaN;
        theta2_out2 = NaN;
        theta1_out1 = NaN;
        theta1_out2 = NaN;
        return;
    end

    D = (r_sq - a1^2 - a2^2) / (2 * a1 * a2);

    theta2_1 = atan2(sqrt(1 - D^2), D);
    theta2_2 = atan2(-sqrt(1 - D^2), D);

    theta1_1 = atan2(py, px) - atan2(a2 * sin(theta2_1), a1 + a2 * cos(theta2_1));
    theta1_2 = atan2(py, px) - atan2(a2 * sin(theta2_2), a1 + a2 * cos(theta2_2));

    theta1_out1 = theta1_1;
    theta1_out2 = theta1_2;
    theta2_out1 = theta2_1;
    theta2_out2 = theta2_2;
end