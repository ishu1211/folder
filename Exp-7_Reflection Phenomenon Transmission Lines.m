clc;
clear;
close all;
x = linspace(0,10,1000);

vi = sin(x);
vr = 0.5 * sin(x);
vt = vi + vr;

disp('Incident Wave')
disp(vi)
disp('Reflected Wave')
disp(vr)

plot(x,vi,'b',x,vr,'r',x,vt,'g',LineWidth=2)

title('Transmission Waves')
xlabel('Distance')
ylabel('voltage')
grid on
axis equal

clc;
clear;
close all;
x = linspace(0,2,500);
% Waves
Vi = 2*cos(6*pi*x); % Incident wave
Vr = 0.7*cos(6*pi*x+pi); % Reflected wave
Vt = Vi + Vr; % Total wave
% Plot
plot(x,Vi,'b',x,Vr,'r',x,Vt,'k','LineWidth',1.5)
xlabel('Position along the line (m)')
ylabel('Voltage (V)')
title('Reflection Phenomenon in Transmission Lines')
legend('Incident Wave','Reflected Wave','Total Wave')
grid on
