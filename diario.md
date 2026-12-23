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
