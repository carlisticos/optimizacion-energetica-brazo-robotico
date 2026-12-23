% test_R3.m  Pruebas de Rx, Ry, Rz
tol = 1e-12;
th  = 0.7;

% --- Rx ---
assert( norm(Rx(0) - eye(3)) < tol )                    % sin giro: identidad
assert( norm(Rx(th)' * Rx(th) - eye(3)) < tol )         % ortonormal
assert( abs(det(Rx(th)) - 1) < tol )                    % det = +1
assert( norm(Rx(th) * [1;0;0] - [1;0;0]) < tol )        % el eje x no se mueve
assert( norm(Rx(pi/2) - [1 0 0; 0 0 -1; 0 1 0]) < tol ) % tu matriz a mano

% --- Ry ---
% (tus 5 pruebas)

% --- Rz ---
% (tus 5 pruebas)

disp('Todo bien: Rx, Ry y Rz pasan las 15 pruebas')