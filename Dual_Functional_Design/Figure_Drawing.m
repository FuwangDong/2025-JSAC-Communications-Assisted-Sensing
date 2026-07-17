%%  This is a drawing program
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

%%   SsideVarious

% load 'SsideVariousSNRc0.mat'
% 
% t1=plot(SNR_s,D_MI11/pa.N_t,'LineWidth',1.2,'LineStyle',styleset(1),'Marker',markerset(3),'Color', colorset_rgb(4,:));
% hold on
% t2=plot(SNR_s,D_MI21/pa.N_t,'LineWidth',1.2,'LineStyle',styleset(1),'Marker',markerset(4),'Color', colorset_rgb(1,:));
% t3=plot(SNR_s,D_MGD/pa.N_t,'LineWidth',1.2,'LineStyle',styleset(1),'Marker',markerset(7),'Color', colorset_rgb(2,:));
% grid on
% 
% load 'SsideVariousSNRc10.mat'
% plot(SNR_s,D_MI11/pa.N_t,'LineWidth',1.2,'LineStyle',styleset(2),'Marker',markerset(3),'Color', colorset_rgb(4,:))
% hold on
% plot(SNR_s,D_MI21/pa.N_t,'LineWidth',1.2,'LineStyle',styleset(2),'Marker',markerset(4),'Color', colorset_rgb(1,:))
% plot(SNR_s,D_MGD/pa.N_t,'LineWidth',1.2,'LineStyle',styleset(2),'Marker',markerset(7),'Color', colorset_rgb(2,:))
% grid on
% 
% load 'SsideVariousSNRc20.mat'
% plot(SNR_s,D_MI11/pa.N_t,'LineWidth',1.2,'LineStyle',styleset(3),'Marker',markerset(3),'Color', colorset_rgb(4,:))
% hold on
% plot(SNR_s,D_MI21/pa.N_t,'LineWidth',1.2,'LineStyle',styleset(3),'Marker',markerset(4),'Color', colorset_rgb(1,:))
% plot(SNR_s,D_MGD/pa.N_t,'LineWidth',1.2,'LineStyle',styleset(3),'Marker',markerset(7),'Color', colorset_rgb(2,:))
% grid on
% 
% xlabel('SNR for Sensing Channel (dB)')
% ylabel('Average Distortion at the User')
% legend([t1,t2,t3],'Heuristic MI Maximization Algorithm (L=3)', 'Heuristic MI Maximization Algorithm (L=11)', 'Modified Gradient Projection Algorithm')
% 
% saveas(gcf,'D:\figure\JSAC_CAS\Dual_functional_SNR','fig')
% saveas(gcf,'D:\figure\JSAC_CAS\Dual_functional_SNR','epsc2')


%%   SsideVarious
load 'HeuristicSNRc10.mat'
% 
% t1=plot(SNR_s,D_MI11/pa.N_t,'LineWidth',1.2,'LineStyle',styleset(1),'Marker',markerset(3),'Color', colorset_rgb(4,:));
% hold on
% t2=plot(SNR_s,D_MI21/pa.N_t,'LineWidth',1.2,'LineStyle',styleset(1),'Marker',markerset(4),'Color', colorset_rgb(1,:));
% t3=plot(SNR_s,D_MGD/pa.N_t,'LineWidth',1.2,'LineStyle',styleset(1),'Marker',markerset(7),'Color', colorset_rgb(2,:));
% grid on
% xlabel('SNR for Sensing Channel (dB)')
% ylabel('Average Distortion at the User')
% % ylim([38,45])
% legend([t1,t2,t3],'Heuristic MI Maximization Algorithm (L=3)', 'Heuristic MI Maximization Algorithm (L=11)', 'Modified Gradient Projection Algorithm')
% 
% axes('position',[0.2,0.2,0.5,0.5]);
% 
% scatter(SNR_s,Factor_MI1,[],colorset_rgb(4,:),markerset(3));
% hold on
% scatter(SNR_s,Factor_MI2,[],colorset_rgb(1,:),markerset(4));
% grid on
% legend('L=3','L=11');
% ylim([0.45,1.01])
% ylabel('Weighted Factor (\alpha)')


% saveas(gcf,'D:\figure\JSAC_CAS\Dual_functional_WT_trade','fig')
% saveas(gcf,'D:\figure\JSAC_CAS\Dual_functional_WT_trade','epsc2')

%% Powe Allocation

figure(2)
xx    =  1:pa.N_t;
for i=1:length(SNR_s)
    %% Plot S_side Optimal
    subplot(length(SNR_s),3,3*i-2)
    b=bar(xx,p_MI_opt11(i,:));
    b.FaceColor = 'flat';
    b.CData = colorset_rgb(i,:);
    ylim([0,1])
    grid on
    %% Plot C_side Optimal
    subplot(length(SNR_s),3,3*i-1)
    b=bar(xx,p_MI_opt21(i,:));
    b.FaceColor = 'flat';
    b.CData = colorset_rgb(i,:);
    ylim([0,1])
    grid on

    %% Plot C_side Optimal
    subplot(length(SNR_s),3,3*i)
    b=bar(xx,p_MGD_opt(i,:));
    b.FaceColor = 'flat';
    b.CData = colorset_rgb(i,:);
    ylim([0,1])
    grid on
end

% saveas(gcf,'D:\figure\JSAC_CAS\Dual_functional_Powerallo','fig')
% saveas(gcf,'D:\figure\JSAC_CAS\Dual_functional_Powerallo','epsc2')



















