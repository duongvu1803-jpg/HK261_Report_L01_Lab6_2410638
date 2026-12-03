N = 6;
n = 0:N-1;
x = [1 0 1 2 3 2];

c = zeros(1,N);
for k = 0:N-1
    c(k+1) = sum(x .* exp(-%i*2*%pi*k*n/N)) / N;
end


c(abs(c) < 1e-10) = 0; 

mag = abs(c);
phase = atan(imag(c), real(c));

clf();
subplot(3,1,1);
plot2d3(n, x);
xtitle('Tin hieu x(n) tuan hoan, N=6');

subplot(3,1,2);
plot2d3(n, mag);
xtitle('Pho bien do |c_k|');

subplot(3,1,3);
plot2d3(n, phase*180/%pi);
xtitle('Pho pha (do)');
