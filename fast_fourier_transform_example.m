% This file is part of the project's source code.
% Copyright (c) 2026 Daniel Monzon.
% Licensed under the MIT License. See the LICENSE file in the repository root.

% MATLAB Code for Executing a Fast Fourier Transform (FFT)

% This script demonstrates how to generate a sample signal, compute its FFT,
% and visualize both the time-domain signal and the frequency-domain spectrum.
% It is designed for educational purposes, explaining each step in detail to
% help beginners understand the process of signal analysis using FFT.

% Step 1: Define signal parameters
% Fs: Sampling frequency in Hertz (Hz). This determines how many samples per second.
% T: Sampling period, which is the reciprocal of Fs.
% L: Length of the signal (number of samples). Choosing a power of 2 optimizes FFT performance.
% t: Time vector, created by multiplying the sample indices by the sampling period.
Fs = 1000;              % Sampling frequency (Hz)
T = 1/Fs;               % Sampling period (seconds per sample)
L = 1000;               % Number of samples in the signal
t = (0:L-1)*T;          % Time vector for the signal (from 0 to (L-1)*T seconds)

% Step 2: Generate a sample sinusoidal signal with added noise
% f: Frequency of the sine wave in Hz.
% x: The signal itself, a sine wave with amplitude 0.7, plus random Gaussian noise
%    to simulate a real-world signal. The randn function generates noise with mean 0 and variance 1.
f = 50;                 % Frequency of the sinusoidal component (Hz)
x = 0.7*sin(2*pi*f*t) + randn(size(t));  % Sine wave plus additive noise

% Step 3: Compute the Fast Fourier Transform (FFT)
% Y: The FFT of the signal x. This transforms the time-domain signal into the frequency domain.
%    The fft function in MATLAB efficiently computes the Discrete Fourier Transform (DFT)
%    using the Cooley-Tukey algorithm, reducing complexity from O(N^2) to O(N log N).
Y = fft(x);             % Compute the FFT of the signal

% Step 4: Process the FFT result to obtain a single-sided amplitude spectrum
% P2: Double-sided amplitude spectrum, normalized by the signal length L for proper scaling.
% P1: Single-sided spectrum, taking only the first half (positive frequencies) plus the DC component.
%     We double the amplitudes (except DC and Nyquist) to account for the energy in the negative frequencies.
%     This is a common practice for real-valued signals, as the spectrum is symmetric.
P2 = abs(Y/L);          % Compute the two-sided spectrum amplitude
P1 = P2(1:L/2+1);       % Extract the single-sided spectrum
P1(2:end-1) = 2*P1(2:end-1);  % Adjust amplitudes for single-sided representation

% Step 5: Create the frequency vector
% f: Frequency vector corresponding to the single-sided spectrum, ranging from 0 to Fs/2 (Nyquist frequency).
%    This is scaled by Fs/L to map indices to actual frequencies.
f = Fs*(0:(L/2))/L;     % Frequency vector (Hz)

% Step 6: Visualize the results using plots
% We create a figure with two subplots: one for the time domain and one for the frequency domain.
% This helps in comparing the original signal with its frequency components.
figure;                 % Create a new figure window

% Subplot 1: Plot the original signal in the time domain
subplot(2,1,1);         % Select the first subplot (2 rows, 1 column, position 1)
plot(t, x);             % Plot time vs. amplitude
title('Original Signal in the Time Domain');  % Add a descriptive title
xlabel('Time (seconds)');  % Label the x-axis
ylabel('Amplitude');    % Label the y-axis
grid on;                % Enable grid for better readability

% Subplot 2: Plot the amplitude spectrum in the frequency domain
subplot(2,1,2);         % Select the second subplot
plot(f, P1);            % Plot frequency vs. amplitude
title('Single-Sided Amplitude Spectrum (FFT)');  % Add a descriptive title
xlabel('Frequency (Hz)');  % Label the x-axis
ylabel('|P1(f)|');      % Label the y-axis (absolute value of the spectrum)
grid on;                % Enable grid for better readability