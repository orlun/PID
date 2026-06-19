function [Kr,Td]=regPD(Gba,pd)
% DESIGN DERIVATIVE CONTROLLER 
% compute the PD controller for the dominant poles located at pd
[zz,pp,kk]=zpkdata(Gba,'v'); % returns zeros, poles, and gain
% compute the angle to the dominant pole at pd applying argument criterion
bt=0 ;
for ii=1:length(pp)
    disp(['polo = ',num2str(pp(ii))]);
    angulo = angle(pd-pp(ii))
    bt=bt+angulo ;
end
for ii=1:length(zz)
     disp(['cero = ',num2str(zz(ii))]);
    angulo = angle(pd-zz(ii))
    bt=bt-angulo ;
end
% compute position of the zero
if bt<pi/2
    zd=(imag(pd)/tan(bt))-real(pd) ;
elseif bt>pi/2
    zd=(-imag(pd)/tan(pi-bt))-real(pd) ;
else
    zd=imag(pd) ;
end
% compute the derivative time-constant
Td=1/zd ;
% compute the new gain of the controller
Kr=regP(Gba*(1+Td*tf('s')),pd) ;   

    