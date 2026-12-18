# Matriz homogénea 2D: rotar y trasladar en un solo producto

**Fase:** 1 · **Referencia:** Corke cap. 2 (ecuaciones 2.7 a 2.10)

## Para qué sirve

Un brazo robótico es una cadena de piezas, y cada pieza está **girada y además corrida** respecto a la anterior. Para saber dónde queda un punto de la última pieza visto desde la base hace falta encadenar esos giros y esos corrimientos muchas veces. La matriz homogénea empaca la rotación y la traslación en una sola matriz de 3×3, de modo que cambiar un punto de marco es **una sola multiplicación**, y encadenar varios marcos es **multiplicar matrices**. Esa es la herramienta sobre la que después se montan la cinemática, la dinámica y, al final, los torques y la energía.

## El punto de partida y su límite

La fase anterior terminó con la fórmula que pasa un punto del marco B al marco A:

```math
{}^{A}p = {}^{A}R_{B}\,{}^{B}p + t
```

Funciona, pero tiene una limitación: la matriz de rotación de 2×2, por sí sola, **solo gira; nunca traslada**. Multiplicar el origen de B, que en coordenadas de B es `(0,0)`, por cualquier rotación vuelve a dar `(0,0)`. La traslación tiene que entrar aparte, sumada con el `+ t`.

Con un solo cambio de marco eso no estorba. El problema aparece al encadenar: pasar de C a B y de B a A con esta fórmula obliga a "multiplicar, sumar, multiplicar, sumar…", y el orden se vuelve difícil de seguir.

## La idea: meter la t dentro de la matriz

El truco es agregarle al punto una **tercera coordenada que siempre vale 1**:

```math
{}^{A}\tilde{p} =
\begin{bmatrix} {}^{A}p_x \\ {}^{A}p_y \\ 1 \end{bmatrix}
=
\begin{bmatrix}
\cos\theta & -\sin\theta & t_x \\
\sin\theta & \cos\theta & t_y \\
0 & 0 & 1
\end{bmatrix}
\begin{bmatrix} {}^{B}p_x \\ {}^{B}p_y \\ 1 \end{bmatrix}
```

Ese 1 funciona como un **canal constante**: es el "gancho" que permite que la traslación entre en el producto. La fila de abajo, `[0 0 1]`, mantiene vivo ese 1 para la siguiente multiplicación y hace que la matriz quede cuadrada, que es lo que permite encadenar.

## De dónde sale (Corke 2.7 a 2.10)

Corke llega a esta matriz en cuatro pasos, apoyándose en un marco auxiliar `{V}` que tiene el mismo origen que B pero los ejes paralelos a los de A:

| Ecuación | Qué hace |
|---|---|
| 2.7 | Con `{V}`, pasar de B a A es solo **sumar** el origen: `ᴬp = ᵛp + t` |
| 2.8 | Se reemplaza `ᵛp` por `R·ᴮp` (la fórmula base) |
| 2.9 | Se escribe `t` como una **columna extra** y al punto se le agrega el **1** abajo |
| 2.10 | Se agrega la fila `[0 0 1]` y la matriz queda de 3×3 |

La matriz resultante se llama `ᴬT_B`, la **transformación homogénea** de B respecto a A, y pertenece al grupo `SE(2)` (las poses en 2D). La rotación sola, de 2×2, vive en `SO(2)`.

## Cómo se arma, por bloques

La matriz se piensa en tres bloques: la rotación arriba a la izquierda, la traslación en la columna de la derecha y la fila fija abajo.

```math
{}^{A}T_{B} =
\begin{bmatrix}
R & t \\
0 \; 0 & 1
\end{bmatrix}
=
\begin{bmatrix}
\cos\theta & -\sin\theta & t_x \\
\sin\theta & \cos\theta & t_y \\
0 & 0 & 1
\end{bmatrix}
```

Para leerla: la primera columna del bloque de rotación es el eje x de B escrito en coordenadas de A, la segunda columna es el eje y de B, y la columna de la derecha es dónde está el origen de B.

## Ver el 1 trabajando

Multiplicando a mano se ve de dónde sale la traslación. Con `θ = 0`, `t = (3, 2)` y un punto `ᴮp = (5, 0)`:

```
Fila 1:  1·5 + 0·0 + 3·1 = 8     ← el 3·1 es la traslación entrando
Fila 2:  0·5 + 1·0 + 2·1 = 2     ← el 2·1 igual
Fila 3:  0·5 + 0·0 + 1·1 = 1     ← el 1 se mantiene vivo
```

Si el punto se hubiera escrito como `[5; 0]` sin el 1, no habría tercer número que multiplicara la columna de `t`, y el 3 y el 2 no entrarían. (Un 0 en lugar del 1 se usa a propósito para **vectores libres**, como direcciones o velocidades, que no se trasladan; para **puntos** siempre va 1.)

## Las tres operaciones

### Aplicar: cambiar un punto de marco

Es el producto `ᴬp̃ = ᴬT_B · ᴮp̃`. Lo que entra es el punto visto desde B; lo que sale es el mismo punto visto desde A. El punto físico no se mueve: cambia el sistema de referencia con el que se describe.

### Componer: encadenar marcos

Dos transformaciones seguidas se juntan multiplicando:

```math
{}^{A}T_{C} = {}^{A}T_{B}\,{}^{B}T_{C}
```

Los índices intermedios se "cancelan": `ᴬT_B · ᴮT_C`. Leído de derecha a izquierda, el punto pasa primero de C a B y luego de B a A. El orden importa, porque el producto de matrices no es conmutativo. La regla de composición desarrollada es:

```math
T_1 T_2 =
\begin{bmatrix} R_1 & t_1 \\ 0\;0 & 1 \end{bmatrix}
\begin{bmatrix} R_2 & t_2 \\ 0\;0 & 1 \end{bmatrix}
=
\begin{bmatrix} R_1 R_2 & t_1 + R_1 t_2 \\ 0\;0 & 1 \end{bmatrix}
```

El detalle clave está en el `t_1 + R_1 t_2`: la traslación del segundo marco **se rota primero** con `R_1` antes de sumarse. Por eso componer con matrices no es lo mismo que sumar traslaciones sueltas.

### Invertir: volver al marco de partida

La inversa no es la transpuesta de toda la matriz. Se arma con la transpuesta de la rotación y una traslación corregida:

```math
T^{-1} =
\begin{bmatrix} R^{T} & -R^{T} t \\ 0\;0 & 1 \end{bmatrix}
```

`ᴬT_B` pasa de B a A; su inversa, `ᴮT_A`, hace el camino contrario, de A a B. Deshace toda la transformación, no solo el giro.

## Ejemplos numéricos

**Aplicar.** Con `θ = 90°`, `t = (3, −1)` y `ᴮp = (2, 0)`:

```
T = [0 -1 3; 1 0 -1; 0 0 1]     →     ᴬp = (3, 1)
```

Se comprueba con el dibujo: la primera columna de T es `(0, 1)`, así que el eje x de B apunta hacia arriba en A. El punto está 2 unidades sobre ese eje, y el origen de B está en `(3, −1)`; subir 2 desde ahí llega a `(3, 1)`.

**Clasificar un movimiento.** Para `T = [1 0 4; 0 1 2; 0 0 1]` aplicada a `(1, 1)` sale `(5, 3)`. El bloque de rotación es la identidad `[1 0; 0 1]`, así que es una **traslación pura**: el marco quedó con los ejes paralelos a A, solo corrido `(4, 2)`. Regla rápida para clasificar cualquier T de un vistazo: si el bloque 2×2 es la identidad, solo hay traslación; si `t` es `(0, 0)`, solo hay rotación; si no se cumple ninguno, hay ambos.

**Componer.** Con `ᴬT_B` de `90°` y origen `(2, 1)`, y `ᴮT_C` sin rotación y origen `(1, 0)`:

```
ᴬT_C = ᴬT_B · ᴮT_C = [0 -1 2; 1 0 2; 0 0 1]
```

El origen de C visto desde A es la última columna, `(2, 2)`. La suma ingenua de traslaciones daría `(3, 1)`, pero es incorrecta: el `(1, 0)` de C estaba escrito en los ejes de B, que están girados, y la rotación de `ᴬT_B` lo gira antes de sumarlo (ver figura).

![Composición de marcos A, B y C](fig/composicion-marcos-abc.svg)

*Figura 1. El marco C está a 1 unidad a lo largo del eje x de B. Como ese eje apunta hacia arriba en A, el origen de C queda en (2, 2), no en (3, 1).*

**Invertir.** Con la T del primer ejemplo, `T = [0 -1 3; 1 0 -1; 0 0 1]`:

```
T⁻¹ = [0 1 1; -1 0 3; 0 0 1]
```

Aplicada a `(3, 1)` devuelve `(2, 0)`, el punto original en coordenadas de B. La última columna de `T⁻¹`, `(1, 3)`, es dónde queda el origen de A visto desde B.

## En MATLAB

La función construye la matriz reusando `R2` de la nota anterior, en vez de reescribir los senos y cosenos a mano:

```matlab
function T = T2(theta, t)
% T2  Matriz homogénea 2D (3x3) a partir de un ángulo y una traslación.
%   theta en radianes, t columna de 2x1. Devuelve [R t; 0 0 1].
    R = R2(theta);
    T = [R t ; 0 0 1];
end
```

La inversa, con la fórmula de bloques, recibe la matriz completa para poder compararla con `inv`:

```matlab
function Ti = Tinv2(T)
% Tinv2  Inversa de una matriz homogénea 2D, con R' y -R'*t.
    R = T(1:2,1:2);
    t = T(1:2,3);
    Ti = [R' , -R'*t ; 0 0 1];
end
```

Las pruebas (`test_T2.m`) comprueban la identidad, que la fila de abajo sea `[0 0 1]`, el ejemplo conocido `(1,1) → (1,2)`, que el origen caiga en `t`, que `T2` coincida con la fórmula base `R*p + t`, y que `Tinv2` coincida con `inv(T)` y cumpla `T⁻¹·T = I`. La comparación se hace con tolerancia (`norm(A - B) < 1e-12`), porque `cos(pi/2)` no da cero exacto sino del orden de `6e-17`.

## Errores típicos

- Olvidar el 1 al final del punto, o poner la fila de abajo distinta de `[0 0 1]`.
- Invertir la matriz transponiéndola entera, en vez de usar `[R' -R'*t; 0 0 1]`.
- Componer en el orden invertido (`ᴮT_C · ᴬT_B`), que da otro marco.
- Sumar las traslaciones directamente al encadenar, sin rotar la segunda con `R_1`.
- Escribir `t` como fila `[2 1]` en vez de columna `[2;1]`: MATLAB responde "Dimensions of arrays being concatenated are not consistent".
- Mezclar grados con radianes (MATLAB trabaja en radianes).

## Lo que sigue

- [ ] Rotaciones elementales en 3D: `Rx`, `Ry`, `Rz` (Corke 2.2)
- [ ] El orden de rotación importa: `Rx·Ry ≠ Ry·Rx`
- [ ] Ángulos de Euler y roll-pitch-yaw
- [ ] La matriz homogénea 4×4 (extensión directa de esta, con una dimensión más)
