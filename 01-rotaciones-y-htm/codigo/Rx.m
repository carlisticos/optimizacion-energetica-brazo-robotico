function R = Rx(theta)
% Matriz de rotación 3x3 alrededor del eje x.
% theta en radianes.

R = [1 0 0; 0 cos(theta) -sin(theta); 0 sin(theta) cos(theta)];

end
