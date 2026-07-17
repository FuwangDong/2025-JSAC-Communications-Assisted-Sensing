%%  This is the Modified Gradient Descent algorithm

function  [p_opt,D_sc_opt]  = MGD(Iteration,pa)

Sub_Functions
f_Maxobj          =  zeros(1,Iteration);     
p0                =  pa.Pt/pa.N_t*ones(pa.N_t,1);
f_temp            =  100;
f_p0              =  0;
iter              =  1;

while (iter<Iteration && abs(f_p0-f_temp)>1e-6)

    iter                  =  iter+1;
    f_temp                =  f_p0;
    [ss,xi,f_p0,~]        =  Fun.MaxObj(p0,pa);      % Compute the Objective with given p0
    f_Maxobj(iter)        =  f_p0;

%%  Compute the Gradient 

    df                    =  zeros(pa.N_t,1);
    dss                   =  (pa.T*pa.H_s.^2*pa.sigma_s)./(pa.sigma_s+pa.T*pa.H_s.*p0).^2;
    dg                    =  (1./ss.*dss-1/pa.M_s*pa.gain_hc./(pa.gain_hc.*p0+1));
    dxi                   =  dg*xi;    
    df0                   =  dss-dxi;
    for  i_source = 1:pa.N_t
        if  ss(i_source)>xi
            df(i_source) = df0(i_source);
        end
    end
    pk                =  p0+df; 
%%  Projection
    clear px
    cvx_begin quiet
        variables px(pa.N_t,1)
        minimize  (norm(px-pk)) 
        subject to
        ones(1,pa.N_t)*px == pa.Pt;
        px   >= 0;
    cvx_end
    
%% Find Stepsize by Armijo
    alpha        =  1;
    c1           =  1e-2;
    d_pro        =  px-p0;
    [~,~,f1,~]   =  Fun.MaxObj(p0+alpha*d_pro,pa);
    f2           =  f_p0+c1*alpha*df'*d_pro;

    while (f2-f1>1e-6)
        alpha        =  0.8*alpha;
        [~,~,f1,~]   =  Fun.MaxObj(p0+alpha*d_pro,pa);
        f2           =  f_p0+c1*alpha*df'*d_pro;
    end
    p1           =  p0+alpha*(px-p0);
    p0           =  p1;   
end
p_opt            =  p1;
D_sc_opt         =  Fun.Dsc(p1,pa);
end
