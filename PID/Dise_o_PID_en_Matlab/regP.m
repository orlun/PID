function [Kr]=regP(Gba,pd)
% DESIGN PROPORTIONAL CONTROLLER 
% compute the P controller for the dominant poles located at pd
[zz,pp,kk]=zpkdata(Gba,'v'); % returns zeros, poles, and gain
% compute the gain of the root-locus applying module criterion
Kl=1 ;
for ii=1:length(pp)
    Kl=Kl*abs(pd-pp(ii));
end
for ii=1:length(zz)
    Kl=Kl/abs(pd-zz(ii));
end
% compute the gain of the controller
Kr=Kl/kk;


    