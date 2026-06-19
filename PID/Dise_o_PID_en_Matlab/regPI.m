function [Kr,Ti]=regPI(Gba,pd)
% DESIGN INTEGRAL CONTROLLER 
% compute the P controller for the dominant poles located at pd
Ti=-10/real(pd) ;
Kr=regP(Gba,pd) ;   

    