# 1.7 Ángulo-eje y cuaterniones

**Fase:** 1 · **Fecha:** 2026-12-27 · **Referencia:** Corke, sec. 2.2.1.5 y 2.2.1.6, p. 34–37

## Para qué sirve

Describir la orientación de la pinza sin bloqueo de cardán y pasar suavemente de una orientación a otra.

## Prerrequisitos

- [Composición de rotaciones: el orden importa](04-composicion-de-rotaciones.md)
- [Ángulos de Euler y roll-pitch-yaw](05-euler-y-roll-pitch-yaw.md)

## Intuición

Para decir cómo quedó una puerta basta con saber sobre qué eje giró (la bisagra) y cuánto. Lo mismo pasa con cualquier orientación: aunque se haya llegado con varios giros, equivale a **un solo giro de un ángulo θ sobre un eje**.

Ese eje es el vector que la rotación no mueve:

```math
R\,v = v
```

## Definiciones y fórmulas

Un **cuaternión** guarda ese giro en cuatro números:

```math
q = s\,\langle v_1,\ v_2,\ v_3\rangle
```

```math
s=\cos\frac{\theta}{2},\qquad v=\sin\frac{\theta}{2}\,\hat{n}
```

- $s$ depende de **cuánto** se gira.
- $v$ indica **sobre qué eje**. El eje $\hat{n}$ mide 1 y puede tener cualquier dirección, no solo x, y o z.

Los cuadrados de los cuatro números suman 1, así que solo tres valores son libres.

## Ejemplos

La Tabla 1 reúne algunos giros y sus cuaterniones.

| Giro | Cuaternión |
|---|---|
| Ninguno | 1 ⟨0, 0, 0⟩ |
| 90° sobre x | 0.71 ⟨0.71, 0, 0⟩ |
| 180° sobre y | 0 ⟨0, 1, 0⟩ |
| 90° sobre z | 0.71 ⟨0, 0, 0.71⟩ |
| 120° sobre la diagonal (1, 1, 1) | 0.5 ⟨0.5, 0.5, 0.5⟩ |

*Tabla 1. Ejemplos de cuaterniones.*

El último caso es el B del celular (90° en y y luego 90° en x): dos giros que equivalen a uno solo sobre la diagonal.

**Leer un cuaternión:** en 0.87 ⟨0, 0, 0.5⟩ solo hay componente en z, así que el eje es z. Como cos(θ/2) = 0.87, θ/2 = 30° y θ = 60°.

## Operaciones

**Deshacer un giro:** se cambia el signo del vector.

**Encadenar giros:** se multiplican los cuaterniones. El de la derecha se hace primero. La Tabla 2 compara los dos órdenes para giros de 90° en x y en y.

| Producto | Primero | Resultado | Eje |
|---|---|---|---|
| qx · qy | y | 0.5 ⟨0.5, 0.5, 0.5⟩ | (1, 1, 1) |
| qy · qx | x | 0.5 ⟨0.5, 0.5, −0.5⟩ | (1, 1, −1) |

*Tabla 2. El orden cambia el eje del giro equivalente.*

Los dos son giros de 120°, pero sobre ejes distintos. Solo cambia la componente z, porque sale del producto cruz: x × y = z, mientras que y × x = −z.

## Comprobación en MATLAB

Con las funciones propias, el vector (1, 1, 1) no cambia al aplicar la rotación del caso B:

```matlab
v = [1; 1; 1]
Rx(pi/2)*Ry(pi/2)*v
```

La salida es (1, 1, 1): ese vector es el eje del giro equivalente.

## Errores comunes

- Creer que el cuaternión es un cuarto ángulo. Son cuatro números que guardan un ángulo y un eje.
- Usar θ en vez de θ/2.
- Pensar que (1, 0, 0, 0) es un giro. Es no girar.

## Preguntas que me quedan

- [ ] Cómo se interpola entre dos orientaciones en una trayectoria (fase 4).
