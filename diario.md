# Bitácora de estudio

Una entrada por sesión, la más reciente arriba. Los detalles viven en las notas de cada fase; aquí solo queda el registro.

## 2026-11-17

- **Fase:** 1, rotaciones y matrices homogéneas.
- **Temas cubiertos:** marcos de referencia, pose, cómo se escribe un punto dentro de un marco, el cambio de marco con rotación + traslación, cómo se arma y se lee la matriz de rotación 2D, la deducción de R(θ) con senos y cosenos, el significado de la matriz (diccionario de ejes / traductor de coordenadas) y sus tres propiedades.
- **Práctica a mano:** cambio de marco con B girado 90° (casos ${}^{B}p=(1,0)$ y $(1,1)$) y lectura de matrices al revés (identidad, 90° horario, 180°).
- **Código en MATLAB:** función `R2.m` (rotación 2D), `test_R2.m` (verifica las 5 propiedades, todas pasan) y `ej1_cambio_de_marco.m` (aplica la fórmula completa y da $(1,2)$).
- **Notas creadas:** [Marcos de referencia, pose y matriz de rotación 2D](01-rotaciones-y-htm/01-marcos-pose-y-rotacion-2d.md), con las figuras 1 y 2.
- **Siguiente sesión:** matriz homogénea 2D (rotación + traslación en un solo producto, Corke 2.7–2.10) y paso a 3D.

## 2026-12-18 — Matriz homogénea 2D (sección 1.3)

Se retomó el proyecto tras las vacaciones. Se estudió la matriz homogénea
en 2D: el 1 como canal constante que mete la traslación, la fila [0 0 1], y
las tres operaciones (aplicar, componer, invertir). Se resolvieron a mano
los ejercicios de cambio de marco, composición A→B→C e inversa. En MATLAB
se crearon T2, Tinv2 y test_T2 (7 pruebas en verde) sobre el PC nuevo con el
repo clonado por GitHub Desktop.

## 2026-12-22 — Rotaciones en 3D (sección 1.4)

Se estudió la regla de la mano derecha, el teorema de Euler y las rotaciones Rx, Ry y Rz, deducidas mirando desde la punta del eje fijo. En MATLAB: Rx, Ry, Rz y test_R3.

Próxima sesión: composición y orden de rotación.

## 2026-12-26 — Orden de rotación y ángulos (secciones 1.5 y 1.6)

- **Temas cubiertos:** por qué las rotaciones no conmutan (experimento con el celular), Euler ZYZ, roll-pitch-yaw y bloqueo de cardán.
- **Código en MATLAB:** `orden_rotaciones.m` y la función `Rrpy.m`, comprobada contra el ejemplo del libro.
- **Notas creadas:** [Composición de rotaciones](01-rotaciones-y-htm/04-composicion-de-rotaciones.md) y [Euler y roll-pitch-yaw](01-rotaciones-y-htm/05-euler-y-roll-pitch-yaw.md).
- **Siguiente sesión:** cuaterniones (solo la idea) y matriz homogénea 4×4. Queda pendiente leer 2.2.1.3.

## 2026-12-27 — Práctica de roll-pitch-yaw y cuaterniones (secciones 1.6 y 1.7)

- **Temas cubiertos:** repaso de 1.6 con un laboratorio interactivo (singularidad en pitch = ±90°), ángulo-eje y cuaterniones.
- **Código en MATLAB:** comprobación de que (1, 1, 1) es el eje de `Rx(pi/2)*Ry(pi/2)`.
- **Notas:** ampliada [Euler y roll-pitch-yaw](01-rotaciones-y-htm/05-euler-y-roll-pitch-yaw.md) y creada [Ángulo-eje y cuaterniones](01-rotaciones-y-htm/06-angulo-eje-y-cuaterniones.md).
- **Siguiente sesión:** matriz homogénea 4×4 (sección 1.8), con `T3.m` y `Tinv3.m`.

## 2026-12-31 — Matriz homogénea 4×4 (sección 1.8)

- **Temas cubiertos:** la pose como una sola matriz, encadenar marcos e invertir. Se resolvió a mano el recorrido avanzar, girar y avanzar.
- **Código en MATLAB:** `T3.m` y `Tinv3.m`; el recorrido coincide con la hoja y `T * Tinv3(T)` da la identidad.
- **Notas creadas:** [Matriz homogénea 4×4](01-rotaciones-y-htm/07-matriz-homogenea-3d.md).
- **Estado:** fase 1 terminada. Quedan como lectura opcional las p. 31–33 y 37–39.
- **Siguiente sesión:** fase 2, Denavit-Hartenberg y cinemática directa (Corke cap. 7).
