function [rr,ii]=ed2ri(te,tp,sb)
% Conversion from dynamic specifications to complex poles
if te~=0 && tp~=0 % with te & tp
    rr=-4/te ; ii=pi/tp ;
elseif te~=0 && tp==0 % with te & sb
    rr=-4/te ; ii=pi*rr/log(sb) ;
elseif te==0 && tp~=0 % with tp & sb
    ii=pi/tp ; rr=log(sb)/tp ;
end
