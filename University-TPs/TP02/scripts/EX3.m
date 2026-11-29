
x=[0:0.1:5];
f=sin(x.*x)
g=exp(-x)
h=f.*g

plot(x,f,'r')
hold
plot(x,g,'ob')
plot(x,h,':k')
legend('f','g','h')