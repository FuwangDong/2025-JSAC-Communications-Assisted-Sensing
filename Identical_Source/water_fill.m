function [Capacity,PowerAllo]=water_fill(Power_total,Gain)

Gain=Gain+eps;    %防止有过小的奇异值
NA=length(Gain);  %信道数量
H=Gain;     %公式中有噪声，这里噪声不是dB形式，需要转化
PowerAllo=(Power_total+sum(1./H))/NA-1./H;  %拉格朗日法的能量分配，但是会出现负值
while(length(find(PowerAllo<0))>0)     %如果出现能量小于0的情况
    Index_N=find(PowerAllo<=0);       %找到功率分配小于等于0的位置
    Index_P=find(PowerAllo>0);        %找到功率分配大于0的位置
    PowerAllo(Index_N)=0;             %将能量分配小于0部分取0
    Gain_A=Gain(Index_P);             %找出可以分配能量的信道的增益
    MP=length(Index_P);               %可以分配能量的信道数
    HT=Gain_A;
    PowerAllo_T=(Power_total+sum(1./HT))/MP-1./HT;
    PowerAllo(Index_P)=PowerAllo_T;    %重新分配能量
end
%  PowerAllo=PowerAllo.';
 Capacity=sum(log2(1+PowerAllo.*H));   %计算注水算法后的传输效率
