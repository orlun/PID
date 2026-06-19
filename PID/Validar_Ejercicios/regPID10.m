function [Kr,Ti,Td]=regPID10(Gba,pd)
% DESIGN PROPORTIONAL, INTEGRAL AND DERIVATIVE CONTROLLER 
Ti=-10/real(pd) ;
[Kr,Td]=regPD(Gba,pd) ;
%
K=1+Td/Ti ;
Kr=Kr*K ; 
Td=Td/K ; 
Ti=Ti*K



    