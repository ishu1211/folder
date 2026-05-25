%Point charge
clc;
clear;
close all;

[x,y]=meshgrid(-5:1:5);
Ex1 = x./(x.^2+y.^2+1);
Ey1 = y./(x.^2+y.^2+1);
disp('Point Charge')
disp('Ex=1')
disp(Ex1(1:3,1:3))
disp('Ey=')
disp(Ey1(1:3,1:3))

quiver(x,y,Ex1,Ey1)
title('Point Charge')
grid on
axis equal

clc;
clear;
close all;
[x,y] = meshgrid(-2:0.2:2);
Ex = x;
Ey = y;
quiver(x,y,Ex,Ey,'r')
hold on
plot(0,0,'bo','MarkerFaceColor','b')
title('Electric Field Lines: Point Charge')
xlabel('X-axis')
ylabel('Y-axis')
grid on
axis equal

%Line Charge
clc;
clear;
close all;
[x,y] = meshgrid(-2:0.2:2);
Ex = 0*x;
Ey = y;
quiver(x,y,Ex,Ey,'r')
hold on
plot([-1 1],[0 0],'b','LineWidth',3)
title('Electric Field Lines: Line Charge')
xlabel('X-axis')
ylabel('Y-axis')
grid on
axis equal

%surface charge
clc;
clear;
close all;
[x,y] = meshgrid(-2:0.2:2);
Ex = x;
Ey = y;
quiver(x,y,Ex,Ey,'r')
hold on
[xs,ys] = meshgrid(-1:0.2:1);
scatter(xs(:),ys(:),20,'g','filled')
title('Electric Field Lines: Surface Charge')
xlabel('X-axis')
ylabel('Y-axis')
grid on
axis equal
