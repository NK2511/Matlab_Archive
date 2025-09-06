function five_bar_plotter_trace(coords)
    % Link lengths
    L1 = 200; L2 = 200;  % Left links
    L3 = 200; L4 = 200;  % Right links
    D = 350;             % Distance between base points

    % Base points
    O1 = [0, 0];         % Left base
    O2 = [D, 0];         % Right base

    % Plot setup
    figure;
    axis equal;
    axis([-100, D+100, -100, 400]);
    hold on;
    grid on;

    % Store traced path
    traced_path = [];

    for i = 1:size(coords,1)
        P = coords(i, :); % Desired pen point

        % Inverse kinematics for left and right arms
        [theta1, theta2, A] = inverse_2r(O1, P, L1, L2);
        [theta3, theta4, B] = inverse_2r(O2, P, L3, L4);

        if isnan(theta1) || isnan(theta3)
            warning("Point (%.2f, %.2f) is unreachable", P(1), P(2));
            continue;
        end

        % Clear previous frame
        cla;

        % Plot base points
        plot(O1(1), O1(2), 'ko', 'MarkerFaceColor', 'k');
        plot(O2(1), O2(2), 'ko', 'MarkerFaceColor', 'k');

        % Plot links
        plot([O1(1), A(1)], [O1(2), A(2)], 'r', 'LineWidth', 2); % L1
        plot([A(1), P(1)], [A(2), P(2)], 'b', 'LineWidth', 2);   % L2
        plot([O2(1), B(1)], [O2(2), B(2)], 'r', 'LineWidth', 2); % L3
        plot([B(1), P(1)], [B(2), P(2)], 'b', 'LineWidth', 2);   % L4

        % Plot end-effector (pen)
        plot(P(1), P(2), 'ko', 'MarkerSize', 6, 'MarkerFaceColor', 'k');

        % Add point to traced path and plot it
        traced_path(end+1, :) = P;
        plot(traced_path(:,1), traced_path(:,2), 'g--', 'LineWidth', 1.5); % Path

        title(sprintf('Tracing point %d of %d', i, size(coords,1)));
        pause(0.05); % delay for animation
    end

    hold off;
end

function [theta1, theta2, joint] = inverse_2r(base, target, L1, L2)
    dx = target(1) - base(1);
    dy = target(2) - base(2);
    D = sqrt(dx^2 + dy^2);

    % Check reachability
    if D > (L1 + L2) || D < abs(L1 - L2)
        theta1 = NaN; theta2 = NaN; joint = [NaN, NaN];
        return;
    end

    % Law of cosines
    cos_theta2 = (dx^2 + dy^2 - L1^2 - L2^2) / (2 * L1 * L2);
    theta2 = acos(cos_theta2); % Elbow-down

    k1 = L1 + L2 * cos(theta2);
    k2 = L2 * sin(theta2);
    theta1 = atan2(dy, dx) - atan2(k2, k1);

    joint = base + [L1 * cos(theta1), L1 * sin(theta1)];
end
