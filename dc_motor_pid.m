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