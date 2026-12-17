% DC motor speed model - open-loop step response
clear; clc; close all;

J = 0.01;   % rotor inertia (kg*m^2)
b = 0.1;    % viscous friction (N*m*s)
K = 0.01;   % motor constant (N*m/A)
R = 1;      % armature resistance (ohm)
L = 0.5;    % armature inductance (H)

s = tf('s');
motor = K / ((J*s + b)*(L*s + R) + K^2);   % speed (rad/s) per volt

step(motor)
title('Open-loop step response of DC motor')

%changes made - second commit

% PID speed controller (closed loop)
C = pid(100, 200, 10);               % Kp, Ki, Kd
closed_loop = feedback(C*motor, 1);

figure
step(closed_loop, 0:0.01:3)
title('Closed-loop step response with PID')
saveas(gcf, 'closed_loop_step.png')

disp(stepinfo(closed_loop))          % rise time, overshoot, settling time



