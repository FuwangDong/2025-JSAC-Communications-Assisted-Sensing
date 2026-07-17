%%  This is a drawing program
% clc
% clear
% close all

load 'SeparatedWaveform_Various.mat'

colorset_str = {'#0072BD';'#D95319';'#EDB120';'#7E2F8E';'#77AC30';'#A2142F'};
colorset_rgb =  zeros(length(colorset_str),3);
for nn  =  1:length(colorset_str)
    colorset_rgb(nn,:) = Str2Matlabcolor(colorset_str{nn});
end
styleset = "-";
markerset = "none";

figure(1)

for i=1:length(SNR_s)
    plot(p_index,Distortion_sc(i,:)/pa.N_t,'LineWidth',1.2,'LineStyle',styleset,'Marker',markerset,'Color', colorset_rgb(i,:));
    hold on
    t1  =  plot(Solution_opt(1,i),Solution_opt(2,i)/pa.N_t,'p','markersize',12,'Color', colorset_rgb(i,:));
end

grid on
xlabel('Power Allocated for the S-side (P_s)')
ylabel('Average Distortion (Sensing QoS)')
legend(t1,'Optimal Solution');



