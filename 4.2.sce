clc;
clear;
clf();

// Parameters
A = 1;
a = 1;
F = -2:0.001:2;


X1 = A ./ (a + %i*2*%pi*F);


X2 = 2*A*a ./ (a^2 + (2*%pi*F).^2);


subplot(2,2,1);
plot(F, abs(X1));
title("Magnitude Spectrum - a");
xlabel("Frequency (Hz)");
ylabel("|X1(F)|");
xgrid();


subplot(2,2,2);
plot(F, -atan(2*%pi*F/a));
title("Phase Spectrum - a");
xlabel("Frequency (Hz)");
ylabel("Phase (rad)");
xgrid();

subplot(2,2,3);
plot(F, abs(X2));
title("Magnitude Spectrum - b");
xlabel("Frequency (Hz)");
ylabel("|X2(F)|");
xgrid();


subplot(2,2,4);
plot(F, 0*F);
title("Phase Spectrum - b");
xlabel("Frequency (Hz)");
ylabel("Phase (rad)");
xgrid();
