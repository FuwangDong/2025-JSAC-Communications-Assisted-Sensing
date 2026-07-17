%%  This is the Heuristic MI maximization algorithm

function  [p_opt,D_sc_opt,alpha]  = MI_Max(L,pa)

Sub_Functions;
WeightFactor    =  linspace(0,pa.Pt,L);
f_MI            =  zeros(1,L);
P_MI            =  zeros(pa.N_t,L);

for ss  =  1:L
    W_ss  =  WeightFactor(ss);  
    clear p
    cvx_begin quiet
        variables p(pa.N_t,1)
        maximize  (sum_log((pa.gain_hs.*p+1))*W_ss+(1-W_ss)*sum_log(pa.gain_hc.*p+1))  
        subject to
        ones(1,pa.N_t)*p <= pa.Pt;
        p  >= 0;
    cvx_end
    [f,Ds,Dc,~,~]   =  Fun.Dsc(p,pa);
    f_MI(ss)      =  f;
    P_MI(:,ss)    =  p;
end

[D_sc_opt,Index]  =  min(f_MI);
p_opt             =  P_MI(:,Index);
alpha             =  WeightFactor(Index);

end
