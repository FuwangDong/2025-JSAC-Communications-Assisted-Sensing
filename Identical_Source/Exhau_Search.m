%%  This is the Exhausitive Searching Method for Separated Waveform Design
%%  By Fuwang Dong
%%  2023/10/25

function  [Ps_opt,D_sc_opt]  = Exhau_Search(Grid_num,sigma_c,pa)

gain_hc        =  pa.T/sigma_c*pa.lambda_hc;

%% Initialize
f0           =  0;
f1           =  1;
p_min        =  0;
p_max        =  pa.Pt;

%% Begin grid search

while  (abs(f1-f0)>1e-6)
    p_index        =  linspace(p_min,p_max,Grid_num);
    D_sc_store     =  zeros(1,Grid_num);

    for nn  =  1:Grid_num        
        % Sensing Side
        p_s                 =  p_index(nn);                     % power allocated for sensing
        p_sopt              =  p_s/pa.N_t*ones(pa.N_t,1);       % optimal sensing design
        MMSE                =  pa.M_s*pa.N_t*pa.sigma_s*pa.sigma_eta/(pa.sigma_s+pa.T*pa.sigma_eta*p_sopt(1));       % optimal MMSE
        xi_trans            =  pa.sigma_eta-pa.sigma_s*pa.sigma_eta/(pa.sigma_s+pa.T*pa.sigma_eta*p_sopt(1)); % source distribution
        
        % Communication Side
        p_c                 =  pa.Pt-p_s;
        [Cap,~]             =  water_fill(p_c,gain_hc);
        D_c                 =  pa.M_s*pa.N_t*2^(-Cap/(pa.N_t*pa.M_s))*xi_trans;
        D_sc_store(nn)      =  MMSE+D_c;  
    end

    [~,opt_index]           =  min(D_sc_store);

    if opt_index == 1 || opt_index == Grid_num
        f1     =  D_sc_store(opt_index);
        break;
    else
        p_min  =  p_index(opt_index-1);
        p_max  =  p_index(opt_index+1);
    end
    f0         =  f1;
    f1         =  D_sc_store(opt_index);    
end
D_sc_opt       =  f1;
Ps_opt         =  p_index(opt_index);

end
















%%  Test for the optimal solution for sensing-only, i.e, average allocation
% cvx_solver sedumi
% cvx_begin
% variables p(pa.N_t,1)
% expressions t 
%     for nn=1:pa.N_t
%          t=t+pa.sigma_s*pa.sigma_eta*inv_pos(pa.sigma_s+pa.T*pa.sigma_eta*p(nn));  %雷达QoS目标函数
%     end
%     minimize (t) 
%     subject to
%     ones(1,pa.N_t)*p <= pa.Pt;
% cvx_end




