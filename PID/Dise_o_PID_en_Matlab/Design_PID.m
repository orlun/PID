%-------------------------------------------------------------------------
% Design_PID.m
%--------------------------------------------------------------------------
clear all % Remove items from workspace, freeing up system memory
close % Remove picture
clc
clf
%
s=tf([1 0],[1]);
T=[0:0.001:10];
% ------------ Definicón de las funciones de transferencia ---------------
G=2.5/(s^2+6*s+5)
H=8/(s+8)
Gol=minreal(G*H);
disp(['Poles of the origibal open-loop system']);
pole(Gol)
disp(['Zeros of the origibal open-loop system']);
zero(Gol)
rlocus(Gol), hold on
% ------------ Punto de diseño --------------------------------------------
te=1
sb=0.1
% tp=0;
% rr=-4/te ; ii=pi/tp ;  % con te y tp
rr=-4/te ; ii=pi*rr/log(sb) ; % con te y sb
% ii=pi/tp ; rr=log(sb)/tp ;  %  con tp y sb
pd=rr+ii*i
%--------------------------------------------------------------------------
% 
[zz,pp,kk]=zpkdata(Gol,'v'); % returns zeros, poles, and gain
% compute the angle to the dominant pole at pd applying argument criterion
bt=0 ;
for ii=1:length(pp)
    disp(['Angle from pole at  ',num2str(pp(ii))]);
    angulo=angle(pd-pp(ii));
    bt=bt+angulo;
    angulo*180/pi
end
for ii=1:length(zz)
    disp(['Angle from zero at  ',num2str(zz(ii))]);
    angulo=angle(pd-zz(ii));
    bt=bt-angulo ;
    angulo*180/pi
end
bt;
disp(['Angle from the zero of the PD']);
    bt*180/pi-180
% --------------- compute position of the zero ----------------------------
if bt>0.02
    if bt<pi/2
        zd=(imag(pd)/tan(bt))-real(pd) ;
    elseif bt>pi/2
        zd=(-imag(pd)/tan(pi-bt))-real(pd);
    else
        zd=imag(pd);
    end
    Zero=-zd
    % compute the derivative time-constant
    Td=1/zd
    % compute the new gain of the controller
    G=minreal(G*(1+(Td*s)));
    Gol=minreal(G*H);
    [zz,pp,kk]=zpkdata(Gol,'v'); % returns zeros, poles, and gain
end
Kl=1 ;
    for ii=1:length(pp)
     disp(['Distance from pole at  ',num2str(pp(ii))]);
     module=abs(pd-pp(ii))
        Kl=Kl*module;
    end
    for ii=1:length(zz)
        disp(['Distance from zero at   ',num2str(zz(ii))]);
        module=abs(pd-zz(ii))
        Kl=Kl/module;
    end
% compute the gain of the controller
Kr=Kl/kk
G=G*Kr;
Gol=minreal(G*H);
rlocus(Gol)
% Assuming that the integral action is necessary
Ti10=-10/real(pd)
Ti5=-5/real(pd)
G=minreal(G*(1+1/(s*Ti10)));
Gol=minreal(G*H);%
disp(['Open-loop poles assuming that the integral action is necessary']);
pole(Gol)
disp(['Open-loop zeros assuming that the integral action is necessary']);
zero(Gol)
rlocus(Gol)
% PID Pole/Zero Format assuming that the integral action is necessary
disp(['Gr(s)=Kr*(1+Td*s)*(1+(1/Ti*s))']);
Kr
Td
Ti10
% PID Industrial Format assuming that the integral action is necessary
disp(['Gr(s)=KrI*(1+TdI*s+1/TiI*s))']);
KrI=Kr*(1+Td/Ti10)
TdI=Td/(1+Td/Ti10)
Ti10I=Ti10*(1+Td/Ti10)
%
Gcl=minreal(G/(1+Gol));
disp(['Closed-loop poles assuming that the integral action is necessary']);
pole(Gcl)
disp(['Closed-loop poles assuming that the integral action is necessary']);
zero(Gcl)