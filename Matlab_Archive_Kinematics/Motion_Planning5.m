clc; clear all; clf;
a1 = 2; a2 = 2;
p1 = [1.5;0.5]; p2 = [1.5;0.5];
deltaP = p2 - p1;
n = 50;
pXArray = zeros(n,1); pYArray = zeros(n,1); 
aXArray = zeros(n,1); aYArray = zeros(n,1); 
theta1Array = zeros(n,1); theta2Array = zeros(n,1); 
timeStart = 0; timeEnd = 1; timeArray = linspace(timeStart,timeEnd,n);

%Parametric Equation trajectory

c=[1,1]
tArray=linspace(0,2*pi,n);
for i = 1:n
    theta = tArray(i);
    p = [p1(1) + c(1)*cos(theta) , p1(2)+ c(2) *sin(theta) ];
    pXArray(i) = p(1);
    pYArray(i) = p(2);
end


%[theta1_1,theta2_1,theta1_2,theta2_2] = IKin2Rajeevfunction(a1, a2, pXArray(1), pYArray(1))
[theta1_1, theta1_2, theta2_1, theta2_2]=IKin2Rfunction(a1, a2, pXArray(1), pYArray(1));
theta1Prev=theta1_2; theta2Prev=theta2_2;% Initiallizing theta previous as the original value
disp(theta1Prev)
disp(theta2Prev)
for i = 1:n
    px = pXArray(i); py = pYArray(i);
    [theta1_1,theta2_1,theta1_2,theta2_2] = IKin2Rajeevfunction(a1, a2, px, py)
    [theta1_1, theta1_2, theta2_1, theta2_2]=IKin2Rfunction(a1, a2, px, py);
    if (((theta1_1-theta1Prev)^2) + ((theta2_1 - theta2Prev)^2)) < (((theta1_2-theta1Prev)^2) + ((theta2_2-theta2Prev)^2))
    theta1 = theta1_1;theta2 = theta2_1;
    else
        theta1 = theta1_2; theta2 = theta2_2;
    end
    aXArray(i) = a1*cos(theta1); aYArray(i) = a1*sin(theta1);
    theta1Array(i) = theta1; theta2Array(i) = theta2;
    theta1Prev = theta1; theta2Prev = theta2;
end

%Plotting

xAxisArrayXCoords = [-4, 4]; xAxisArrayYCoords = [0,0];
yAxisArrayXCoords = [0,0]; yAxisArrayYCoords = [-4,4];

for i = 1:n
    ax = aXArray(i); ay = aYArray(i); bx = pXArray(i); by = pYArray(i);
    traceXArray(i) = bx; traceYArray(i) = by;
    link1XCoords = [0,ax]; link1YCoords=[0,ay];
    link2XCoords = [ax,bx]; link2YCoords=[ay,by];

    plot(xAxisArrayXCoords, xAxisArrayYCoords, 'r', yAxisArrayXCoords, yAxisArrayYCoords, 'g')
    axis equal
    hold on
    plot(link1XCoords,link1YCoords,'b',link2XCoords,link2YCoords,'c');
    hold on;
    plot(traceXArray,traceYArray, 'k');
    hold off;
    pause(0.01);
end
