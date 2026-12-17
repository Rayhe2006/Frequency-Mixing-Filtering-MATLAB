% Part A: Fourier transform properties (convolution, time scaling, frequency shift)
clear; clc; close all;

%% A.1  Analytical result of x(t)*x(t), where x(t) = u(t) - u(t-10)
% The convolution of two width-10 pulses is a triangle from t = 0 to 20, peaking at t = 10.
t = [-5, 0, 10, 20, 25];
z = [0, 0, 10, 0, 0];
figure; plot(t, z); grid on;
xlabel('t'); ylabel('z(t)'); title('A.1: Analytical z(t)');

%% A.2  Pulse and its transform, Z(w) = X(w) X(w)
N = 100; PulseWidth = 10;
t = 0:1:(N-1);
x = [ones(1, PulseWidth), zeros(1, N-PulseWidth)];
Xf = fft(x);
Zf = Xf .* Xf;                      % multiplication in frequency

%% A.3  Magnitude and phase spectrum of Z(w)
f = (-(N/2):1:(N/2)-1) * (1/N);
figure;
subplot(211); plot(f, fftshift(abs(Zf))); grid on;
xlabel('f (Hz)'); ylabel('|Z(f)|'); title('Magnitude Spectrum');
subplot(212); plot(f, fftshift(angle(Zf))); grid on;
xlabel('f (Hz)'); ylabel('Phase (rad)'); title('Phase Spectrum');

%% A.4  Time-domain convolution vs. inverse FFT of the product
z_time = conv(x, x);                % length 2N-1 = 199
t_conv = 0:1:(2*N-2);
z_freq = real(ifft(Zf));
figure;
subplot(211); plot(t_conv, z_time); grid on; axis([-5 25 -1 11]);
xlabel('t'); ylabel('z(t)'); title('Time-Domain (conv)');
subplot(212); plot(t, z_freq); grid on; axis([-5 25 -1 11]);
xlabel('t'); ylabel('z(t)'); title('Frequency-Domain (ifft)');

%% A.5  Time scaling: pulse widths 5, 10 and 25
for PulseWidth = [5 10 25]
    x  = [ones(1, PulseWidth), zeros(1, N-PulseWidth)];
    Xf = fft(x);
    figure;
    subplot(311); stairs(t, x); grid on; axis([-10 110 -0.1 1.1]);
    title(sprintf('pulse x, width = %d', PulseWidth));
    subplot(312); plot(f, fftshift(abs(Xf)));   grid on; axis([-0.5 0.5 0 26]);
    title(sprintf('magnitude, width = %d', PulseWidth));
    subplot(313); plot(f, fftshift(angle(Xf))); grid on;
    title(sprintf('phase, width = %d', PulseWidth));
end

%% A.6  Frequency shift: multiply the pulse by complex exponentials and a cosine
PulseWidth = 10;
x  = [ones(1, PulseWidth), zeros(1, N-PulseWidth)];
w0 = pi/3;
wp = x .* exp( 1j*w0*t);   Wp = fft(wp);   % w_+ : spectrum slides to +f0
wm = x .* exp(-1j*w0*t);   Wm = fft(wm);   % w_- : spectrum slides to -f0
wc = x .* cos(w0*t);       Wc = fft(wc);   % w_c : two half-height copies at +/- f0

figure;
subplot(211); plot(f, fftshift(abs(Wp)));   grid on; axis([-0.5 0.5 0 11]); title('magnitude of w_+');
subplot(212); plot(f, fftshift(angle(Wp))); grid on; title('phase of w_+');
figure;
subplot(211); plot(f, fftshift(abs(Wm)));   grid on; axis([-0.5 0.5 0 11]); title('magnitude of w_-');
subplot(212); plot(f, fftshift(angle(Wm))); grid on; title('phase of w_-');
figure;
subplot(211); plot(f, fftshift(abs(Wc)));   grid on; axis([-0.5 0.5 0 11]); title('magnitude of w_c');
subplot(212); plot(f, fftshift(angle(Wc))); grid on; title('phase of w_c');
