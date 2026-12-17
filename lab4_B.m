% Part B: speech coder and decoder that fits speech into a 2-6 kHz channel
% Needs Lab4_Data.mat (course-provided: xspeech, hLPF2000, hChannel) in the same folder.
% MagSpect is also a course-provided helper.
load('Lab4_Data.mat');
Fs = 32000;  Fc = 4000;              % sampling rate and carrier (middle of the 2-6 kHz window)
x  = xspeech(:).';                   % the speech as a row
n  = 0:length(x)-1;
c  = cos(2*pi*Fc*n/Fs);              % the 4 kHz cosine

% CODER
xb = conv(x, hLPF2000, 'same');      % 1. lowpass: keep only 0-2 kHz
xm = xb .* c;                        % 2. multiply by the cosine: slide up to 2-6 kHz

y  = conv(xm, hChannel, 'same');     % CHANNEL

% DECODER
d  = y .* c;                         % 3. multiply by the cosine again: slide back down
xr = 2*conv(d, hLPF2000, 'same');    % 4. lowpass again, times 2 to undo the 1/2

sound(xr/max(abs(xr)), Fs);          % listen to the recovered speech

t = (0:length(x)-1)/Fs;
figure; plot(t, xb, 'b', t, xr, 'r'); grid on; xlim([1.0 1.05]);
legend('sent (after lowpass)', 'recovered'); xlabel('time (s)');

figure; MagSpect(xm);  title('after modulation: speech sits at 2-6 kHz');
figure; MagSpect(xr);  title('recovered: speech back at 0-2 kHz');
