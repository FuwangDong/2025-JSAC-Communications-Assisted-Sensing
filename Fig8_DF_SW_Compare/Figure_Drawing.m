%%  This is a drawing program for the comparison of SW and DF
clear
clc
close all

colorset_str = {'#0072BD';'#D95319';'#EDB120';'#7E2F8E';'#77AC30';'#A2142F'};
colorset_rgb =  zeros(length(colorset_str),3);
for nn  =  1:length(colorset_str)
    colorset_rgb(nn,:) = Str2Matlabcolor(colorset_str{nn});
end

styleset  = ["-","--","-."];
markerset = ["none","+","o","*","s","d","<",">","p","h"];

%%  
load 'CompareSNRc0.mat'
t1=plot(SNR_s,D_SW/pa.N_t,'LineWidth',1.2,'LineStyle',styleset(1),'Marker',markerset(3),'Color', colorset_rgb(4,:));
hold on
t2=plot(SNR_s,D_DF_Normal/pa.N_t,'LineWidth',1.2,'LineStyle',styleset(1),'Marker',markerset(4),'Color', colorset_rgb(1,:));
t3=plot(SNR_s,D_DF_Aligned/pa.N_t,'LineWidth',1.2,'LineStyle',styleset(1),'Marker',markerset(7),'Color', colorset_rgb(2,:));
grid on

load 'CompareSNRc10.mat'
plot(SNR_s,D_SW/pa.N_t,'LineWidth',1.2,'LineStyle',styleset(2),'Marker',markerset(3),'Color', colorset_rgb(4,:));
hold on
plot(SNR_s,D_DF_Normal/pa.N_t,'LineWidth',1.2,'LineStyle',styleset(2),'Marker',markerset(4),'Color', colorset_rgb(1,:));
plot(SNR_s,D_DF_Aligned/pa.N_t,'LineWidth',1.2,'LineStyle',styleset(2),'Marker',markerset(7),'Color', colorset_rgb(2,:));
grid on

load 'CompareSNRc30.mat'
plot(SNR_s,D_SW/pa.N_t,'LineWidth',1.2,'LineStyle',styleset(3),'Marker',markerset(3),'Color', colorset_rgb(4,:));
hold on
plot(SNR_s,D_DF_Normal/pa.N_t,'LineWidth',1.2,'LineStyle',styleset(3),'Marker',markerset(4),'Color', colorset_rgb(1,:));
plot(SNR_s,D_DF_Aligned/pa.N_t,'LineWidth',1.2,'LineStyle',styleset(3),'Marker',markerset(7),'Color', colorset_rgb(2,:));
grid on

legend([t1,t2,t3],'Separated Scheme', 'Dual-Functional Scheme', 'S&C Subspace Aligned')
xlabel('SNR for Sensing Channel (dB)')
ylabel('Average Distortion at the User')

















