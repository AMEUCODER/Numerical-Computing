x=linspace(0,2*pi,100)
y=sin(x)
z=cos(x)
plot(x,y)
plot(x,z)



clf
plot(x,y,x,z)

clf
hold on
plot(x,z)
plot(x,y,'r')

clf
plot(x,y,'b--',x,z,'*')