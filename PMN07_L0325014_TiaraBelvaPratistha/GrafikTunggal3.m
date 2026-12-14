%Plot Kurva
x = linspace(-2,4);
f = @ (x) log(x+2)+2*x-3;
y = f(x);
plot (x, y)

%Menggambar Sumbu x dan y
line ([-2,4],[0,0])
line ([0,0],[-20,20])

%Annotation
text(1.5, 4, 'log(x+2)+2*x-3')
text(0.9, 1, 'Akar')

