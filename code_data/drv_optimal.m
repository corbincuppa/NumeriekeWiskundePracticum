% Opdracht 12: bepaal eps_i = ||F_i - F_{i+1}|| voor i = 1, ..., m-2 voor
% de data in data4.mat. Dit gebeurt een keer met polyfit en een keer met 
% kkb_qr. Beide resultaten worden op dezelfde figuur geplot.
clear; close all;
load("data4.mat");

% Waarschuwingen over slechte conditie bij hoge graad zijn verwacht
% (zie verslag) en worden tijdens de lus onderdrukt.
warning('off', 'MATLAB:polyfit:RepeatedPointsOrRescale');

m = numel(x);                           % aantal datapunten
xx = linspace(min(x), max(x), 1000);    % N = 1000 equidistante punten

eps_pf = zeros(1, m-2);                 % eps_i met polyfit
eps_qr = zeros(1, m-2);                 % eps_i met kkb_qr

for i=1:m-2
    % Coëfficiënten van de veelterm van graad i en i+1
    c1_pf = polyfit(x, y, i);
    c2_pf = polyfit(x, y, i+1);
    c1_qr = kkb_qr(x, y, i);
    c2_qr = kkb_qr(x, y, i+1);

    % Functiewaarden F_i en F_{i+1} in de equidistante punten.
    F1_pf = polyval(c1_pf, xx); 
    F2_pf = polyval(c2_pf, xx); 
    F1_qr = polyval(c1_qr, xx); 
    F2_qr = polyval(c2_qr, xx); 

    % Verschil tussen opeenvolgende benaderingen.
    e_pf = norm(F1_pf - F2_pf);
    eps_pf(i) = e_pf;
    e_qr = norm(F1_qr - F2_qr);
    eps_qr(i) = e_qr;
end

% Plot: logaritmische y-as, omdat eps_i over vele groottes varieert.
figure;
if exist('theme') > 0, theme(gcf, 'light'); end 

h_pf = semilogy(1:m-2, eps_pf, 'bo-', 'LineWidth', 1.5); hold on
h_qr = semilogy(1:m-2, eps_qr, 'r*--', 'LineWidth', 1.5);
grid on
xlabel('Graad i van de veelterm'); ylabel('\epsilon_i = ||F_i - F_{i+1}||')
title('Verschil tussen opeenvolgende benaderingen')
legend('polyfit', 'kkb\_qr', 'Location', 'best')

% Datatips: begin, laatste graad voor het plateau, en hoogste graad
datatip(h_pf, 'DataIndex', 1);
datatip(h_pf, 'DataIndex', 16);
datatip(h_pf, 'DataIndex', m-2);

% Figuur opslaan in de map figuren
if ~exist(fullfile('..', 'figuren'), 'dir'), mkdir(fullfile('..', 'figuren')); end
exportgraphics(gcf, fullfile('..', 'figuren', 'opdracht12.pdf'), ...
    'ContentType', 'vector');
