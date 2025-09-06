a1 = 50;
a2 = 50;
g = max(a1, a2);

obstacles(1).x = 50;
obstacles(1).y = 50;
obstacles(1).r = 10;

obstacles(2).x = 70;
obstacles(2).y = 30;
obstacles(2).r = 8;

startPoint = [10, 10];
goalPoint = [90, 90];
[path, obstacles] = obstacle_avoidance_path(startPoint, goalPoint, obstacles);


if path
    pXArray = path(:, 1)';
    pYArray = path(:, 2)';
    n = length(pXArray);

    traceXArray = zeros(1, n);
    traceYArray = zeros(1, n);
    theta = [0, 0];

    for i = 1:n
        px = pXArray(i);
        py = pYArray(i);
        required_point = [px, py];
        for k = 1:100
            x = a1 * cos(theta(1)) + a2 * cos(theta(1) + theta(2));
            y = a1 * sin(theta(1)) + a2 * sin(theta(1) + theta(2));
            current_point = [x, y];
            error = required_point - current_point;
            if norm(error) < 0.01
                break;
            end
            J = [ -a1*sin(theta(1)) - a2*sin(theta(1)+theta(2)), -a2*sin(theta(1)+theta(2));
                   a1*cos(theta(1)) + a2*cos(theta(1)+theta(2)),  a2*cos(theta(1)+theta(2)) ];
            if abs(det(J)) < 1e-2
                disp(['Singularity detected at step ' num2str(i)]);
            end
            delta_theta = pinv(J) * error';
            theta = theta + 0.2 * delta_theta';
        end



        theta1 = theta(1);
        theta2 = theta(2);
        ax = a1 * cos(theta1);
        ay = a1 * sin(theta1);
        bx = px;
        by = py;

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

