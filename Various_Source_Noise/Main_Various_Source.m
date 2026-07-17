%% The Separated Waveform Design with Identical Sensing Source
%% By Fuwang Dong   2023/10/25

clear
close all
clc;

pa              =  parameter;
grid_num        =  51;
SNR_s           =  0:5:20;
Distortion_sc   =  zeros(length(SNR_s),grid_num);
Solution_opt    =  zeros(2,length(SNR_s));
S_side_opt      =  zeros(pa.N_t,length(SNR_s));
C_side_opt      =  zeros(pa.N_t,length(SNR_s));

for snr  =  1:length(SNR_s)

    sigma_s         =  pa.T*pa.Pt*10^(-SNR_s(snr)/10);
    gain_hs         =  pa.T/sigma_s*pa.H_s;
    p_min           =  0;
    p_max           =  pa.Pt;
    p_index         =  linspace(p_min,p_max,grid_num);

%%   Draw the total curve
    for nn  =  1:grid_num       
        %%  Sensing Side
        p_s                    =  p_index(nn);                                                           % power allocated for sensing
        [~,p_sopt]             =  water_fill(p_s,gain_hs);                                            % optimal sensing design
        MMSE                   =  pa.M_s*sum(sigma_s*pa.H_s./(sigma_s+pa.T*pa.H_s.*p_sopt));       % optimal MMSE  
        s_trans                =  pa.H_s-sigma_s*pa.H_s./(sigma_s+pa.T*pa.H_s.*p_sopt);
        %%  Communication Side
        p_c                    =  pa.Pt-p_s;
        [Cap,p_copt]           =  water_fill(p_c,pa.gain_hc);
        %%  Reverse Water-filling
        [D_c,xi,~]             =  Reverse_water_fill(Cap/pa.M_s,s_trans);  
        Distortion_sc(snr,nn)  =  MMSE+pa.M_s*D_c;   
    end
%%  Search the optimal solution
    search_grid                     =  10;
    [p_opt,s_side,c_side,Dsc_opt]   =  Exhau_Search_Various(search_grid,sigma_s,pa);
    Solution_opt(:,snr)             =  [p_opt,Dsc_opt]';
    S_side_opt(:,snr)               =  s_side;
    C_side_opt(:,snr)               =  c_side;
end

save SeparatedWaveform_Various.mat
