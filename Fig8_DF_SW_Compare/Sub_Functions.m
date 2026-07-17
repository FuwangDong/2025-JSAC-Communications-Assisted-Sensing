%%  The expressions of intermediate variables

%% The Objective of the maximization function
Fun.MaxObj             =  @F_MaxObj;
Fun.Dsc                =  @F_ObjDsc; 

function  [ss, xi, Obj,K]  =  F_MaxObj(p,pa)
ss         =  (pa.T*pa.H_s.^2.*p)./(pa.sigma_s+pa.T*pa.H_s.*p);
Cap        =  sum(log2(pa.gain_hc.*p+1));                            % Source variance at BS
[~,xi,K]    =  Reverse_water_fill(Cap/pa.M_s,ss);   
% xi         =  2^((sum(log2(ss))-Cap/pa.M_s)/pa.N_t);
Obj        =  sum(ss-2^((sum(log2(ss))-Cap/pa.M_s)/pa.N_t));
end


%% The original Objective value
function  [f,Ds,Dc,xi,Cap]  = F_ObjDsc(p,pa)
Ds            =  (pa.sigma_s*pa.H_s)./(pa.sigma_s+pa.T*pa.H_s.*p); % Sensing Distortion
BS            =  pa.H_s-Ds;                                        % Source variance at BS
Cap           =  sum(log2(p.*pa.gain_hc+1));                       % Capacity of Com at sensing-optimal point
[~,xi,~]      =  Reverse_water_fill(Cap/pa.M_s,BS);                % Water Level with source variance BSs and output Rate v0                                                        
Dc            =  BS-max(BS-xi,0); 
f             =  pa.M_s*(sum(Ds)+sum(Dc));
end








