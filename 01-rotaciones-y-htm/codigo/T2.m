function T = T2(theta, t)

% Esta función recibe un
% angulo(rad) y una
% traslación y devuelve una matriz de rotación y traslación
% t es una columna 2x1 y la salida de la función es 3x3

R = R2(theta) ;

T = [R t ; 0 0 1] ;

end
