function Ti = Tinv3(T)

% Esta función recibe una matriz 4x4 y devuelve 
% el punto inicial al marco inicial antes de haber
% hecho la rotación

R = T(1:3,1:3);
t = T(1:3,4);

Ti = [R' -R'*t ; 0 0 0 1] ;

end
