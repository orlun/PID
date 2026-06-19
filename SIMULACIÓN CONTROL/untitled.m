s = tf('s');

% Definición de funciones de transferencia
g1 = 1 / (s * (s + 5));
pd = (12.65 * (s + 0.66)) / s;
pf = 8.217/ s;

% Funciones de lazo cerrado
m  = (pd * g1) / (1 + pd * g1);
m1 = (pf * g1) / (1 + pd * g1);

% Cálculo de polos
p = pole(m)

% Respuesta al escalón
figure;
step(m1)
grid on

