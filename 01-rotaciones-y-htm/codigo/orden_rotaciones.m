% orden_rotaciones.m
% 1.5 Composicion de rotaciones: el orden importa
% Giros de 90 grados con ejes fijos.
% v = hacia donde mira la pantalla del celular al inicio.

v   = [0; 0; 1];
ang = pi/2;                          % Rx y Ry reciben radianes

% Caso A: primero en x, luego en y
A       = Ry(ang) * Rx(ang) * v;
A_pasos = Ry(ang) * (Rx(ang) * v);   % paso a paso, como con el celular

% Caso B: primero en y, luego en x
B       = Rx(ang) * Ry(ang) * v;
B_pasos = Rx(ang) * (Ry(ang) * v);

% Resultados (round limpia los ceros tipo 6e-17)
disp('Caso A: [directo, paso a paso]')
disp(round([A, A_pasos]))

disp('Caso B: [directo, paso a paso]')
disp(round([B, B_pasos]))

