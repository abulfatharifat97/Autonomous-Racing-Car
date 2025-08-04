% Task A1: Derive the transfer function P1(s) from the steering angle φ to 
% the intermediate car orientation θi based on Equation 1.
% Given: a = 0.21, speed v = 130 km/h (converted to m/s)

% Clear workspace
clear;
clc;

% Given values
a = 0.21;  % proportionality constant
v_kmh = 130;  % car speed in km/h
v = v_kmh / 3.6;  % convert speed from km/h to m/s (v = 130/3.6 m/s)

% Calculate the transfer function P1(s)
numerator = a * v;  % 7.5831 as derived earlier
denominator = [1 0];  % for 1/s term in the Laplace domain

% Create transfer function
P1 = tf(numerator, denominator);

% Display the transfer function
disp('Transfer Function P1(s):');
P1

% Plot Bode plot to analyze the frequency response
figure;
bode(P1);
title('Bode Plot of the Transfer Function P1(s)');
grid on;

% Explanation of speed choice
fprintf('The speed chosen is 130 km/h, which corresponds to %.2f m/s.\n', v);
fprintf('This speed is selected because it is the average speed expected on the Monaco circuit, ');
fprintf('balancing performance and control response in the desired speed range of 40 to 250 km/h.\n');
