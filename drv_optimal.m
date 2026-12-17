% Opdracht 12: bepaal eps_i = ||F_i - F_{i+1}|| voor i = 1, ..., m-2 voor
% de data in data4.mat. Dit gebeurt een keer met polyfit en een keer met 
% kkb_qr. Beide resultaten worden op dezelfde figuur geplot.

% Data inlezen: load werkt niet; daarom textscan (slaat regels met # over).
fid = fopen('data4.mat');
d = textscan(fid, '%f', 'CommentStyle', '#');   
fclose(fid);

d = d{1};                                      
x = d(1:end/2);                                 
y = d(end/2+1:end);  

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
theme(gcf, 'light')

semilogy(1:m-2, eps_pf, 'bo-', 'LineWidth', 1.5); hold on
semilogy(1:m-2, eps_qr, 'r*--', 'LineWidth', 1.5)
grid on
xlabel('Graad i van de veelterm'); ylabel('\epsilon_i = ||F_i - F_{i+1}||')
title('Verschil tussen opeenvolgende benaderingen')
legend('polyfit', 'kkb\_qr', 'Location', 'best')