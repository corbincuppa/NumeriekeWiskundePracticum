% Opdracht 7: experimentele vergelijking van de oplossingsmethodes voor
% de stelsels A_k*x = b_k (k = 1, 2, 3) uit data2.mat. Voor elke matrix
% worden de structuur en het conditiegetal bepaald, en voor elke methode
% de relatieve fout en de gemiddelde rekentijd over N herhalingen.
clear; close all;
load("data2.mat")

warning('off', 'MATLAB:nearlySingularMatrix'); % LU is onstabiel, 
% warnings uit zodat tijd onbeinvloed

% structuur
symm1 = issymmetric(A1);     % symmetrisch?
nonzeroel1 = nnz(A1);        % aantal niet-nul elem?
sparse1 = nnz(A1)/numel(A1); % sparse?
diag1 = isdiag(A1);          % diagonaal?
upper1 = istriu(A1);         % bovendriehoeks?
lower1 = istril(A1);         % benedendriehoeks?
[~, p] = chol(A1);
posdef1 = (p == 0);          % positief definiet?


symm2 = issymmetric(A2);
nonzeroel2 = nnz(A2);
sparse2 = nnz(A2)/numel(A2);
diag2 = isdiag(A2);          
upper2 = istriu(A2);         
lower2 = istril(A2);         
[~, p] = chol(A2);
posdef2 = (p == 0);

symm3 = issymmetric(A3);
nonzeroel3 = nnz(A3);
sparse3 = nnz(A3)/numel(A3);
diag3 = isdiag(A3);          
upper3 = istriu(A3);         
lower3 = istril(A3);         
[~, p] = chol(A3);
posdef3 = (p == 0);

% grootte
sz1 = size(A1);
sz2 = size(A2);
sz3 = size(A3);


% conditiegetallen
cond1 = cond(A1); % standaard 2-norm conditiegetal
cond2 = cond(A2);
cond3 = cond(A3);

% oplossingen

N = 100;                    % aantal herhalingen


%   inverse: solve_inv

t_inv_1 = zeros(N, 1);
for k = 1:N
    tic;
    x_inv_1 = solve_inv(A1, b1);
    t_inv_1(k) = toc;
end
gem_t_inv_1 = mean(t_inv_1);
re_inv_1 = norm(x_inv_1 - x1)/norm(x1);

t_inv_2 = zeros(N, 1);
for k = 1:N
    tic;
    x_inv_2 = solve_inv(A2, b2);
    t_inv_2(k) = toc;
end
gem_t_inv_2 = mean(t_inv_2);
re_inv_2 = norm(x_inv_2 - x2)/norm(x2);

t_inv_3 = zeros(N, 1);
for k = 1:N
    tic;
    x_inv_3 = solve_inv(A3, b3);
    t_inv_3(k) = toc;
end
gem_t_inv_3 = mean(t_inv_3);
re_inv_3 = norm(x_inv_3 - x3)/norm(x3);

%   LU-ontbinding
%       solve_lu

t_LU_1 = zeros(N,1);
for k = 1:N
    tic;
    x_LU_1 = solve_lu(A1, b1);
    t_LU_1(k) = toc;
end
gem_t_LU_1 = mean(t_LU_1);
re_LU_1 = norm(x_LU_1 - x1)/norm(x1);

t_LU_2 = zeros(N,1);
for k = 1:N
    tic;
    x_LU_2 = solve_lu(A2, b2);
    t_LU_2(k) = toc;
end
gem_t_LU_2 = mean(t_LU_2);
re_LU_2 = norm(x_LU_2 - x2)/norm(x2);

t_LU_3 = zeros(N,1);
for k = 1:N
    tic;
    x_LU_3 = solve_lu(A3, b3);
    t_LU_3(k) = toc;
end
gem_t_LU_3 = mean(t_LU_3);
re_LU_3 = norm(x_LU_3 - x3)/norm(x3);

%       solve_lu_pivot

t_LUpiv_1 = zeros(N,1);
for k = 1:N
    tic;
    x_LUpiv_1 = solve_lu_pivot(A1, b1);
    t_LUpiv_1(k) = toc;
end
gem_t_LUpiv_1 = mean(t_LUpiv_1);
re_LUpiv_1 = norm(x_LUpiv_1 - x1)/norm(x1);

t_LUpiv_2 = zeros(N,1);
for k = 1:N
    tic;
    x_LUpiv_2 = solve_lu_pivot(A2, b2);
    t_LUpiv_2(k) = toc;
end
gem_t_LUpiv_2 = mean(t_LUpiv_2);
re_LUpiv_2 = norm(x_LUpiv_2 - x2)/norm(x2);

t_LUpiv_3 = zeros(N,1);
for k = 1:N
    tic;
    x_LUpiv_3 = solve_lu_pivot(A3, b3);
    t_LUpiv_3(k) = toc;
end
gem_t_LUpiv_3 = mean(t_LUpiv_3);
re_LUpiv_3 = norm(x_LUpiv_3 - x3)/norm(x3);

%   QR-ontbinding
%       solve_grams1

t_grams1_1 = zeros(N,1);
for k = 1:N
    tic;
    x_grams1_1 = solve_grams1(A1, b1);
    t_grams1_1(k) = toc;
end
gem_t_grams1_1 = mean(t_grams1_1);
re_grams1_1 = norm(x_grams1_1 - x1)/norm(x1);


t_grams1_2 = zeros(N,1);
for k = 1:N
    tic;
    x_grams1_2 = solve_grams1(A2, b2);
    t_grams1_2(k) = toc;
end
gem_t_grams1_2 = mean(t_grams1_2);
re_grams1_2 = norm(x_grams1_2 - x2)/norm(x2);


t_grams1_3 = zeros(N,1);
for k = 1:N
    tic;
    x_grams1_3 = solve_grams1(A3, b3);
    t_grams1_3(k) = toc;
end
gem_t_grams1_3 = mean(t_grams1_3);
re_grams1_3 = norm(x_grams1_3 - x3)/norm(x3);

%       solve_grams2

t_grams2_1 = zeros(N,1);
for k = 1:N
    tic;
    x_grams2_1 = solve_grams2(A1, b1);
    t_grams2_1(k) = toc;
end
gem_t_grams2_1 = mean(t_grams2_1);
re_grams2_1 = norm(x_grams2_1 - x1)/norm(x1);

t_grams2_2 = zeros(N,1);
for k = 1:N
    tic;
    x_grams2_2 = solve_grams2(A2, b2);
    t_grams2_2(k) = toc;
end
gem_t_grams2_2 = mean(t_grams2_2);
re_grams2_2 = norm(x_grams2_2 - x2)/norm(x2);

t_grams2_3 = zeros(N,1);
for k = 1:N
    tic;
    x_grams2_3 = solve_grams2(A3, b3);
    t_grams2_3(k) = toc;
end
gem_t_grams2_3 = mean(t_grams2_3);
re_grams2_3 = norm(x_grams2_3 - x3)/norm(x3);

%       solve_qr

t_qr_1 = zeros(N,1);
for k = 1:N
    tic;
    x_qr_1 = solve_qr(A1, b1);
    t_qr_1(k) = toc;
end
gem_t_qr_1 = mean(t_qr_1);
re_qr_1 = norm(x_qr_1 - x1)/norm(x1);

t_qr_2 = zeros(N,1);
for k = 1:N
    tic;
    x_qr_2 = solve_qr(A2, b2);
    t_qr_2(k) = toc;
end
gem_t_qr_2 = mean(t_qr_2);
re_qr_2 = norm(x_qr_2 - x2)/norm(x2);

t_qr_3 = zeros(N,1);
for k = 1:N
    tic;
    x_qr_3 = solve_qr(A3, b3);
    t_qr_3(k) = toc;
end
gem_t_qr_3 = mean(t_qr_3);
re_qr_3 = norm(x_qr_3 - x3)/norm(x3);

% tabel
matrix = [symm1 symm2 symm3; 
    nonzeroel1 nonzeroel2 nonzeroel3;
    sparse1, sparse2, sparse3;
    diag1 diag2 diag3;
    upper1 upper2 upper3;
    lower1 lower2 lower3;
    posdef1 posdef2 posdef3;
    sz1(1) sz2(1) sz3(1);
    cond1 cond2 cond3; 
    re_inv_1 re_inv_2 re_inv_3; 
    re_LU_1 re_LU_2 re_LU_3; 
    re_LUpiv_1 re_LUpiv_2 re_LUpiv_3; 
    re_grams1_1 re_grams1_2 re_grams1_3; 
    re_grams2_1 re_grams2_2 re_grams2_3; 
    re_qr_1 re_qr_2 re_qr_3; 
    gem_t_inv_1 gem_t_inv_2 gem_t_inv_3; 
    gem_t_LU_1 gem_t_LU_2 gem_t_LU_3; 
    gem_t_LUpiv_1 gem_t_LUpiv_2 gem_t_LUpiv_3; 
    gem_t_grams1_1 gem_t_grams1_2 gem_t_grams1_3; 
    gem_t_grams2_1 gem_t_grams2_2 gem_t_grams2_3; 
    gem_t_qr_1 gem_t_qr_2 gem_t_qr_3];
tabel  = array2table(matrix, VariableNames=["A1" "A2" "A3"], ...
    RowNames=["Symmetrisch" "Niet Nul Elementen" "Dichteheid niet-nul elementen" "Diagonaal" ...
    "Bovendriehoeksmatrix" "Benedendriekhoeksmatrix" "Positief Definiet"...
    "Grootte" "Conditiegetal" "Relatieve Fout van inverteren" "Relatieve Fout van LU-ontbinding" ...
    "Relatieve Fout van LU-ontbinding met optimale pivotering" "Relatieve Fout van grams1" ...
    "Relatieve Fout van grams2" "Relatieve Fout van qr" "Gemiddelde tijd van inverteren" ...
    "Gemiddelde tijd van LU-ontbinding" "Gemiddelde tijd van LU-ontbinding met optimale pivotering" "Gemiddelde tijd van grams1" ...
    "Gemiddelde tijd van grams2" "Gemiddelde tijd van qr"]);
disp(tabel);