%% 此函数用来定义参数
function pa = parameter
%% System Parameters
pa.N_t          =  10;                    %number of Tx
pa.M_s          =  5;                     %number of Rx for sensing
pa.M_c          =  5;                     %number of Rx for Com
pa.T            =  100;                   %number of symbols
pa.SNR_s        =  20;                    %SNR for Sensing
% pa.SNR_c        =  0;                     %SNR for Com.
pa.Pt           =  1;                     %Power
pa.sigma_s      =  pa.T*pa.Pt*10^(-pa.SNR_s/10); 
% pa.sigma_c      =  pa.T*pa.Pt*10^(-pa.SNR_c/10);
pa.sigma_eta    =  0.1;                 %covariance for h
pa.H_s          =  pa.sigma_eta*ones(pa.N_t,1);
% pa.H_s          =  [0.2,0.2]';
% pa.gain_hs      =  pa.T/pa.sigma_s*pa.H_s;
% theta           =  linspace(0,45,pa.N_t);
% At              =  1/sqrt(pa.N_t)*exp(1j*2*pi*(0:pa.N_t-1)'*sind(theta));
% pa.R_Hs         =  At*At';
rng(2)
pa.H_c          =  1/sqrt(2)*(randn(pa.M_c,pa.N_t)+1j*randn(pa.M_c,pa.N_t)); 
lambda_h        =  eig(pa.H_c'*pa.H_c);
pa.lambda_hc    =  flipud(abs(lambda_h));
% pa.gain_hc      =  pa.T/pa.sigma_c*pa.lambda_hc;                               % equivalent channel gain for Com.
end