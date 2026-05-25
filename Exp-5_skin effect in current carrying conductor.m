clc;
clear;
close all;

r = linspace(0,1,100);
J = exp(-r);
disp('Current Density:')
disp(J(1:10))

plot(r,J,'LineWidth',2)
title('Skin Effect')
xlabel('Distanc');
ylabel('Current Density');
grid on;

clc;
clear;
close all;
r = linspace(0,1,100);
J = exp(-3*r);
plot(r,J,'b','LineWidth',2)
xlabel('Radial Distance from Center (mm)')
ylabel('Normalized Current Density')
title('Skin Effect: Current Density Distribution')
legend('Current Density')
grid on
