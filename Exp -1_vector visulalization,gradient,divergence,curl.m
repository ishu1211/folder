% Vector Visualization
clc;
clear;
close all;
A = [3 4 5];
B = [1 2 3];
C = A + B;
disp('Vector A:');
disp(A);
disp('Vector B:');
disp(B);
disp('A+B');
disp(C);
% Calculate the dot product of vectors A and B
dotProduct = dot(A, B);
disp('Dot Product of A and B:');
disp(dotProduct);

crossproduct = cross(A,B);
disp('Cross Product:')
disp(crossproduct);

quiver3(0,0,0,A(1),A(2),A(3),'r')
hold on
quiver3(0,0,0,B(1),B(2),B(3),'b')
quiver3(0,0,0,C(1),C(2),C(3),'g')
legend('Vector A','Vector B','A+B')
title('Vector Visualization')
xlabel('x')
ylabel('y')
zlabel('z')
grid on

%-------------------------

% Gradient
clc;
clear;
close all;
[x,y,z]=meshgrid(-2:1:2);
u=x;
v=y;
w=z;
quiver3(x,y,z,u,v,w,'k')
title('Gradient Field')
grid on



clc;
clear;
close all;
[x , y , z] = meshgrid(-2:1:2);
f = x.^2+y.^2+z.^2;
[fx,fy,fz] = gradient(f)

disp('Gradient of X direction:')
disp(fx)
disp('Gradient of y direction:')
disp(fy)
disp('Gradient of z direction:')
disp(fz)

quiver3(x,y,z,fx,fy,fz)
title('gradient field')
xlabel('x')
ylabel('y')
zlabel('z')
axis equal
grid on
%-------------------------

% Divergence
clc;
clear;
close all;
[x,y,z]=meshgrid(-2:1:2);
d=x+y+z;
scatter3(x(:),y(:),z(:),50,d(:),'filled')
title('Divergence Field')
colorbar
grid on

clc;
clear;
close all;
[x,y,z]=meshgrid(-2:1:2);
Fx = x;
Fy = y;
Fz = z;
d = divergence(x,y,z,Fx,Fy,Fz);
disp('Divergence')
disp(d)
d = x+y+z;
scatter3(x(:),y(:),z(:),50,d(:),'Filled')
title('Divergnce')
xlabel('x')
ylabel('y')
zlabel('z')
colorbar
grid on;

%-------------------------

% curl
clc;
clear;
close all;
[x,y,z]=meshgrid(-2:1:2);
u=0*x;
v=0*y;
w=-1*z;
quiver3(x,y,z,u,v,w,'m')
title('Curl Field')
grid on

clc;
clear;
close all;
[x,y,z]=meshgrid(-2:1:2);
fx = -y;
fy = x;
fz = zeros(size(z));

[cx,cy,cz] = curl(x,y,z,fx,fy,fz);

disp('Curl of x direction:')
disp(cx)
disp('Curl of y direction:')
disp(cy)
disp('Curl of z direction:')
disp(cz)
quiver3(x,y,z,cx,cy,cz)
title('curl field')
xlabel('x')
ylabel('y')
zlabel('z')
grid on

%-------------------------

% Point Source with Gradient, Curl and Divergence

clc;
clear;
close all;
[x,y,z]=meshgrid(-1:0.5:1);
% Gradient field
quiver3(x,y,z,x,y,z,'b')
hold on
% Curl field
quiver3(x,y,z,-y,x,0*z,'m')
% Divergence field
d=x+y+z;
scatter3(x(:),y(:),z(:),30,d(:),'filled')
% Point source
scatter3(0,0,0,100,'r','filled')
title('Point Source with Gradient, Curl and Divergence')
legend('Gradient Field','Curl Field','Divergence Field','Point Source')
grid on