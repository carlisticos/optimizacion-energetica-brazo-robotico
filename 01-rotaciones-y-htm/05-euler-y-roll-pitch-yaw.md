# 1.6 Ángulos de Euler y roll-pitch-yaw

**Fase:** 1 · **Fecha:** 2026-12-26 · **Referencia:** Corke, sec. 2.2.1.2, p. 28–31

## Para qué sirve

Una matriz de rotación tiene 9 números y es difícil de leer. Con **tres ángulos** se puede describir la orientación de la herramienta de un brazo de una forma que una persona entiende y puede dar a mano.

## Prerrequisitos

- [Rotaciones en 3D: Rx, Ry y Rz](03-rotaciones-3d.md)
- [Composición de rotaciones: el orden importa](04-composicion-de-rotaciones.md)

## Intuición

Cualquier orientación se logra con tres giros seguidos, con una condición: dos giros consecutivos no pueden ser sobre el mismo eje, porque juntos serían un solo giro.

La Tabla 1 muestra las 12 secuencias que cumplen la condición.

| Familia | Característica | Secuencias |
|---|---|---|
| Eulerianas | Repiten un eje, pero no seguido | XYX, XZX, YXY, YZY, ZXZ, ZYZ |
| Cardanianas | Usan los tres ejes | XYZ, XZY, YZX, YXZ, ZXY, ZYX |

*Tabla 1. Secuencias de tres giros.*

Los mismos tres números en otra secuencia dan otra orientación, así que **siempre hay que decir cuál se usa**. Es común llamar "ángulos de Euler" a las 12.

## Definiciones y fórmulas

**Euler ZYZ**, con ángulos φ, θ y ψ:

```math
R = R_z(\varphi)\,R_y(\theta)\,R_z(\psi)
```

**Roll-pitch-yaw (XYZ)**, la convención de la 1.ª edición de Corke:

```math
R = R_x(\text{roll})\,R_y(\text{pitch})\,R_z(\text{yaw})
```

Otros libros y programas usan ZYX u otro orden con los mismos nombres.

## De la matriz a los ángulos

Pasar de ángulos a matriz da una sola respuesta. El camino contrario no: en ZYZ, estos dos juegos dan la misma matriz.

```math
(\varphi,\ \theta,\ \psi) \quad\text{y}\quad (\varphi-\pi,\ -\theta,\ \psi-\pi)
```

Por ejemplo, en Corke (0.1, −0.2, 0.3) y (−3.04, 0.2, −2.84) representan la misma orientación. La función inversa del libro siempre devuelve θ positivo.

## Código en MATLAB

La función `Rrpy.m` arma la matriz con las rotaciones propias:

```matlab
function R = Rrpy(roll, pitch, yaw)
    R = Rx(roll)*Ry(pitch)*Rz(yaw);
end
```

## Ejemplo con números

La Tabla 2 muestra la salida de `Rrpy(0.1, 0.2, 0.3)`, que coincide con el ejemplo del libro.

| | Columna 1 | Columna 2 | Columna 3 |
|---|---|---|---|
| Fila 1 | 0.9363 | −0.2896 | 0.1987 |
| Fila 2 | 0.3130 | 0.9447 | −0.0978 |
| Fila 3 | −0.1593 | 0.1538 | 0.9752 |

*Tabla 2. Matriz para roll = 0.1, pitch = 0.2 y yaw = 0.3 rad.*

La coincidencia confirma que la función usa el mismo orden XYZ del libro.

## Bloqueo de cardán

### Qué pasa con los ejes

Cada giro arrastra los ejes de los que van después: el roll mueve el eje de pitch, y el pitch mueve el eje de yaw. Por eso el pitch decide qué tan separados quedan los ejes de roll y yaw, como muestra la Tabla 3.

| Pitch | Ángulo entre el eje de roll y el de yaw |
|---|---|
| 0° | 90° |
| ±45° | 45° |
| ±90° | 0° (alineados) |

*Tabla 3. Separación entre los ejes de roll y yaw según el pitch.*

A medida que el pitch se acerca a ±90°, roll y yaw se parecen cada vez más, hasta que giran sobre la misma línea. De tres giros distintos quedan dos.

El objeto **no se traba**: todavía se puede llevar a cualquier orientación. Lo que falla es la descripción con tres ángulos, que en esa postura tiene infinitas respuestas.

### El experimento

El experimento consiste en intercambiar roll y yaw, primero con un pitch cualquiera y luego con pitch = 90°. La Tabla 4 compara los resultados.

| Pitch (rad) | Roll y yaw: (0.1, 0.3) frente a (0.3, 0.1) |
|---|---|
| 0.2 | Matrices **distintas** |
| π/2 (90°) | **La misma** matriz |

*Tabla 4. Efecto de intercambiar roll y yaw.*

Con pitch = 90° la matriz obtenida en los dos casos es:

```math
R=\begin{bmatrix}0&0&1\\0.3894&0.9211&0\\-0.9211&0.3894&0\end{bmatrix}
```

Los valores 0.9211 y 0.3894 son el coseno y el seno de 0.4, que es la suma 0.1 + 0.3. La matriz solo "recuerda" esa suma.

**Conclusión:** cuando pitch es 90°, roll y yaw giran sobre el mismo eje, y por eso se pierde un grado de libertad.

Lo que la matriz "recuerda" depende del signo del pitch. Con −90° los dos ejes también quedan alineados, pero en sentidos opuestos. La Tabla 5 reúne dos pares de ángulos que dieron la misma orientación en cada caso.

| Pitch | Pares (roll, yaw) | Se conserva |
|---|---|---|
| 90° | (10°, 30°) y (14°, 26°) | roll + yaw = 40° |
| −90° | (30°, 10°) y (10°, −10°) | roll − yaw = 20° |

*Tabla 5. Cantidad que se conserva en cada singularidad.*

Con pitch = 90° importa la **suma** y con pitch = −90° la **resta**.

Se puede imaginar con tres aros, uno dentro de otro: en cierta posición del aro del medio, los ejes del aro exterior y del interior quedan alineados y girar cualquiera produce el mismo movimiento.

En ZYZ pasa lo mismo cuando θ = 0, porque los dos giros en z quedan pegados:

```math
R = R_z(\varphi)\,R_z(\psi) = R_z(\varphi+\psi)
```

### En el brazo

La pinza acumula los giros de todas las juntas. Cuando mira hacia abajo, el eje de la muñeca (roll) queda vertical, igual que el de la base (yaw), y los dos giran la pinza en la misma dirección. Se parece al bloqueo, aunque la base además puede desplazar la pinza.

## Errores comunes

- Creer que en el bloqueo el objeto no se puede mover.
- Dar tres ángulos sin decir la secuencia.
- Usar grados donde las funciones esperan radianes.
- Decir que en la singularidad los ángulos son iguales. Los que coinciden son los **ejes** de giro.
- Ejecutar una función con el botón Run. Se llama desde la Command Window con sus datos.

## Preguntas que me quedan

- [ ] Leer la sección 2.2.1.3 (singularidades y bloqueo de cardán), p. 31–33.
