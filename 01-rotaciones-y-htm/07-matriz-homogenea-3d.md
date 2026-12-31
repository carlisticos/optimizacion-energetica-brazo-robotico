# 1.8 Matriz homogénea 4×4

**Fase:** 1 · **Fecha:** 2026-12-31 · **Referencia:** Corke, sec. 2.2.2, p. 37–39

## Para qué sirve

Juntar en una sola matriz la orientación y la posición de la pinza (su **pose**), y encadenar marcos solo multiplicando.

## Prerrequisitos

- [Matriz homogénea 2D](02-matriz-homogenea-2d.md)
- [Rotaciones en 3D: Rx, Ry y Rz](03-rotaciones-3d.md)

## Intuición

Es la misma idea del caso 2D con una dimensión más: primero se dice cómo está girado un marco y dónde está, y el 1 del final permite hacer las dos cosas con una multiplicación.

## Definiciones y fórmulas

```math
T=\begin{bmatrix}R & t\\ 0\ 0\ 0 & 1\end{bmatrix}
```

La Tabla 1 explica cada parte.

| Parte | Tamaño | Qué dice |
|---|---|---|
| R | 3×3 | Cómo está orientado |
| t | 3×1 | Dónde está |
| Última fila | 1×4 | Siempre 0 0 0 1 |

*Tabla 1. Partes de la matriz homogénea.*

Las tres operaciones son aplicar a un punto, encadenar e invertir:

```math
\begin{bmatrix}{}^{A}p\\1\end{bmatrix}={}^{A}T_{B}\begin{bmatrix}{}^{B}p\\1\end{bmatrix},\qquad
{}^{A}T_{C}={}^{A}T_{B}\,{}^{B}T_{C},\qquad
T^{-1}=\begin{bmatrix}R^{T}&-R^{T}t\\0\ 0\ 0&1\end{bmatrix}
```

## Ejemplo con números

Un recorrido de tres pasos, con x a la derecha, y al frente y z hacia arriba:

1. Avanzar 1 en x.
2. Girar 90° sobre x.
3. Avanzar 1 en la **nueva** y, que ahora apunta hacia arriba.

```math
T=\mathrm{Tras}(1,0,0)\,R_x(90^\circ)\,\mathrm{Tras}(0,1,0)=
\begin{bmatrix}1&0&0&1\\0&0&-1&0\\0&1&0&1\\0&0&0&1\end{bmatrix}
```

La parte 3×3 es Rx(90°), la orientación final. La última columna es la posición final: **(1, 0, 1)**.

## Código en MATLAB

`T3.m` arma la matriz y `Tinv3.m` la invierte:

```matlab
function T = T3(R, t)
    T = [R t ; 0 0 0 1];
end
```

```matlab
function Ti = Tinv3(T)
    R = T(1:3,1:3);
    t = T(1:3,4);
    Ti = [R' -R'*t ; 0 0 0 1];
end
```

El recorrido del ejemplo y la comprobación de la inversa:

```matlab
A = T3(eye(3), [1;0;0]);
B = T3(Rx(pi/2), [0;0;0]);
C = T3(eye(3), [0;1;0]);
T = A*B*C
T * Tinv3(T)
```

El primer resultado coincide con la matriz calculada a mano y el segundo es la identidad 4×4: ir y devolverse deja todo como al principio.

## Errores comunes

- Usar 90 en vez de `pi/2`: `Rx` trabaja en radianes.
- Tomar la traslación de la columna 3. En la matriz 4×4 es la columna 4.
- Llamar distinto el dato de entrada y la variable que se usa dentro de la función.
- Invertir transponiendo toda la matriz. Solo R se transpone; la traslación es −Rᵀt.

## Preguntas que me quedan

- [ ] Calcular a mano la inversa del ejemplo e interpretar su última columna.
