clc; clear all; clf;
y0=0; yDot=0;
tBegin = 0; tEnd = 10;
nPoints = 100;
timeArray = linspace(tBegin, tEnd, nPoints);
yArrayInitial = [y0 yDot0];
[t, yArray]= ode45(@OneDofVerticalSpringGravityODE,timeArray, yArrayInitial);


figure(1)
plot(t,yArray(:,1),'-r',t,yArray(:,2),' -. b')
grid
xlabel('time (s)')
ylabel('y(m) & yDot(m/s\)')

figure(2)
l=1;
h=0.5;
[col,row] = size(t);
for i=1:col
    y=yArray(i,1);
    xx=[0.5*1 -0.5*1 -0.5*1 0.5*1 0.5*1];
    yy=[y+0.5*h y+0.5*h y-0.5*h y-0.5*h y+0.5*h];
    i=i+1;
    plot(xx,yy);
    axis([-1 1 -1 1])
    drawnow;
    pause(0.05)
end