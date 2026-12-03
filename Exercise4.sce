w = -%pi:%pi/500:%pi;
H = 1 ./ (1 + 0.1*exp(-%i*w) + 0.2*exp(-2*%i*w));
mag = abs(H);
phase = atan(imag(H), real(H));

clf();
subplot(2,1,1);
plot(w, mag);
xlabel('omega');
ylabel('|H|');
title('Pho bien do');
xgrid();

subplot(2,1,2);
plot(w, phase*180/%pi);
xlabel('omega');
ylabel('Pha (do)');
title('Pho pha');
xgrid();
