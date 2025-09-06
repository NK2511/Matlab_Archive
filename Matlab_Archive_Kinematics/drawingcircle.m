function drawingcircle(x, y, r)
    theta = linspace(0, 2*pi, 100); % Angle values for the circle
    x_circ = r * cos(theta) + x;    % X coordinates of the circle
    y_circ = r * sin(theta) + y;    % Y coordinates of the circle
    plot(x_circ, y_circ, 'k');      % Plot the circle in black ('k')
end