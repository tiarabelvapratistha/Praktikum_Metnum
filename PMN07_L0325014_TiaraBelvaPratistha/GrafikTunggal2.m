%Plot Kurva
x = linspace(-2,4);
f = @ (x) e.^x-x.^2;
y = f(x);
plot (x, y)

%Menggambarkan sumbu x dan y
line ([-2,4],[0,0]) %sumbu x
line ([0,0],[-20,40]) %sumbu y

%Annotation
text(0.5, 3, 'y = e^x-x^2')
text(-0.8, 1.3, 'Akar')

