%% This program is for the dual functional waveform design
%% 2023/10/26
%% By Fuwang Dong


clear;
close all
clc;

Sub_Functions
pa  =  parameter;

SNR_s                    =  -20:5:50;
D_SW                     =  zeros(1,length(SNR_s));
D_DF_Normal              =  zeros(1,length(SNR_s));
D_DF_Aligned             =  zeros(1,length(SNR_s));
D_DF_Taylor              =  zeros(1,length(SNR_s));


for snr = 1:length(SNR_s)

    pa.sigma_s                  =  pa.T*pa.Pt*10^(-SNR_s(snr)/10);
    pa.gain_hs                  =  pa.T/pa.sigma_s*pa.H_s;
    

    %% The Separated SnC Wavefor Design  %分离式波形设计
    search_grid                 =  10;
    [p_opt,~,~,Dsc_opt]         =  Exhau_Search_Various(search_grid,pa);
    D_SW(snr)                   =  Dsc_opt;

    %% The Aligned scenario (no subspace tradeoff)  % 子空间完全对其，不需要子空间tradeoff的情况 
    L2                          =  3;
    [~,D_DFA,alpha2]            =  MI_Max(L2,pa);
    D_DF_Aligned(snr)           =  D_DFA;

    %% The Normal algorithm      % 矩阵优化，同时要考虑子空间tradeoff
    [~,D_DF_N]                  =  MI_Max_Matrix(pa);
    D_DF_Normal(snr)            =  D_DF_N;

end
plot(SNR_s,D_SW,'r')
hold on
plot(SNR_s,D_DF_Normal,'m')
plot(SNR_s,D_DF_Aligned,'b')

% filename = strcat('CompareSNRc',num2str(pa.SNR_c),'.mat');
% save (filename)































