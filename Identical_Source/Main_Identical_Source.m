%% The Separated Waveform Design with Identical Sensing Source
%% By Fuwang Dong   2023/10/25

clear
close all
clc;

pa              =  parameter;
grid_num        =  51;
SNR_c           =  0:5:20;
Distortion_sc   =  zeros(length(SNR_c),grid_num);
Solution_opt    =  zeros(2,length(SNR_c));

for snr  =  1:length(SNR_c)

    sigma_c         =  pa.T*pa.Pt*10^(-SNR_c(snr)/10);
    gain_hc         =  pa.T/sigma_c*pa.lambda_hc;
    p_min           =  0;
    p_max           =  pa.Pt;
    p_index         =  linspace(p_min,p_max,grid_num);

%%   Draw the total curve
    for nn  =  1:grid_num       
        % Sensing Side
        p_s              =  p_index(nn);                     % power allocated for sensing
        p_sopt           =  p_s/pa.N_t*ones(pa.N_t,1);       % optimal sensing design
        MMSE             =  pa.M_s*pa.N_t*pa.sigma_s*pa.sigma_eta/(pa.sigma_s+pa.T*pa.sigma_eta*p_sopt(1));       % optimal MMSE
        xi_trans         =  pa.sigma_eta-pa.sigma_s*pa.sigma_eta/(pa.sigma_s+pa.T*pa.sigma_eta*p_sopt(1)); % source distribution
        
        % Communication Side
        p_c                     =  pa.Pt-p_s;
        [Cap,p_copt]            =  water_fill(p_c,gain_hc);
        D_c                     =  pa.M_s*pa.N_t*2^(-Cap/(pa.N_t*pa.M_s))*xi_trans;
        Distortion_sc(snr,nn)   =  MMSE+D_c;   
    end
%%  Search the optimal solution
    search_grid                 =  10;
    [p_opt,Dsc_opt]             =  Exhau_Search(search_grid,sigma_c,pa);
    Solution_opt(:,snr)         =  [p_opt,Dsc_opt]';

end

save SeparatedWaveform_Identical.mat
