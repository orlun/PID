function [Kr]=regP(Gba,pd)
% DESIGN PROPORTIONAL CONTROLLER 
% compute the P controller for the dominant poles located at pd
[zz,pp,kk]=zpkdata(Gba,'v'); % returns zeros, poles, and gain
% compute the gain of the root-locus applying module criterion
Kl=1 ;
for ii=1:length(pp)
    disp(['polo = ',num2str(pp(ii))]);
    distancia= abs(pd-pp(ii))
    Kl=Kl* distancia;
end
for ii=1:length(zz)
    disp(['cero = ',num2str(zz(ii))]);
    distancia = abs(pd-zz(ii))
    Kl=Kl/ distancia;
end
% compute the gain of the controller
Kr=Kl/kk;


    