%% Signal Filtering & Frequency Analysis
% Eren Dinc | April 2026

clear; clc; close all;

%% 1) Signal Parameters
Fs = 1000;          % Sampling frequency (Hz)
T  = 1/Fs;          % Sampling period
t  = 0:T:1-T;       % 1-second time vector

%% 2) Composite Signal: 50 Hz + 150 Hz
f1 = 50;
f2 = 150;
signal = sin(2*pi*f1*t) + 0.5*sin(2*pi*f2*t);

%% 3) Add Noise
noise  = 0.8 * randn(size(t));
noisy  = signal + noise;

%% 4) Low-Pass Filter (Moving Average)
windowSize = 20;
b = (1/windowSize) * ones(1, windowSize);
a = 1;
filtered = filter(b, a, noisy);

%% 5) FFT Analysis
N    = length(t);
freq = (0:N-1)*(Fs/N);

fft_noisy    = abs(fft(noisy))    / N;
fft_filtered = abs(fft(filtered)) / N;

%% 6) Plot Results
figure('Name','Signal Analysis','Color','white');

subplot(3,1,1);
plot(t(1:200), noisy(1:200), 'r');
title('Noisy Signal'); xlabel('Time (s)'); ylabel('Amplitude');

subplot(3,1,2);
plot(t(1:200), filtered(1:200), 'b');
title('Filtered Signal'); xlabel('Time (s)'); ylabel('Amplitude');

subplot(3,1,3);
plot(freq(1:N/2), fft_noisy(1:N/2), 'r'); hold on;
plot(freq(1:N/2), fft_filtered(1:N/2), 'b');
title('FFT - Frequency Analysis');
xlabel('Frequency (Hz)'); ylabel('Amplitude');
legend('Noisy','Filtered');
xlim([0 300]);