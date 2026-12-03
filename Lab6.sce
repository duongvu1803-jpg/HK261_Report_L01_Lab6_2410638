// =========================================================================
// EXERCISE 3: Ve pho bien do va pho pha cua x1(n) va x2(n)
// =========================================================================
clear;
w = linspace(-%pi, %pi, 1000);
n1 = 0:50;
x1 = (0.1).^n1;
X1 = x1 * exp(-%i * (n1') * w);

mag_X1 = abs(X1);
phase_X1 = atan(imag(X1), real(X1));

scf(0); clf();
subplot(2, 1, 1);
plot(w, mag_X1, 'b', 'LineWidth', 2);
xgrid();
title('Exercise 3a: Amplitude Spectrum |X1(e^{jw})| of x1(n) = (0.1)^n u(n)');
xlabel('Frequency \omega (rad/sample)');
ylabel('|X1(e^{j\omega})|');

subplot(2, 1, 2);
plot(w, phase_X1, 'r', 'LineWidth', 2);
xgrid();
title('Exercise 3a: Phase Spectrum \angle X1(e^{jw}) of x1(n) = (0.1)^n u(n)');
xlabel('Frequency \omega (rad/sample)');
ylabel('Phase (rad)');

n2 = 0:3;
x2 = [1, 1, 1, 1];
X2 = x2 * exp(-%i * (n2') * w);

mag_X2 = abs(X2);
phase_X2 = atan(imag(X2), real(X2));

scf(1); clf();
subplot(2, 1, 1);
plot(w, mag_X2, 'b', 'LineWidth', 2);
xgrid();
title('Exercise 3b: Amplitude Spectrum |X2(e^{jw})|');
xlabel('Frequency \omega (rad/sample)');
ylabel('|X2(e^{j\omega})|');

subplot(2, 1, 2);
plot(w, phase_X2, 'r', 'LineWidth', 2);
xgrid();
title('Exercise 3b: Phase Spectrum \angle X2(e^{jw})');
xlabel('Frequency \omega (rad/sample)');
ylabel('Phase (rad)');

// =========================================================================
// EXERCISE 5: Pho bien do va pho pha cua ngo ra Y(e^{jw})
// =========================================================================
w = linspace(-%pi, %pi, 1000);
H = 1 + exp(-%i * w);
X = 1 ./ (1 - 0.5 * exp(-%i * w));
Y = X .* H;
mag_Y = abs(Y);
phase_Y = atan(imag(Y), real(Y));

scf(2); clf();
subplot(2, 1, 1);
plot(w, mag_Y, 'b', 'LineWidth', 2);
xgrid();
title('Exercise 5: Output Amplitude Spectrum |Y(e^{jw})|');
xlabel('Frequency \omega (rad/sample)');
ylabel('|Y(e^{j\omega})|');

subplot(2, 1, 2);
plot(w, phase_Y, 'r', 'LineWidth', 2);
xgrid();
title('Exercise 5: Output Phase Spectrum \angle Y(e^{jw})');
xlabel('Frequency \omega (rad/sample)');
ylabel('Phase (rad)');

scf(3); clf();
subplot(2, 2, 1);
plot(w, abs(H), 'g', 'LineWidth', 1.8); xgrid();
title('|H(e^{jw})|'); xlabel('\omega'); ylabel('Magnitude');

subplot(2, 2, 2);
plot(w, atan(imag(H), real(H)), 'g', 'LineWidth', 1.8); xgrid();
title('\angle H(e^{jw})'); xlabel('\omega'); ylabel('Phase (rad)');

subplot(2, 2, 3);
plot(w, abs(X), 'm', 'LineWidth', 1.8); xgrid();
title('|X(e^{jw})|'); xlabel('\omega'); ylabel('Magnitude');

subplot(2, 2, 4);
plot(w, atan(imag(X), real(X)), 'm', 'LineWidth', 1.8); xgrid();
title('\angle X(e^{jw})'); xlabel('\omega'); ylabel('Phase (rad)');
