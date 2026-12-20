load("data2.mat")

% structuur
symm1 = issymmetric(A1);     % symmetrisch?
nonzeroel1 = nnz(A1);        % #niet-nul elem?
sparse1 = nnz(A1)/numel(A1);      % sparse?
diag1 = isdiag(A1);          % diagonaal?
upper1 = istriu(A1);         % bovendriehoeks?
lower1 = istril(A1);         % benedendriehoeks?
[~, p] = chol(A1);
posdef1 = (p == 0);            % positief definiet?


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
%   inverse: solve_inv
tic
x_inv_1 = solve_inv(A1, b1);
t_inv_1 = toc;
re_inv_1 = norm(x_inv_1 - x1)/norm(x1);

tic
x_inv_2 = solve_inv(A2, b2);
t_inv_2 = toc;
re_inv_2 = norm(x_inv_2 - x2)/norm(x2);

tic
x_inv_3 = solve_inv(A3, b3);
t_inv_3 = toc;
re_inv_3 = norm(x_inv_3 - x3)/norm(x3);

%   LU-ontbinding
%       solve_lu
tic
x_LU_1 = solve_lu(A1, b1);
t_LU_1 = toc;
re_LU_1 = norm(x_LU_1 - x1)/norm(x1);

tic
x_LU_2 = solve_lu(A2, b2);
t_LU_2 = toc;
re_LU_2 = norm(x_LU_2 - x2)/norm(x2);

tic
x_LU_3 = solve_lu(A3, b3);
t_LU_3 = toc;
re_LU_3 = norm(x_LU_3 - x3)/norm(x3);

%       solve_lu_pivot
tic
x_LUpiv_1 = solve_lu_pivot(A1, b1);
t_LUpiv_1 = toc;
re_LUpiv_1 = norm(x_LUpiv_1 - x1)/norm(x1);

tic
x_LUpiv_2 = solve_lu_pivot(A2, b2);
t_LUpiv_2 = toc;
re_LUpiv_2 = norm(x_LUpiv_2 - x2)/norm(x2);

tic
x_LUpiv_3 = solve_lu_pivot(A3, b3);
t_LUpiv_3 = toc;
re_LUpiv_3 = norm(x_LUpiv_3 - x3)/norm(x3);

%   QR-ontbinding
%       solve_grams1
tic
x_grams1_1 = solve_grams1(A1, b1);
t_grams1_1 = toc;
re_grams1_1 = norm(x_grams1_1 - x1)/norm(x1);

tic
x_grams1_2 = solve_grams1(A2, b2);
t_grams1_2 = toc;
re_grams1_2 = norm(x_grams1_2 - x2)/norm(x2);

tic
x_grams1_3 = solve_grams1(A3, b3);
t_grams1_3 = toc;
re_grams1_3 = norm(x_grams1_3 - x3)/norm(x3);

%       solve_grams2
tic
x_grams2_1 = solve_grams2(A1, b1);
t_grams2_1 = toc;
re_grams2_1 = norm(x_grams2_1 - x1)/norm(x1);

tic
x_grams2_2 = solve_grams2(A2, b2);
t_grams2_2 = toc;
re_grams2_2 = norm(x_grams2_2 - x2)/norm(x2);

tic
x_grams2_3 = solve_grams2(A3, b3);
t_grams2_3 = toc;
re_grams2_3 = norm(x_grams2_3 - x3)/norm(x3);

%       solve_qr
tic
x_qr_1 = solve_qr(A1, b1);
t_qr_1 = toc;
re_qr_1 = norm(x_qr_1 - x1)/norm(x1);

tic
x_qr_2 = solve_qr(A2, b2);
t_qr_2 = toc;
re_qr_2 = norm(x_qr_2 - x2)/norm(x2);

tic
x_qr_3 = solve_qr(A3, b3);
t_qr_3 = toc;
re_qr_3 = norm(x_qr_3 - x3)/norm(x3);

% tabel
matrix = [symm1 symm2 symm3; 
    nonzeroel1 nonzeroel2 nonzeroel3;
    sparse1, sparse2, sparse3;
    diag1 diag2 diag3;
    upper1 upper2 upper3;
    lower1 lower2 lower3;
    posdef1 posdef2 posdef3;
    "50x50" "200x200" "100x100"; 
    cond1 cond2 cond3; 
    re_inv_1 re_inv_2 re_inv_3; 
    re_LU_1 re_LU_2 re_LU_3; 
    re_LUpiv_1 re_LUpiv_2 re_LUpiv_3; 
    re_grams1_1 re_grams1_2 re_grams1_3; 
    re_grams2_1 re_grams2_2 re_grams2_3; 
    re_qr_1 re_qr_2 re_qr_3; 
    t_inv_1 t_inv_2 t_inv_3; 
    t_LU_1 t_LU_2 t_LU_3; t_LUpiv_1 t_LUpiv_2 t_LUpiv_3; 
    t_grams1_1 t_grams1_2 t_grams1_3; 
    t_grams2_1 t_grams2_2 t_grams2_3; 
    t_qr_1 t_qr_2 t_qr_3];
table  = array2table(matrix, VariableNames=["A1" "A2" "A3"], ...
    RowNames=["Symmetrisch" "Niet Nul Elementen" "Dichteheid niet-nul elementen" "Diagonaal" ...
    "Bovendriehoeksmatrix" "Benedendriekhoeksmatrix" "Positief Definiet"...
    "Grootte" "Conditiegetal" "Relatieve Fout van inverteren" "Relatieve Fout van LU-ontbinding" ...
    "Relatieve Fout van LU-ontbinding met optimale pivotering" "Relatieve Fout van grams1" ...
    "Relatieve Fout van grams2" "Relatieve Fout van qr" "Tijd van inverteren" ...
    "Tijd van LU-ontbinding" "Tijd van LU-ontbinding met optimale pivotering" "Tijd van grams1" ...
    "Tijd van grams2" "Tijd van qr"]);
disp(table);