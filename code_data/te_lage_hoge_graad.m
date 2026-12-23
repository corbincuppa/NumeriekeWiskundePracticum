% Opdracht 10: te lage en te hoge graad van de benaderende
% veelterm.
clear; close all;
load("data3.mat");
m = numel(x);                           % aantal datapunten
xx = linspace(min(x), max(x), 1000);    % fijn rooster om de veeltermen te 
                                        % plotten

% Coëfficiënten van de benaderende veeltem
c1 = polyfit(x, y, 1);      % te lage graad (= 1)
c2 = polyfit(x, y, m-1);    % te hoge graad (= m-1)

% Waarden van de veeltermen op het fijne rooster
y1 = polyval(c1, xx);
y2 = polyval(c2, xx);

% Fout in de datapunten zelf
S1 = sum((polyval(c1, x) - y).^2);
S2 = sum((polyval(c2, x) - y).^2);
fprintf("Graad %2d: S = %.3e\n", 1, S1);
fprintf("Graad %2d: S = %.3e\n", m-1, S2);

% Zelfde y-bereik voor beide plots, zodat ze vergelijkbaar zijn
all = [y(:); y1(:); y2(:)];
marge = 0.1 * (max(all) - min(all));
ylims = [min(all) - marge, max(all) + marge];


figure;
if exist('theme') > 0, theme(gcf, 'light'); end 

subplot(1, 2, 1)
plot(x, y, 'ko', 'MarkerFaceColor', 'k'); hold on
h1 = plot(xx, y1, 'r-', 'LineWidth', 1.5);
ylim(ylims); grid on
xlabel('x'); ylabel('y')
title('Graad 1')

% Waarden van de rechte in de eindpunten x = 0 en x = 1
datatip(h1, 'DataIndex', 1);
datatip(h1, 'DataIndex', numel(xx));


subplot(1, 2, 2)
plot(x, y, 'ko', 'MarkerFaceColor', 'k'); hold on
plot(xx, y2, 'r-', 'LineWidth', 1.5)
ylim(ylims); grid on
xlabel('x'); ylabel('y')
title(sprintf('Graad %d (= m - 1)', m-1))

% Figuur opslaan in de map figuren
if ~exist(fullfile('..', 'figuren'), 'dir'), mkdir(fullfile('..', 'figuren')); end
exportgraphics(gcf, fullfile('..', 'figuren', 'opdracht10.pdf'), ...
    'ContentType', 'vector');