t=[-pi/2:pi/100:2*pi];
y=sin(0.3*pi*t);
y1=cos(0.3*pi*t);
figure(1)
plot(t,y,'-.xm');
grid;
title("le graphe de la fonction y(t)");
xlabel("le temps t");
ylabel("la fonction y");

figure(2)
plot(t,y1)
grid
title("le graphe de la fonction y1(t)");
xlabel("le temps t");
ylabel("la fonction y");