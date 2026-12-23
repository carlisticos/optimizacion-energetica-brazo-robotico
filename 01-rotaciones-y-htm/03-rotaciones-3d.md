# Rotaciones en 3D: Rx, Ry y Rz

**Fase:** 1 · **Referencia:** Corke 2.2 y 2.2.1 (ecuaciones 2.11 y 2.12)

## Para qué sirve

Las articulaciones de un brazo robótico giran en el espacio, no en una hoja. La base gira alrededor de un eje vertical y el hombro y el codo alrededor de ejes horizontales. Para describir esas orientaciones se necesitan las rotaciones en 3D, y las tres más simples (una por eje) son los ladrillos con los que se arman todas las demás.

## Del 2D al 3D

El caso 3D extiende el 2D con un eje más, `z`, perpendicular a `x` y a `y`. Un punto se escribe como:

```math
P = x\,\hat{x} + y\,\hat{y} + z\,\hat{z}
```

Perpendicular al plano `xy` hay dos direcciones posibles. La **regla de la mano derecha** escoge una: índice en `x`, dedo medio en `y`, pulgar en `z`. Con el producto cruz se escribe así:

```math
\hat{z} = \hat{x} \times \hat{y} \qquad \hat{x} = \hat{y} \times \hat{z} \qquad \hat{y} = \hat{z} \times \hat{x}
```

Las tres siguen el mismo ciclo, `x → y → z → x`.

![Ciclo de los ejes](fig/ciclo-xyz.svg)

*Figura 1. Al tomar dos ejes a favor del ciclo, el producto cruz da el tercero positivo; en contra, da el negativo.*

## La orientación

Se puede imaginar que se toma el marco A con la mano y se gira hasta que quede igual al marco B. El **teorema de Euler** dice que eso siempre se logra con máximo tres giros alrededor de ejes coordenados, uno después de otro, sin repetir el mismo eje en dos giros seguidos. El orden importa: con los mismos ángulos, otro orden da otra orientación.

Igual que en 2D, la orientación se guarda en una matriz cuyas **columnas son los ejes de B escritos en A**. Ahora cada eje tiene tres componentes, así que la matriz es de 3×3:

```math
{}^{A}p = {}^{A}R_{B}\,{}^{B}p
```

Se mantienen las propiedades del 2D: las columnas son unitarias y perpendiculares entre sí, el determinante es +1 y la inversa es la transpuesta. El conjunto de estas matrices se llama `SO(3)`.

## Primer caso: 90° sobre x

Al girar 90° alrededor de `x`:

- El eje `x` no se mueve: `(1, 0, 0)`.
- El nuevo `y` apunta hacia donde estaba `z`: `(0, 0, 1)`.
- El nuevo `z` apunta hacia donde estaba `−y`: `(0, −1, 0)`.

Esos tres vectores van como **columnas**:

```
Rx(90°) = [1 0 0; 0 0 -1; 0 1 0]
```

## Ángulo cualquiera: mirar desde la punta del eje fijo

Este método convierte cada rotación 3D en una rotación plana:

1. Mirar desde la punta del eje alrededor del cual se gira.
2. Dibujar los otros dos siguiendo el ciclo: el primero horizontal y el segundo vertical.
3. Girar un ángulo θ en sentido antihorario y proyectar cada eje nuevo sobre los originales.
4. Armar la matriz por columnas, en orden **x, y, z**.

| Eje fijo | Horizontal | Vertical |
|---|---|---|
| x | y | z |
| y | z | x |
| z | x | y |

![Las tres rotaciones vistas de frente](fig/rotaciones-3d-vista-de-frente.svg)

*Figura 2. Las tres rotaciones son el mismo dibujo; lo único que cambia es qué ejes ocupan la horizontal y la vertical.*

El resultado es:

```math
R_x(\theta) = \begin{bmatrix} 1 & 0 & 0 \\ 0 & \cos\theta & -\sin\theta \\ 0 & \sin\theta & \cos\theta \end{bmatrix}
```

```math
R_y(\theta) = \begin{bmatrix} \cos\theta & 0 & \sin\theta \\ 0 & 1 & 0 \\ -\sin\theta & 0 & \cos\theta \end{bmatrix}
```

```math
R_z(\theta) = \begin{bmatrix} \cos\theta & -\sin\theta & 0 \\ \sin\theta & \cos\theta & 0 \\ 0 & 0 & 1 \end{bmatrix}
```

En cada una queda un bloque igual a la rotación 2D. `Rz` es justamente `R2` con un 1 agregado.

**Por qué `Ry` se ve distinta.** El dibujo es el mismo, pero en `Ry` el eje horizontal es `z` y el vertical es `x`. En la matriz `x` se escribe antes que `z`, y al reordenar, el `−sin θ` queda abajo a la izquierda.

## En MATLAB

Cada función va en su propio archivo, con el mismo nombre. No se usan los nombres `rotx`, `roty` y `rotz` porque MATLAB ya tiene funciones así, que trabajan en grados.

```matlab
function R = Rx(theta)
% Matriz de rotación 3x3 alrededor del eje x. theta en radianes.
R = [1 0 0; 0 cos(theta) -sin(theta); 0 sin(theta) cos(theta)];
end
```

```matlab
function R = Ry(theta)
% Matriz de rotación 3x3 alrededor del eje y. theta en radianes.
R = [cos(theta) 0 sin(theta); 0 1 0; -sin(theta) 0 cos(theta)];
end
```

```matlab
function R = Rz(theta)
% Matriz de rotación 3x3 alrededor del eje z. theta en radianes.
R = [cos(theta) -sin(theta) 0; sin(theta) cos(theta) 0; 0 0 1];
end
```

`test_R3.m` comprueba, para cada eje: identidad con θ = 0, `R'*R = I`, `det(R) = 1`, que el eje de giro no se mueva y la matriz de 90°.

## Errores típicos

- Poner los ejes nuevos como filas en vez de columnas. Sale la transpuesta, que gira al revés.
- Cambiar el orden en el producto cruz: `ŷ × ẑ` es `x̂`, pero `ẑ × ŷ` es `−x̂`.
- En `Ry`, dibujar `x` en la horizontal. Siguiendo el ciclo va `z` horizontal y `x` vertical.
- Juntar varias funciones en un archivo: desde afuera solo se puede llamar la primera.

## Lo que sigue

- [ ] Componer rotaciones y ver que `Rx·Ry ≠ Ry·Rx`
- [ ] Ángulos de Euler y roll-pitch-yaw
- [ ] La matriz homogénea 4×4
