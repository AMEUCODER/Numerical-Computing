# fonctions matrice system linear

x=[-1:0.001:1];
f=x.*sin(1./x)
figure(1)
plot(x,f)

x=[-0.5:0.001:0.5];
f=x.*sin(1./x)
figure(2)
plot(x,f,x,x,x,-x)