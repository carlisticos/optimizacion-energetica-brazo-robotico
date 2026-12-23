function R = Ry(theta)
% Matriz de rotación 3x3 alrededor del eje y.
% theta en radianes.

R = [cos(theta) 0 sin(theta); 0 1 0; -sin(theta) 0 cos(theta)];
end

