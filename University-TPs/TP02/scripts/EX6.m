x=[-3:0.1:3]
f=cos(x)
g=x.*x
h=f.*g

plot(x,f,'g')
hold
plot(x,g,'*m')
plot(x,h,'.c')
legend('f','g','h')
grid

axis([-1,1],[-1,1])

xlabel('x')
ylabel('y')
title("exercice 6")