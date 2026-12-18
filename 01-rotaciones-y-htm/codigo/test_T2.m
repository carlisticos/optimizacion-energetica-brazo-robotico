% test_T2.m  Pruebas de la función T2 (matriz homogénea 2D)
tol = 1e-12;

% Prueba 1: theta = 0 y t = 0 da la identidad
T = T2(0, [0;0]);
assert( norm(T - eye(3)) < tol )

% Prueba 2: la última fila siempre es [0 0 1]
for th = [0 0.7 pi/2 -2]
    T = T2(th, [1;2]);
    assert( norm(T(3,:) - [0 0 1]) < tol )
end

% Prueba 3: el ejemplo conocido (90 grados, t=(2,1), punto (1,1) -> (1,2))
T = T2(pi/2, [2;1]);
p = T * [1;1;1];
assert( norm(p - [1;2;1]) < tol )

% Prueba 4: el origen de B cae exactamente en t
t = [3;-1];
T = T2(0.9, t);
p = T * [0;0;1];
assert( norm(p - [t;1]) < tol )

% Prueba 5: T2 da lo mismo que la fórmula base R*p + t
th = 0.7;
t  = [2;1];
pB = [1;1];
pA_homog = T2(th, t) * [pB;1];
pA_base  = R2(th) * pB + t;
assert( norm(pA_homog(1:2) - pA_base) < tol )

% Prueba 6: Tinv2 coincide con la inversa de MATLAB
T  = T2(0.7, [2;1]);
Ti = Tinv2(T);
assert( norm(Ti - inv(T)) < tol )

% Prueba 7: Tinv2(T) * T da la identidad
assert( norm(Ti * T - eye(3)) < tol )

disp('Todo bien: T2 y Tinv2 pasan las 7 pruebas')
disp('Todo bien: T2 pasa las 5 pruebas')