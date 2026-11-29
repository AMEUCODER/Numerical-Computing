x=[0 : pi/10 : 2*pi]

y1=sin(x)
y2=cos(x)
subplot(2,1,1)
plot(x,y1,'b')
legend('sin(x)')

subplot(2,1,2)
plot(x,y2,'+b')

legend('cos(x)')