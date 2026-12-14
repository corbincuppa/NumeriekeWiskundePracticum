% Opdracht 10: te lage en te hoge graad van de benaderende
% veelterm.

load("data3.mat");
m = numel(x);                           % aantal datapunten
xx = linspace(min(x), max(x), 1000);    % fijn rooster om de veeltermen te 
                                        % plotten

% Coëfficiënten van de benaderende veeltem
c1 = polyfit(x, y, 1);      % te lage graad (=1)
c2 = polyfit(x, y, m-1);    % te hoge graad (= m-1)

% Waarden van de veeltermen op het fijne rooster
y1 = polyval(c1, xx);
y2 = polyval(c2, xx);

% Fout in de datapunten zelf
res1 = norm(polyval(c1, x) - y);
res2 = norm(polyval(c2, x) - y);
fprintf("Fout graad %d : ||p(x_i) - y_i|| = %.3e\n", 1, res1);
fprintf("Fout graad %d : ||p(x_i) - y_i|| = %.3e\n", m-1, res2);

% Zelfde y-bereik voor beide plots, zodat ze vergelijkbaar zijn
all = [y(:); y1(:); y2(:)];
marge = 0.1 * (max(all) - min(all));
ylims = [min(all) - marge, max(all) + marge];


figure;
theme(gcf, 'light')

subplot(1, 2, 1)
plot(x, y, 'ko', 'MarkerFaceColor', 'k'); hold on
plot(xx, y1, 'r-', 'LineWidth', 1.5)
ylim(ylims); grid on
xlabel('x'); ylabel('y')
title('Graad 1')

subplot(1, 2, 2)
plot(x, y, 'ko', 'MarkerFaceColor', 'k'); hold on
plot(xx, y2, 'r-', 'LineWidth', 1.5)
ylim(ylims); grid on
xlabel('x'); ylabel('y')
title(sprintf('Graad %d (= m - 1)', m-1))