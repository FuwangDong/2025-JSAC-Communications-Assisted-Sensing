function [Distortion,water_line,nn]=Reverse_water_fill(Capacity,Gain)

Gain      =  sort(Gain,'descend');
N         =  length(Gain);
temp_act  =  1;

for nn=1:N
    temp_act       =  temp_act*Gain(nn);
    water_line     =  (2^(-Capacity)*temp_act)^(1/nn);
    if  nn==N
        break;
    elseif  water_line > Gain(nn+1)
        break;
    end
end

Distortion = nn*water_line+sum(Gain(nn+1:N));

