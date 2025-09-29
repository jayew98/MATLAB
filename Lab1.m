f = 3; %3 Hz
s = 1.5; %scaling factor
t = 0:0.001:1; %time base 

x_t = sin(2*pi*f*t); %continuous sine wave
scaled_x_t = x_t*s;

figure(1)
plot(t, scaled_x_t);
xlabel('Time (s)');
ylabel('Amplitude');
title('Scaled Sine Wave');
grid on;

Nf = 3; %nyquist frequency 
Nr = 2*Nf; % nyquist rate 
Fs = 5*Nr; % sampling rate @ 5*Nyquist Rate 
Ts = 1/Fs; % sampling rate - inverse of the sampling rate 

stop = t(end)
N = stop/Ts;
n = 0:1:N;
nTs = n*Ts;

x_d = sin(2*pi*nTs*Nf);
scaled_x_d = x_d*s;

figure(2)
stem(nTs, scaled_x_d, 'filled');
xlabel('Time (s)');
ylabel('Amplitude');
title('3Hz Discrete Sine Wave');
grid on;


figure(3)
plot(t, scaled_x_t);
grid on
hold on 
stem (nTs, scaled_x_d, "filled")
title('3Hz Continuous & Discrete Time Sine Wave')
legend('Continuous Time Signal', 'Discrete Time Signal')
xlabel('Time (s)')
ylabel('Amplitude')
hold off 