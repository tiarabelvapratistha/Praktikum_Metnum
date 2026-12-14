%Plot Kurva
x = linspace (-1.7,3);
f1 = @ (x) log(x+2)+2*x-3;
f2 = @ (x) 3*x.^3-5*x.^2;
y1 = f1(x);
y2 = f2(x);
plot(x,y1,x,y2)

%Menggambar Sumbu x dan y
line ([-2,3],[0,0]) %sumbu x
line ([0,0],[-30,40]) %sumbu y

%Annotation
text(0.9, 2.3, 'y_1 = log(x+2)+2*x-3')
text(1.5, 8, 'y_2 = 3*x.^3-5*x.^2')
text(0.4, 1, 'Akar')
