function Ti = Tinv2(T)

% Esta función recibe un
% angulo(rad) y una
% traslación y devuelve el punto inicial al marco inicial antes de haber
% hecho la rotación

R = T(1:2,1:2);
t = T(1:2,3);

Ti = [R' -R'*t ; 0 0 1] ;

end
