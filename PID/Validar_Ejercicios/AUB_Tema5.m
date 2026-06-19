%--------------------------------------------------------------------------------------------------
% TEMA_T5.m
%--------------------------------------------------------------------------------------------------
% Signal Representation
clear all % Remove items from workspace, freeing up system memory
close % Remove picture
clc
clf
%
s=tf([1 0],[1]);
T=[0:0.001:10];
% --------------------------------------------------------------------------------------------------------
% Ejemplo 1: DISEÑO DE UN REGULADOR PROPORCIONAL 
% --------------------------------------------------------------------------------------------------------
disp('Ejemplo 1: DISEÑO DE UN REGULADOR PROPORCIONAL');
Gol=(10)/(s*(s+2)*(s+3))
pd=-0.697+0.697*i
% [K]=regP(Gol,pd)
% ---------------------------------------------------------------------------------------------
[zz,pp,kk]=zpkdata(Gol,'v'); % returns zeros, poles, and gain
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
K=Kl/kk;
disp('Poles of the open-loop system');
pole(Gol)
disp('Zeros of the open-loop system');
zero(Gol)
MT=((real(pd))^2+(imag(pd))^2)/((s-real(pd))^2+(imag(pd))^2)
MR=minreal(K*Gol/(1+(K*Gol)))
disp('Poles of the real closed-loop system');
pole(MR)
disp('Zeros of the real closed-loop system');
zero(MR)
figure(1);
plot(T,step(MT,T),'b-',T,step(MR,T),'r-'),axis([0 8 0 1.2]),grid
xlabel('Time (sec.)'),ylabel('Amplitude'),title('Diseño Regulador Proporcional'),legend('Sistema 2nd orden','Sistema 3er orden con polo en s= -3.6049')
% --------------------------------------------------------------------------------------------------------
% Ejemplo 2: DISEÑO DE UN REGULADOR PROPORCIONAL INTEGRAL
% --------------------------------------------------------------------------------------------------------
disp('Ejemplo 2: DISEÑO DE UN REGULADOR PROPORCIONAL INTEGRAL');
Gol=(4)/(s^2 +4*s+6)
pd=-2+3.9*i
[K]=regP(Gol,pd)
disp('Poles of the open-loop system');
pole(Gol)
disp('Zeros of the open-loop system');
zero(Gol)
MT=((real(pd))^2+(imag(pd))^2)/((s-real(pd))^2+(imag(pd))^2)*0.688 % 0.688=1-0.312 (error de posición)
disp('Poles of the theoretical system');
pole(MT)
disp('Zeros of the theoretical system');
zero(MT)
%---------------------------------------------------------------------
[Kr,Ti]=regPI10(Gol,pd)
GRI10=Kr*(1+(1/(Ti*s)))
MRI10=minreal(Gol*GRI10/(1+(Gol*GRI10)))
disp('Poles of the closed-loop system with Ti=10*Tsys');
pole(MRI10)
disp('Zeros of the closed-loop system with Ti=10*Tsys');
zero(MRI10)
%-------------------------------------------------------------------------
[Kr,Ti]=regPI5(Gol,pd)
GRI5=Kr*(1+(1/(Ti*s)))
MRI5=minreal(Gol*GRI5/(1+(Gol*GRI5)))
disp('Poles of the closed-loop system with Ti=5*Tsys');
pole(MRI5)
disp('Zeros of the closed-loop system with Ti=5*Tsys');
zero(MRI5)
%---------------------------------------------------------------------------
figure(2);
plot(T,step(MT,T),'b-',T,step(MRI10,T),'r-',T,step(MRI5,T),'g-'),axis([0 10 0 1.0]),grid
xlabel('Time (sec.)'),ylabel('Amplitude'),title('Diseño Regulador Proporcional Integral'),legend('Sistema 2nd orden','Sistema con Reg. Integal Ti=10*Tsis=5seg.','Sistema con Reg. Integal Ti=5*Tsis=2.5seg.')
% --------------------------------------------------------------------------------------------------------
% Ejemplo 3: DISEÑO DE UN REGULADOR PROPORCIONAL DERIVATIVO
% --------------------------------------------------------------------------------------------------------
disp('Ejemplo 3: DISEÑO DE UN REGULADOR PROPORCIONAL DERIVATIVO');
Gol=(50)/(s*(s+1)*(s+5))
te=2.54 % Settling time 2.54 seconds
tp=0; % It is not considered
sb=0.2; % Equivalent to 20%
[rr,ii]=ed2ri(te,tp,sb);
pd=rr+ii*i % pd=-1.57+3.12*i
[Kr,Td]=regPD(Gol,pd)
disp('Poles of the open-loop system');
pole(Gol)
disp('Zeros of the open-loop system');
zero(Gol)
MT=((real(pd))^2+(imag(pd))^2)/((s-real(pd))^2+(imag(pd))^2)
disp('Poles of the theoretical closed-loop system');
pole(MT)
disp('Zeros of the theoretical closed-loop system');
zero(MT)
%---------------------------------------------------------------------
GRD=Kr*(1+(Td*s))
MR=minreal(Gol*GRD/(1+(Gol*GRD)))
disp('Poles of the real closed-loop system');
pole(MR)
disp('Zeros of the real closed-loop system');
zero(MR)
figure(3);
plot(T,step(MT,T),'b-',T,step(MR,T),'r-'),axis([0 5 0 1.5]),grid
xlabel('Time (sec.)'),ylabel('Amplitude'),title('Diseño Regulador Proporcional Derivativo'),legend('Sistema 2nd orden','Sistema con polo en s = -2.86 y cero en s= -2.15')
% --------------------------------------------------------------------------------------------------------
% Ejemplo 4: DISEÑO DE UN REGULADOR PROPORCIONAL INTEGRAL DERIVATIVO
% --------------------------------------------------------------------------------------------------------
disp('Ejemplo 4: DISEÑO DE UN REGULADOR PROPORCIONAL INTEGRAL DERIVATIVO');
Gol=(2*(s+1.5))/((s+1)*(s+2)*(s+3))
te=1 % Settling time 1 seconds
tp=0; % It is not considered
etsi=0.866;
sb=exp(-(etsi*pi)/sqrt(1-etsi^2)) % Equivalent to 0.43%
[rr,ii]=ed2ri(te,tp,sb)
pd=rr+ii*i % pd=-4+2.31*i
disp('Poles of the open-loop system');
pole(Gol)
disp('Zeros of the open-loop system');
zero(Gol)
MT=((real(pd))^2+(imag(pd))^2)/((s-real(pd))^2+(imag(pd))^2)*0.81 % 0.81=1-0.19 (error de posición)
disp('Poles of the theoretical closed-loop system');
pole(MT)
disp('Zeros of the theoretical closed-loop system');
zero(MT)
%---------------------------------------------------------------------
[Kr,Td]=regPD(Gol,pd)
GR=Kr*(1+(Td*s))
MRD=minreal(Gol*GR/(1+(Gol*GR)))
disp('Poles of the closed-loop system');
pole(MRD)
disp('Zeros of the closed-loop system');
zero(MRD)
%---------------------------------------------------------------------
[Kr,Ti,Td]=regPID10(Gol,pd)
GR=Kr*(1+(1/(Ti*s))+(Td*s))
MR=minreal(Gol*GR/(1+(Gol*GR)))
disp('Poles of the real closed-loop system');
pole(MR)
disp('Zeros of the real closed-loop system');
zero(MR)
figure(4);
plot(T,step(MT,T),'b-',T,step(MRD,T),'r-',T,step(MR,T),'g-'),axis([0 5 0 1.2]),grid
xlabel('Time (sec.)'),ylabel('Amplitude'),title('Diseño Regulador Proporcional Integral Derivativo'),legend('Sistema 2nd orden','Sistema con Reg. PD', 'Sistema con Reg. PID')% --------------------------------------------------------------------------------------------------------