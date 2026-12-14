%Plot Kurva
x = linspace(-0.3,2.5);
f = @ (x) 3*x.^3-5*x.^2+4*x-8;
y = f(x);
plot (x, y)

%Menggambarkan sumbu x dan y
line ([-1,3],[0,0]) %sumbu x
line ([0,0],[-10,20]) %sumbu y

%Annotation
text(0.5, -5.5, 'y = 3*x^3-5*x^2+4*x-8')
text(1.6, 0.5, 'Akar')

