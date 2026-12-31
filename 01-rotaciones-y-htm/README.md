# Fase 1: rotaciones y matrices homogéneas

Referencia: Corke cap. 2.

Temas previstos (se enlazan a medida que existan las notas):

1. Pose, posición y orientación; marcos de referencia
2. Matriz de rotación 2D
3. Matrices de rotación 3D: Rx, Ry, Rz
4. Composición y por qué importa el orden
5. Ángulos de Euler y roll-pitch-yaw
6. Cuaterniones (introducción)
7. Matriz homogénea 4×4 y su inversa

## Notas

- [Marcos de referencia, pose y matriz de rotación 2D](01-marcos-pose-y-rotacion-2d.md) — temas 1 y 2 (parte 2D)
- [Matriz homogénea 2D](02-matriz-homogenea-2d.md) — rotar y trasladar en un solo producto: aplicar, componer e invertir
- [Rotaciones en 3D: Rx, Ry y Rz](03-rotaciones-3d.md) — deducción mirando desde la punta del eje fijo
- [Composición de rotaciones: el orden importa](04-composicion-de-rotaciones.md) — experimento con un celular y comprobación con matrices
- [Ángulos de Euler y roll-pitch-yaw](05-euler-y-roll-pitch-yaw.md) — 12 secuencias y bloqueo de cardán
- [Ángulo-eje y cuaterniones](06-angulo-eje-y-cuaterniones.md) — un solo giro guardado en 4 números
- [Matriz homogénea 4×4](07-matriz-homogenea-3d.md) — pose, encadenar marcos e invertir

## Código

Archivos de MATLAB de esta fase, en `codigo/`:

- `R2.m` — matriz de rotación 2D para un ángulo en radianes.
- `test_R2.m` — verifica las 5 propiedades de `R2` (correr para comprobar).
- `ej1_cambio_de_marco.m` — aplica la fórmula completa `Ap = R*Bp + t`.
- `T2.m` — matriz homogénea 2D (3×3) a partir de un ángulo y una traslación.
- `Tinv2.m` — inversa de una matriz homogénea 2D, con `R'` y `-R'*t`.
- `Rx.m`, `Ry.m`, `Rz.m` — rotaciones 3D alrededor de cada eje.
- `orden_rotaciones.m` — compara los dos órdenes de giro, directo y paso a paso.
- `Rrpy.m` — matriz de rotación a partir de roll, pitch y yaw (XYZ).
- `T3.m` — matriz homogénea 4×4 a partir de R (3×3) y t (3×1).
- `Tinv3.m` — inversa de una matriz homogénea 4×4.
- `test_R3.m` — 15 pruebas de las tres (correr para comprobar).
- `test_T2.m` — 7 pruebas de `T2` y `Tinv2` (correr para comprobar).
