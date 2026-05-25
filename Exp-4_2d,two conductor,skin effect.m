% Electric Field Between Two Conductors
clc; clear; close all;
[x,y] = meshgrid(-2:0.2:2);
Ex = 1./((x+1).^2+y.^2) - 1./((x-1).^2+y.^2);
Ey = y;
quiver(x,y,Ex,Ey)
hold on
plot(-1,0,'ro','MarkerFaceColor','r')
plot(1,0,'ro','MarkerFaceColor','r')
title('Electric Field Between Two Conductors')
axis equal
grid on


% Skin Effect
clc; clear; close all;
r = linspace(0,10,100);
J = exp(-r);
plot(r,J,'b','LineWidth',2)
title('Skin Effect')
xlabel('Radius')
ylabel('Current Density')
grid on

%2d laplace equation
clc; clear; close all;
V = zeros(50);
V(:,1)=100;
for k=1:300
    for i=2:49
        for j=2:49
            V(i,j)=0.25*(V(i+1,j)+V(i-1,j)+V(i,j+1)+V(i,j-1));
        end
    end
end
surf(V)
title('2D Laplace Equation')
colorbar

