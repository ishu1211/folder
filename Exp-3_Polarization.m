%Linear Polarization
clc;
clear;
close all;
t = linspace(0,2*pi,1000);
Ex = cos(t);
Ey = cos(t);
disp('Linear Polarization')
plot(Ex,Ey,'r','LineWidth',2);
grid on;
axis equal;
xlabel('E_x');
ylabel('E_y');
title('Polarization of Wave');
text(0,0.5,'Linear Polarization');

%Circular Polarization
clc;
clear;
close all;
t = linspace(0,2*pi,1000);
Ex = cos(t);
Ey = sin(t)
plot(Ex,Ey,'r','LineWidth',2);

xlabel('E_x');
ylabel('E_y');
title('Polarization of Wave');
text(0,0.8,'Circular Polarization');
grid on;
axis equal;

clc;
clear;
close all;
t = linspace(0,2*pi,1000);
Ex = cos(t);
Ey = cos(t + pi/2);
plot(Ex,Ey,'r','LineWidth',2);
grid on;
axis equal;
xlabel('E_x');
ylabel('E_y');
title('Polarization of Wave');
text(0,0.8,'Circular Polarization');

%Elliptical Polarization

clc;
clear;
close all;
t = linspace(0,2*pi,1000);
Ex = 4*cos(t);
Ey = 2*cos(t + pi/4);
plot(Ex,Ey,'r','LineWidth',2);
grid on;
axis equal;

xlabel('E_x');
ylabel('E_y');
title('Polarization of Wave');
text(0,1,'Elliptical Polarization');

clc;
clear;
close all;
t = linspace(0,2*pi,1000);
Ex = 2*cos(t);
Ey = sin(t)
plot(Ex,Ey,'r','LineWidth',2);
grid on;
axis equal;

xlabel('E_x');
ylabel('E_y');
title('Polarization of Wave');
text(0,1,'Elliptical Polarization');
