s=tf('s');

%% EJERCICIO 2 %
disturbance = 1;
tiempo = 10;
s = tf('s');

% Definición de las funciones de transferencia
G1 = 0.1/((s+0.5)*(s-0.1))
GPD = 232.5*(s+4.21);  
F=0.88/(s);

% Definición de constantes
R = 1;
timeD = tiempo/2;
T = 0.01;

M=(G1*F)/(1+(GPID*G1))


%%
sim('x2GDL.slx')
%%

figure
plot(out.t,out.r,'k--','LineWidth',1)
hold on
plot(out.t,out.vc,'b','LineWidth',2)
ylabel('y(t)');
grid on

figure
plot(out.t,out.u,'r','LineWidth',1)
ylabel('u(t)')