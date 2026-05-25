clc;
clear;
close all;
z = linspace(0,10,100);
alpha = 0.5;
E = exp(-alpha*z);
disp('Attenuated Wave');
disp(E)
plot(z,E,'LineWidth',2)
xlabel('Distance (m)')
ylabel('Electric Field Amplitude')
title('Wave Attenuation in Lossy Dielectric')
grid on

clc;
clear;
close all;
z = linspace(0,0.32,100);
E = exp(-10*z);
plot(z,E,'LineWidth',2)
xlabel('Distance (m)')
ylabel('Electric Field Amplitude')
title('Wave Attenuation in Lossy Dielectric')
grid on

