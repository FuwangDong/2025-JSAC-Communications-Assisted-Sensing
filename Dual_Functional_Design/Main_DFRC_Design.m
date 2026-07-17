%% This program is for the dual functional waveform design
%% 2023/10/26
%% By Fuwang Dong


clear;
close all
clc;

Sub_Functions
pa  =  parameter;

SNR_s                    =  3:1:7;
D_MI11                   =  zeros(1,length(SNR_s));
D_MI21                   =  zeros(1,length(SNR_s));
D_MGD                    =  zeros(1,length(SNR_s));
p_MI_opt11               =  zeros(length(SNR_s),pa.N_t);
p_MI_opt21               =  zeros(length(SNR_s),pa.N_t);
p_MGD_opt                =  zeros(length(SNR_s),pa.N_t);
Factor_MI1               =  zeros(1,length(SNR_s));
Factor_MI2               =  zeros(1,length(SNR_s));

for snr = 1:length(SNR_s)

    pa.sigma_s         =  pa.T*pa.Pt*10^(-SNR_s(snr)/10);
    pa.gain_hs         =  pa.T/pa.sigma_s*pa.H_s;

    %% The heuristic MI maximization algorithm
    L1                          =  3;
    [p1_MI11,D1_MI11,alpha1]    =  MI_Max(L1,pa);
    D_MI11(snr)                 =  D1_MI11;
    p_MI_opt11(snr,:)           =  p1_MI11;
    Factor_MI1(snr)             =  alpha1;

    %% The heuristic MI maximization algorithm L=21
    L2                          =  11;
    [p1_MI21,D1_MI21,alpha2]    =  MI_Max(L2,pa);
    D_MI21(snr)                 =  D1_MI21;
    p_MI_opt21(snr,:)           =  p1_MI21;
    Factor_MI2(snr)             =  alpha2;

    %%  The Modified Gradient Descent Method

    Iteration          =  300;
    [p1_MGD,D1_MGD]    =  MGD(Iteration,pa);
    D_MGD(snr)         =  D1_MGD;
    p_MGD_opt(snr,:)   =  p1_MGD;

end


filename = strcat('HeuristicSNRc',num2str(pa.SNR_c),'.mat');
save (filename)



P_Side_opt             =   zeros(length(SNR_s),pa.N_t);   
P_Cide_opt             =   zeros(length(SNR_s),pa.N_t); 

for ss  =  1:length(SNR_s)
    pa.sigma_s         =  pa.T*pa.Pt*10^(-SNR_s(snr)/10);
    pa.gain_hs         =  pa.T/pa.sigma_s*pa.H_s;
    %%    Optimal S-side Only
    W_ss               =  1;
    clear p
    cvx_begin quiet
        variables p(pa.N_t,1)
        maximize  (sum_log((pa.gain_hs.*p+1))*W_ss+(1-W_ss)*sum_log(pa.gain_hc.*p+1))  
        subject to
        ones(1,pa.N_t)*p <= pa.Pt;
        p  >= 0;
    cvx_end

    P_Side_opt(ss,:)   =  p;

 %%    Optimal C-side Only
    W_ss               =  0;
    clear p
    cvx_begin quiet
        variables p(pa.N_t,1)
        maximize  (sum_log((pa.gain_hs.*p+1))*W_ss+(1-W_ss)*sum_log(pa.gain_hc.*p+1))  
        subject to
        ones(1,pa.N_t)*p <= pa.Pt;
        p  >= 0;
    cvx_end

    P_Cide_opt(ss,:)   =  p;


end































