%% 



function  [X_opt,D_sc_opt]  = MI_Max_Matrix(pa)


f_MI            =  zeros(1,2);
Collect_X       =  zeros(pa.N_t,pa.N_t,2);


cvx_solver mosek
cvx_begin quiet
    variable  RXX(pa.N_t,pa.N_t) complex hermitian semidefinite  
    maximize  (log_det(1/pa.sigma_c*pa.MatrixHc*RXX+eye(pa.N_t)))%+log_det(1/pa.sigma_s*pa.MatrixHs*RXX+eye(pa.N_t))) 
    subject to
    trace(RXX) <= pa.T*pa.Pt;
cvx_end

D_s                =  pa.M_s*trace(inv(1/pa.sigma_s*RXX+inv(pa.MatrixHs)));
C_opt              =  abs(log2(det(1/pa.sigma_c*pa.MatrixHc*RXX+eye(pa.N_t))));
X                  =  RXX^(1/2);
R_y                =  (X'*pa.MatrixHs*X+pa.sigma_s*eye(pa.N_t));
R_hs_trans         =  pa.MatrixHs*X'*inv(R_y)*X*pa.MatrixHs';
[~,SS]             =  eig(R_hs_trans);
source_var         =  abs(sort(diag(SS),'descend'));
[D_c,~,~]          =  Reverse_water_fill(C_opt/pa.M_s,source_var);
f_MI(1)            =  D_s+pa.M_s*D_c;
Collect_X(:,:,1)   =  RXX;

clear RXX
cvx_solver mosek
cvx_begin quiet
    variable  RXX(pa.N_t,pa.N_t) complex hermitian semidefinite  
    maximize  (log_det(1/pa.sigma_s*pa.MatrixHs*RXX+eye(pa.N_t))) 
    subject to
    trace(RXX) <= pa.T*pa.Pt;
cvx_end

D_s                =  pa.M_s*trace(inv(1/pa.sigma_s*RXX+inv(pa.MatrixHs)));
C_opt              =  abs(log2(det(1/pa.sigma_c*pa.MatrixHc*RXX+eye(pa.N_t))));
X                  =  RXX^(1/2);
R_y                =  (X*pa.MatrixHs*X+pa.sigma_s*eye(pa.N_t));
R_hs_trans         =  pa.MatrixHs*X*pinv(R_y)*X*pa.MatrixHs';
[~,SS]             =  eig(R_hs_trans);
source_var         =  sort(diag(SS),'descend');
[D_c,~,~]          =  Reverse_water_fill(C_opt/pa.M_s,source_var);
f_MI(2)            =  D_s+pa.M_s*D_c;
Collect_X(:,:,2)   =  RXX;


[D_sc_opt,Index]      =  min(f_MI);
X_opt                 =  Collect_X(:,:,Index);

end







