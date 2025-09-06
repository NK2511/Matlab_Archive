function inside = isInObstacle(point, obstacles)
    inside = false;
    for i = 1:length(obstacles)
        dist = norm([obstacles(i).x, obstacles(i).y] - point);
        if dist < obstacles(i).r + 1
            inside = true;
            return;
        end
    end
end

