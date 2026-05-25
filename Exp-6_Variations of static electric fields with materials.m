clc;
clear;
close all;
% Grid
[x,y] = meshgrid(-2:0.2:4,-2:0.2:7);
% Electric field
Ex = zeros(size(x));
Ey = ones(size(y));
% Material regions
Ey(y<0) = 0.3;
% Plot
quiver(x,y,Ex,Ey,'r')
hold on
plot([-2 4],[0 0],'k--','LineWidth',2)
text(-1,2,'Material 1')
text(-1,-1,'Material 2')
xlabel('X-axis')
ylabel('Y-axis')
title('Variation of Static Electric Fields Across Materials')
legend('Electric Field','Boundary')
grid on
axis equal
