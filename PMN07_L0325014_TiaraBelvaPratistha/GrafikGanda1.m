%Plot Kurva
x = linspace (-1,3);
f1 = @ (x) 3*x.^3-5*x.^2;
f2 = @ (x) e.^x-x.^2;
y1 = f1(x);
y2 = f2(x);
plot(x,y1,x,y2)

%Menggambar Sumbu x dan y
line ([-1,3],[0,0])
line ([0,0],[-20,40])

%Annotation
text(1, -3, 'y_1 = 3*x^3-5*x^2')
text(0.3, 3, 'y_2 = e.^x-x.^2')
text(1.8, 4, 'Akar')
