# 1.5 Composición de rotaciones: el orden importa

**Fase:** 1 · **Referencia:** Corke, sec. 2.2.1.1, p. 28

## Para qué sirve

Cada articulación de un brazo gira la pieza que le sigue. Para saber hacia dónde apunta la herramienta hay que encadenar esos giros, y el orden en que se multiplican las matrices cambia el resultado.

## Ejercicio con un celular

**Posición inicial:** celular con la pantalla hacia arriba (+z), la cámara al frente (+y) y el puerto de carga hacia la persona.

**Ejes:** fijos a la mesa y no se mueven con el celular. x va hacia la derecha, y hacia el frente y z hacia arriba.

**Sentido de giro:** regla de la mano derecha. El pulgar apunta en la dirección del eje y los dedos indican el giro.

Desde la posición inicial se hacen dos casos, cada uno con giros de 90°:

- **A:** primero en x, luego en y.
- **B:** primero en y, luego en x.

Antes de leer el resultado, conviene predecir: ¿quedan iguales A y B?

La Tabla 1 muestra cómo termina el celular en cada caso.

| Caso | Pantalla mira hacia | Cámara apunta hacia |
|---|---|---|
| A (x, luego y) | la persona (−y) | la derecha (+x) |
| B (y, luego x) | la derecha (+x) | arriba (+z) |

*Tabla 1. Posición final del celular en cada caso.*

Los dos casos usan los mismos giros y terminan distinto: las rotaciones **no conmutan**.

## Comprobación con matrices

Con 90°, las matrices de rotación son:

```math
R_x=\begin{bmatrix}1&0&0\\0&0&-1\\0&1&0\end{bmatrix},\qquad
R_y=\begin{bmatrix}0&0&1\\0&1&0\\-1&0&0\end{bmatrix}
```

Los dos productos posibles son:

```math
R_x R_y=\begin{bmatrix}0&0&1\\1&0&0\\0&1&0\end{bmatrix},\qquad
R_y R_x=\begin{bmatrix}0&1&0\\0&0&-1\\-1&0&0\end{bmatrix}
```

Al inicio, la pantalla mira en la dirección $v=\begin{bmatrix}0&0&1\end{bmatrix}^T$. Multiplicar cada producto por $v$ deja la tercera columna, que es hacia dónde mira la pantalla al final. La Tabla 2 compara ese resultado con el celular.

| Producto | Producto por v | Pantalla mira hacia | Caso |
|---|---|---|---|
| Rx Ry | (1, 0, 0) | la derecha | B |
| Ry Rx | (0, −1, 0) | la persona | A |

*Tabla 2. Comprobación de los productos contra el experimento.*

Los dos productos coinciden con el celular. El giro que se hace **primero** queda escrito a la **derecha**.

## Por qué queda en ese orden

El producto del caso B se puede agrupar de dos formas:

```math
R_x\,(R_y\,v)=(R_x R_y)\,v
```

- **Lado izquierdo:** primero se rota v respecto a y, y el vector que resulta se rota respecto a x. Es el mismo orden en que se movió el celular.
- **Lado derecho:** primero se rota la matriz de y respecto a x. Con esa matriz combinada se rota v.

Las dos formas dan lo mismo: **cómo se agrupan** los productos no cambia el resultado, pero **en qué orden se escriben** las matrices sí.

## Comprobación en MATLAB

El script `orden_rotaciones.m` calcula cada caso de dos formas, directo y paso a paso:

```matlab
v   = [0; 0; 1];
ang = pi/2;                          % Rx y Ry reciben radianes

% Caso A: primero en x, luego en y
A       = Ry(ang) * Rx(ang) * v;
A_pasos = Ry(ang) * (Rx(ang) * v);

% Caso B: primero en y, luego en x
B       = Rx(ang) * Ry(ang) * v;
B_pasos = Rx(ang) * (Ry(ang) * v);
```

La Tabla 3 reúne la salida.

| Caso | Directo | Paso a paso |
|---|---|---|
| A | (0, −1, 0) | (0, −1, 0) |
| B | (1, 0, 0) | (1, 0, 0) |

*Tabla 3. Salida de MATLAB para v.*

Agrupar de otra forma no cambia el resultado; cambiar el orden de las matrices sí. MATLAB muestra algunos ceros como `-0.0000` o números del orden de 1e-17: es redondeo.

## Teorema de Euler

Cualquier orientación se puede alcanzar con máximo tres giros sobre los ejes coordenados, sin dos seguidos sobre el mismo eje.

Bastan tres porque la matriz de rotación tiene 9 elementos con 6 restricciones: cada columna mide 1 (3) y las columnas son perpendiculares entre sí (3).

```math
9-6=3\ \text{valores independientes}
```
