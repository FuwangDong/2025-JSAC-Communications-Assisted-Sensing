%% 此函数用来定义参数
function pa = parameter
%% System Parameters
pa.N_t          =  10;                    %number of Tx
pa.M_s          =  5;                     %number of Rx for sensing
pa.M_c          =  5;                     %number of Rx for Com
pa.T            =  100;                   %number of symbols
% pa.SNR_s        =  10;                    %SNR for Sensing
pa.SNR_c        =  20;                    %SNR for Com.
pa.Pt           =  1;                     %Power
% pa.sigma_s      =  pa.T*pa.Pt*10^(-pa.SNR_s/10); 
pa.sigma_c      =  pa.T*pa.Pt*10^(-pa.SNR_c/10);
rng(1)
theta           =  sort(rand(1,pa.N_t)*90);
At              =  1/sqrt(pa.N_t)*exp(1j*2*pi*(0:pa.N_t-1)'*sind(theta));
pa.MatrixHs     =  At*At';
H_s             =  eig(pa.MatrixHs);
pa.H_s          =  flipud(abs(H_s));
% pa.gain_hs      =  pa.T/pa.sigma_s*pa.H_s; 

rng(2)
pa.H_c          =  1/sqrt(2)*(randn(pa.M_c,pa.N_t)+1j*randn(pa.M_c,pa.N_t)); 
pa.MatrixHc     =  pa.H_c'*pa.H_c;
lambda_h        =  eig(pa.MatrixHc);
pa.lambda_hc    =  flipud(abs(lambda_h));
pa.gain_hc      =  pa.T/pa.sigma_c*pa.lambda_hc;                             
end