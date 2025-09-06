a1 = 90;
a2 = 90;

obstacles(1).x = 50;
obstacles(1).y = 50;
obstacles(1).r = 10;

obstacles(2).x = 70;
obstacles(2).y = 30;
obstacles(2).r = 8;

obstacles(3).x = 10;
obstacles(3).y = 40;
obstacles(3).r = 10;

startPoint = [10, 10];
goalPoint = [90, 90];
[path, obstacles] = obstacle_avoidance_path(startPoint, goalPoint, obstacles);

if path
    pXArray = path(:,1)';
    pYArray = path(:,2)';
    n = length(pXArray);

    aXArray = zeros(1, n);
    aYArray = zeros(1, n);
    theta1Array = zeros(1, n);
    theta2Array = zeros(1, n);

    theta1Prev = 0;
    theta2Prev = 0;
    for i = 1:n
        px = pXArray(i);
        py = pYArray(i);
        r_sq = px^2 + py^2;
        D = (r_sq - a1^2 - a2^2) / (2 * a1 * a2);
        if abs(D) <= 1
            [~, ~, theta1_2, theta2_2] = IKin2R(a1, a2, px, py);
            theta1Prev = theta1_2;
            theta2Prev = theta2_2;
            break;
        end
    end

    figure;
    g = max(a1, a2);
    traceXArray = zeros(1, n);
    traceYArray = zeros(1, n);

    for i = 1:n
        px = pXArray(i);
        py = pYArray(i);
        r_sq = px^2 + py^2;
        D = (r_sq - a1^2 - a2^2) / (2 * a1 * a2);
        if abs(D) > 1
            warning(['Point ', num2str(i), ' on path is out of reach!']);
            continue;
        end

        [theta1_1, theta2_1, theta1_2, theta2_2] = IKin2R(a1, a2, px, py);
        if ((theta1_1 - theta1Prev)^2 + (theta2_1 - theta2Prev)^2) < ((theta1_2 - theta1Prev)^2 + (theta2_2 - theta2Prev)^2)
            theta1 = theta1_1;
            theta2 = theta2_1;
        else
            theta1 = theta1_2;
            theta2 = theta2_2;
        end

        theta1Prev = theta1;
        theta2Prev = theta2;

        ax = a1 * cos(theta1);
        ay = a1 * sin(theta1);
        bx = px;
        by = py;

        aXArray(i) = ax;
        aYArray(i) = ay;
        theta1Array(i) = theta1;
        theta2Array(i) = theta2;

        traceXArray(i) = bx;
        traceYArray(i) = by;

        clf;
        hold on;
        axis equal;
        xlim([-2*g, 2*g]);
        ylim([-2*g, 2*g]);

        for j = 1:length(obstacles)
            drawingcircle(obstacles(j).x, obstacles(j).y, obstacles(j).r);
        end

        plot([-2*g, 2*g], [0, 0], 'r');
        plot([0, 0], [-2*g, 2*g], 'g');
        plot([0, ax], [0, ay], 'b', 'LineWidth', 2);
        plot([ax, bx], [ay, by], 'c', 'LineWidth', 2);
        plot(traceXArray(1:i), traceYArray(1:i), 'k--');
        pause(0.05);
    end
end
