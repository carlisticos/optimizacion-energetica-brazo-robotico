function R = Rz(theta)
% Matriz de rotación 3x3 alrededor del eje z.
% theta en radianes.

R = [cos(theta) -sin(theta) 0; sin(theta) cos(theta) 0; 0 0 1];
end