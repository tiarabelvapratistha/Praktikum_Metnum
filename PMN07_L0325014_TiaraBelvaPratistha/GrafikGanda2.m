%Plot Kurva
x = linspace (-2,4);
f1 = @ (x) e.^x-x.^2;
f2 = @ (x) log(x+2)+2*x-3;
y1 = f1(x);
y2 = f2(x);
plot(x,y1,x,y2)

%Menggambar Sumbu x dan y
line ([-2,4],[0,0])
line ([0,0],[-10,60])

%Annotation
text(2.5, 2, 'y_1 = e.^x-x.^2')
text(0.1, 4, 'y_2 = log(x+2)+2*x-3')
text(1.2, 3.5, 'Hampir Akar')
