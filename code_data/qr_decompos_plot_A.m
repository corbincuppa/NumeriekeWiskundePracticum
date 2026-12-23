% Opdracht 6: diagonaalelementen van R voor de matrix uit data1.mat
clear; close all; 
load('data1.mat');

[Q1, R1] = grams1(A);
[Q2, R2] = grams2(A);
[Q3, R3] = qr(A);

[m, n] = size(A);
x = 1:n;
y = 2.^(-x);

figure
if exist('theme') > 0, theme(gcf, 'light'); end 
semilogy(x, y, 'b-', 'LineWidth', 2); 

hold on
h1 = semilogy(x, diag(R1), 'o');
h2 = semilogy(x, diag(R2), 's', 'MarkerSize', 8);
h3 = semilogy(x, abs(diag(R3)), 'x');
hold off

grid on

legend("exacte waarde r_{jj} = 2^{-j}", "grams1", "grams2", "qr", ...
'Location', 'southwest')
xlabel("j"); ylabel("r_{jj}"); grid on
title("Diagonaalelementen van R")

% Datatips op de punten waar de methodes afwijken
datatip(h2, 'DataIndex', 29);       % grams2 bij j = 29
datatip(h1, 'DataIndex', 55);       % grams1 bij j = 55

% Figuur opslaan in de map figuren
if ~exist(fullfile('..', 'figuren'), 'dir'), mkdir(fullfile('..', 'figuren')); end
exportgraphics(gcf, fullfile('..', 'figuren', 'opdracht6.pdf'), ...
    'ContentType', 'vector');