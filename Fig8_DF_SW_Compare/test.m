

SNR_s              =  0;
pa.sigma_s         =  pa.T*pa.Pt*10^(-SNR_s(1)/10);
pa.gain_hs         =  pa.T/pa.sigma_s*pa.H_s;

cvx_begin quiet
        variables p(pa.N_t,1)
        maximize  (sum_log(pa.gain_hs.*p+1))  
        subject to
        ones(1,pa.N_t)*p <= pa.Pt;
        p  >= 0;
 cvx_end
Cap            =  sum(log2(p.*pa.gain_hc+1)); 
Ds             =  (pa.sigma_s*pa.H_s)./(pa.sigma_s+pa.T*pa.H_s.*p);
Ds_v           =  pa.M_s*sum(Ds);
BS             =  pa.H_s-Ds;
[Dc,xi,~]      =  Reverse_water_fill(Cap/pa.M_s,BS);
D_sc           =  Ds_v+pa.M_s*Dc;



cvx_solver mosek
cvx_begin %quiet
    variable  RXX(pa.N_t,pa.N_t) complex hermitian semidefinite  
    maximize  (log_det(1/pa.sigma_s*pa.MatrixHs*RXX+eye(pa.N_t))) 
    subject to
    trace(RXX) <= pa.T*pa.Pt;
cvx_end
C_opt              =  abs(log2(det(1/pa.sigma_c*pa.MatrixHc*RXX+eye(pa.N_t))));
D_s_M              =  pa.M_s*trace(inv(1/pa.sigma_s*RXX+inv(pa.MatrixHs)));
X                  =  RXX^(1/2);
R_y                =  (X'*pa.MatrixHs*X+pa.sigma_s*eye(pa.N_t));
R_hs_trans         =  pa.MatrixHs*X'*inv(R_y)*X*pa.MatrixHs';
[~,SS]             =  eig(R_hs_trans);
source_var         =  abs(sort(diag(SS),'descend'));
[D_c,~,~]          =  Reverse_water_fill( C_opt/pa.M_s,source_var);
D_sc_matr          =  D_s_M+pa.M_s*D_c;


p1                 =  flipud(eig(RXX));
lamda_hs           =  flipud(eig(pa.MatrixHs));
Bss                =  (p1.*lamda_hs.^2)./(p1.*lamda_hs+pa.sigma_s)
[D_c,~,~]          =  Reverse_water_fill( C_opt/pa.M_s,Bss);
D_sc_matr          =  D_s_M+pa.M_s*D_c;












