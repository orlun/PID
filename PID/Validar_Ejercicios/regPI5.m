function [Kr,Ti]=regPI5(Gba,pd)
% DESIGN INTEGRAL CONTROLLER 
% compute the P controller for the dominant poles located at pd
Ti=-5/real(pd) ;
Kr=regP(Gba,pd) ;   

    