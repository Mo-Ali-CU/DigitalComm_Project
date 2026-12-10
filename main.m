%% MAIN  Runs the whole project: Part 1 (AWGN), Part 2 (Rayleigh), Part 3 (OFDM), Part 4 (coding)
% Run this file from the project folder. No toolboxes are needed.
% Figures are saved as PNG in the results/ folder.
clear; clc; close all;

root = fileparts(mfilename('fullpath'));
addpath(fullfile(root, 'core'));
addpath(fullfile(root, 'part1_awgn'));
addpath(fullfile(root, 'part2_rayleigh'));
addpath(fullfile(root, 'part3_ofdm'));
addpath(fullfile(root, 'part4_coding'));

runPart1();      % single carrier over AWGN        -> results/part1
runPart2();      % single carrier over Rayleigh    -> results/part2
runPart3();      % OFDM over Rayleigh (long run)   -> results/part3
runPart4();      % Hamming / BCH coded BER         -> results/part4
