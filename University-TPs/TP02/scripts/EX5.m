x=[-2:0.1:2]

y=sinh(x)
y1=(exp(x)-exp(-x))/2



hold
plot(x,y,'b',x,y1,'+r')
legend('sinh','(exp(x)-exp(-x))/2')
