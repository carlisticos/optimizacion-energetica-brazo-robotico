# Ruta Corke del brazo

Corke, *Robotics, Vision and Control* (1.ª ed., 2011) explicado en español · MATLAB R2026a

[**F0** Mapa 0/3](#f0) [**F1** Rotaciones 0/21](#f1) [**F2** Cinemática 0/15](#f2) [**F3** CAD 0/7](#f3) [**F4** Trayectorias 0/8](#f4) [**F5** Torques 0/15](#f5)

Fase 0 · mapa y preparación

## Qué vas a aprender y en qué orden

El objetivo final es que el brazo de CERES viva en MATLAB: saber dónde está cada pieza, moverlo por trayectorias suaves y sacar el torque que pide cada motor. De Corke solo necesitas 5 capítulos de 16. Esta guía los explica en español con ejemplos, visuales que puedes mover, ejercicios que se corrigen solos y tareas de MATLAB donde el código lo escribes tú.

**Qué era cada fase.** La Fase 0 era definir el brazo (su geometría, juntas y motores). Antes era el brazo pequeño 5R; ahora es el brazo de CERES, cuyo CAD llega esta semana. La Fase 1 es rotaciones y matrices homogéneas: es donde vas, en la sección 2.1 de Corke.

### La ruta

[F0 Mapa y preparación Qué leer, notación, toolbox, glosario y qué sacar del CAD 1 h · 0/3](#f0)  
[F1 Rotaciones y matrices homogéneas Corke cap. 2 · donde estás ahora 4–6 h · 0/21](#f1)  
[F2 Denavit-Hartenberg, directa e inversa Corke cap. 7 6–8 h · 0/15](#f2)  
[F3 Del CAD de SolidWorks a MATLAB Fuera de Corke · cuando llegue el CAD 3–5 h · 0/7](#f3)  
[F4 Trayectorias suaves Corke caps. 3.1 y 7.4 3–4 h · 0/8](#f4)  
[F5 Jacobiano, fuerzas y dinámica Corke caps. 8 y 9 6–8 h · 0/15](#f5)

### Qué leer de Corke y qué saltar

#### Sí lo necesitas

| Cap. 2 | Representar posición y orientación: rotaciones, ángulos, matrices homogéneas → Fase 1 | p. 15–41 |
| --- | --- | --- |
| Cap. 3.1 | Trayectorias suaves (polinomios, perfil trapezoidal) → Fase 4 | p. 43–51 |
| Cap. 7 | Cinemática del brazo: Denavit-Hartenberg, directa, inversa, trayectorias → Fases 2 y 4 | p. 137–170 |
| Cap. 8 | Jacobiano, singularidades y fuerzas → Fase 5 | p. 171–190 |
| Cap. 9 | Dinámica (torques), transmisión y control de juntas → Fase 5 | p. 191–217 |
| Apénd. D, G, I | Repaso de álgebra lineal, jacobianos y coordenadas homogéneas (consulta cuando algo no cuadre) | p. 511, 527, 533 |

#### Puedes saltarlo

| Caps. 4–6 | Robots móviles, navegación y localización | p. 59–131 |
| --- | --- | --- |
| Caps. 10–16 | Visión por computador (útil si después metes cámara a tu tesis) | p. 219+ |
| 3.2.3, 7.6, 7.7 | Navegación inercial, robot que dibuja, robot caminante |  |

Las páginas son las del libro impreso. En el visor de PDF el número no coincide (va unas 19 páginas adelante), así que salta con el índice lateral del PDF.

### Cómo leer Corke sin sufrir con el inglés

- Lee primero esta guía en español. Después abre Corke solo para ver las figuras y comparar los números de los ejemplos.
- En cada sección del libro, el orden útil es: figura → líneas de MATLAB (`>>`) → ecuación. El texto de alrededor casi siempre repite lo que muestran esas tres cosas.
- Sáltate los recuadros con biografías (Euler, Cardano, Rodrigues…) y la historia del Apolo 13. No tienen nada que necesites.
- Si un párrafo no se entiende, cópialo en el chat y te lo explico. Abajo tienes el glosario inglés → español.

### Cómo leer la notación

| Símbolo | Se lee | Qué significa |
| --- | --- | --- |
| A**p** | p visto desde A | Coordenadas del punto P expresadas en el marco {A}. El superíndice de la izquierda dice *desde dónde miras*. |
| ARB | R de B en A | Orientación del marco {B} vista desde {A}. Sus columnas son los ejes de {B} escritos en {A}. |
| ATB | T de B en A | Posición y orientación (pose) de {B} vista desde {A}, en una matriz 4×4. |
| AξB | xi de B en A | La pose “en abstracto”. Corke la usa antes de escogerle una representación (matriz, ángulos…). |
| ⊕ , ⊖ | componer, invertir | Encadenar dos poses, o devolverse. Con matrices, ⊕ es multiplicar y ⊖ es la inversa. |
| SO(2), SO(3) | grupo especial ortogonal | “El club de las matrices de rotación” en 2D y 3D: ortonormales y con determinante +1. |
| SE(2), SE(3) | grupo especial euclidiano | “El club de las matrices homogéneas”: rotación + traslación. |
| **q**, q̇, q̈ | q, q punto, q dos puntos | Vector de ángulos de junta del brazo, su velocidad y su aceleración. |
| θj, dj, aj, αj | parámetros DH | Ángulo de junta, desplazamiento, longitud y torsión del eslabón j (Fase 2). |

### Qué toolbox usar

El libro usa el **Robotics Toolbox de Peter Corke** (gratuito, versión 9 en esta edición), con funciones como `rotx`, `transl`, `SerialLink`. Tu proyecto usa el **Robotics System Toolbox de MathWorks** (RST) y Simscape Multibody, que son otro producto con otros nombres. Recomendación: entiende el concepto con Corke, escribe tus propias funciones en MATLAB puro, y compáralas contra RST. No hace falta instalar el toolbox de Corke. Si lo instalas para repetir los ejemplos del libro, ten en cuenta que en la versión 10 algunas funciones devuelven objetos en vez de matrices.

| Concepto | Corke (libro) | MathWorks RST | Ojo |
| --- | --- | --- | --- |
| Rotación elemental | `rotx(th)` | `axang2rotm([1 0 0 th])` | Existe otra `rotx` en MATLAB que usa **grados**. Llama las tuyas `Rx`, `Ry`, `Rz`. |
| Ángulos → matriz | `eul2r` (ZYZ), `rpy2r` (XYZ) | `eul2rotm(eul,'ZYX')` | Secuencias distintas por defecto. Siempre escribe la secuencia. |
| Traslación 4×4 | `transl(x,y,z)` | `trvec2tform([x y z])` | RST usa vectores fila. |
| Robot desde DH | `Link([θ d a α])`, `SerialLink` | `setFixedTransform(j,[a α d θ],'dh')`, `rigidBodyTree` | **Orden de columnas distinto.** |
| Cinemática directa | `robot.fkine(q)` | `getTransform(robot,q,'efector')` |  |
| Cinemática inversa | `robot.ikine(T)` | `inverseKinematics` |  |
| Trayectorias | `tpoly`, `lspb`, `jtraj`, `ctraj` | `quinticpolytraj`, `trapveltraj`, `transformtraj` |  |
| Jacobiano | `robot.jacob0(q)` → filas \[v; ω\] | `geometricJacobian` → filas \[ω; v\] | **Orden de filas invertido.** |
| Dinámica inversa | `robot.rne(q,qd,qdd)` | `inverseDynamics` |  |
| Torque por gravedad | `robot.gravload(q)` | `gravityTorque` |  |

Antes de usar cualquier función de RST, confirma su firma en la documentación de tu R2026a (`doc nombreFuncion`). Esta tabla es una guía y no reemplaza la documentación.

### Glosario inglés → español

| Inglés (en Corke) | Español | En una línea |
| --- | --- | --- |
| **pose** | pose | Posición + orientación de un marco. |
| **coordinate frame / frame** | marco de referencia | Ejes pegados a un cuerpo. |
| **rotation matrix** | matriz de rotación | Matriz cuyas columnas son los ejes girados. |
| **orthonormal** | ortonormal | Columnas de largo 1 y perpendiculares entre sí. |
| **homogeneous transformation** | transformación homogénea | Matriz que rota y traslada a la vez (3×3 en 2D, 4×4 en 3D). |
| **compound / compose** | componer, encadenar | Multiplicar poses en orden. |
| **bound vector** | vector ligado | Vector que va del origen de un marco a un punto. |
| **right-hand rule** | regla de la mano derecha | Pulgar en el eje, los dedos dan el giro positivo. |
| **roll / pitch / yaw** | alabeo / cabeceo / guiñada | Giros sobre x, y, z (en esta edición de Corke, en ese orden). |
| **gimbal lock** | bloqueo de cardán | Dos ejes de giro alineados: se pierde un grado de libertad. |
| **quaternion** | cuaternión | 4 números que guardan una rotación sin singularidades. |
| **joint** | junta, articulación | Lo que se mueve entre dos eslabones. |
| **link** | eslabón | Pieza rígida entre dos juntas. |
| **revolute / prismatic** | rotacional / prismática | Junta que gira / junta que se desliza. |
| **end-effector** | efector final | La pinza o herramienta en la punta. |
| **tool centre point (TCP)** | punto de la herramienta | El punto exacto de la pinza que te importa. |
| **link length / twist / offset** | longitud / torsión / desplazamiento | Parámetros a, α y d de DH. |
| **forward kinematics** | cinemática directa | De ángulos a pose de la pinza. |
| **inverse kinematics** | cinemática inversa | De pose de la pinza a ángulos. |
| **closed-form solution** | solución cerrada | Fórmula exacta, sin iterar. |
| **joint space / configuration space** | espacio articular | Todos los vectores de ángulos q. |
| **task space / workspace** | espacio de tarea / de trabajo | Todas las poses o puntos que alcanza la pinza. |
| **under-actuated / redundant** | subactuado / redundante | Menos / más juntas que grados de libertad de la tarea. |
| **path / trajectory** | camino / trayectoria | Por dónde pasas / por dónde y cuándo. |
| **blend** | transición, empalme | Tramo curvo que une dos tramos de una trayectoria. |
| **via point** | punto intermedio | Punto por el que debe pasar la trayectoria. |
| **jerk** | tirón (jerk) | Derivada de la aceleración. |
| **Jacobian** | jacobiano | Matriz que pasa velocidades de juntas a velocidad de la pinza. |
| **manipulability** | manipulabilidad | Qué tan fácil se mueve la pinza en esa postura. |
| **singularity** | singularidad | Postura donde el brazo pierde una dirección de movimiento. |
| **spatial velocity** | velocidad espacial | Velocidad lineal + angular juntas (6 números). |
| **wrench** | llave (fuerza + momento) | Fuerza y momento juntos (6 números). |
| **payload** | carga útil | Lo que carga la pinza. |
| **equations of motion** | ecuaciones de movimiento | Relación entre torques y movimiento. |
| **inertia matrix** | matriz de inercia | M(q): cuánto cuesta acelerar cada junta. |
| **Coriolis / centripetal** | Coriolis / centrípeto | Torques que aparecen al mover varias juntas a la vez. |
| **gravity load** | carga gravitacional | G(q): torque para sostener el peso. |
| **viscous / Coulomb friction** | fricción viscosa / de Coulomb | Proporcional a la velocidad / constante. |
| **recursive Newton-Euler** | Newton-Euler recursivo | Algoritmo eficiente para la dinámica inversa. |
| **forward dynamics** | dinámica directa | De torques a movimiento: para simular. |
| **drive train / gear ratio** | transmisión / relación de reducción | Motor + reductor; G vueltas del motor por vuelta de la junta. |
| **skew-symmetric matrix** | matriz antisimétrica | Sᵀ = −S; aparece al derivar rotaciones. |

### Lo que debes sacar del CAD esta semana

Cuando llegue el CAD de SolidWorks, antes de pasarlo a MATLAB, anota esto en una tabla. Lo vas a necesitar en las Fases 2, 3 y 5:

- Lista de juntas en orden desde la base: tipo (rotacional o prismática) y hacia dónde apunta su eje.
- Distancias entre ejes de juntas consecutivas y la “posición cero” (cuando todos los ángulos valen 0).
- Límites de cada junta (ángulo mínimo y máximo).
- Masa, centro de masa e inercia de cada eslabón, con material asignado en SolidWorks. Anota respecto a qué marco da SolidWorks la inercia.
- Motor y reductor por junta: relación de reducción y eficiencia (Fase 5).
- Unidades: SolidWorks suele estar en mm; MATLAB trabaja en metros.

**Listo para la Fase 1 cuando…**

- [ ] Sé qué capítulos de Corke leer y cuáles saltar
- [ ] Sé leer ᴬp, ᴬR_B y ᴬT_B
- [ ] Tengo MATLAB abierto con una carpeta para cada fase

[F1 Rotaciones →](#f1)

Fase 1 · Corke cap. 2

## Posición y orientación: rotaciones y matrices homogéneas

Todo el brazo se describe con marcos de referencia pegados a cada pieza. Esta fase te enseña a decir dónde está un marco respecto a otro y a pasar un punto de un marco a otro. Es el idioma de todo lo que sigue.

4–6 h Corke p. 15–41 Apénd. D si te falta álgebra lineal

#### Dónde está en el libro

| Intro cap. 2 | Punto, marco, pose relativa y las reglas para componer poses (⊕, ⊖) | p. 15–18 |
| --- | --- | --- |
| 2.1 | Pose en 2D: matriz de rotación 2×2 y matriz homogénea 3×3 | p. 19–24 |
| 2.2.1.1 | Matrices de rotación 3D: `rotx`, `roty`, `rotz` y el orden de las rotaciones | p. 25–28 |
| 2.2.1.2–3 | Ángulos de Euler, roll-pitch-yaw y singularidades (gimbal lock) | p. 28–33 |
| 2.2.1.4–5 | Vectores de orientación, ángulo-eje y cuaterniones (solo lectura rápida) | p. 33–37 |
| 2.2.2 | Matriz homogénea 4×4: componer e invertir | p. 37–39 |

### Conceptos

1.1 Punto, marco y pose ✔ entendido

Intuición

Un marco de referencia es un par (o trío) de ejes pegados a algo: la mesa, la base del brazo, la pinza. Un mismo punto físico tiene coordenadas distintas según el marco desde el que lo mires, igual que “a 2 m a mi derecha” cambia según dónde estés parado. La **pose** de un marco es dónde está su origen y cómo están girados sus ejes respecto a otro marco.

La idea en símbolos

A**p** = AξB · B**p** AξC = AξB ⊕ BξC

Los marcos “se cancelan” en el medio: B con B. Esa regla te dice si escribiste bien una cadena.

Error común

Pensar que la pose es un punto. La pose describe un *marco* (posición + orientación); un punto solo tiene posición.

- [ ] Lo entendí

1.2 Rotación en 2D y de dónde sale la matriz ✔ entendido

Intuición

Si giras el eje x̂ un ángulo θ, queda apuntando a (cos θ, sin θ). El eje ŷ queda en (−sin θ, cos θ). Pones esas dos respuestas como columnas y tienes la matriz de rotación. Por eso **las columnas de R son los ejes nuevos escritos en el lenguaje de los ejes viejos**.

Fórmula (Corke Ec. 2.4–2.6)

R(θ) = cos θ −sin θ sin θ cos θ V**p** = VRB · B**p**

Por qué: un punto es “componentes por ejes”, B**p** = Bx·x̂B + By·ŷB. Si escribes x̂B y ŷB en el lenguaje de {V}, esa suma es exactamente R por el vector. Corke usa el marco auxiliar {V} (mismo origen que {B}, ejes paralelos a {A}) para separar el giro de la traslación.

Propiedades que vas a usar siempre (p. 21)

- **Ortonormal:** cada columna mide 1 y las columnas son perpendiculares. En MATLAB: `R'*R` da la identidad.
- **det(R) = +1:** no cambia el tamaño de los vectores ni los refleja como un espejo.
- **R⁻¹ = Rᵀ:** devolverse es transponer, sin calcular inversas. Y R(−θ) = R(θ)ᵀ.

Error común

Escribir algo como “t + B·cos θ”. La rotación no se aplica multiplicando por un coseno suelto: actúa sobre las dos componentes del punto a la vez, por eso es una matriz.

- [ ] Lo entendí

1.3 Matriz homogénea en 2D: rotar y trasladar en un solo producto ✔ entendido

Intuición

Primero giras (de {B} a {V}) y después sumas el desplazamiento t (de {V} a {A}). El truco “homogéneo” es agregarle un 1 al final del punto. Así la suma de t se vuelve parte de una multiplicación y puedes encadenar marcos solo multiplicando matrices.

Fórmula (Corke Ec. 2.7–2.10)

A**p** = R·B**p** + **t** ⇔ ᴬx ᴬy 1 = cos θ −sin θ x sin θ cos θ y 0 0 1 ᴮx ᴮy 1

En el libro (MATLAB del toolbox de Corke, p. 21–24)

```
T1 = se2(1, 2, 30*pi/180)   % marco {1}: en (1,2), girado 30°
P  = [3; 2];                 % punto en el mundo
P1 = inv(T1) * [P; 1]        % el punto visto desde {1}: (1.7321, -1.0000)
```

Error común

Olvidar el 1 del final, o confundir qué está en qué marco. Si quieres el punto *visto desde* {1}, usas la **inversa** de T1.

- [ ] Lo entendí

#### Visual 1 · Dos marcos en 2D

Mueve el marco {B} y el punto P (escrito en {B}). Fíjate en que Bp no cambia cuando giras {B}, pero Ap sí.

θ de {B} 30°

tx 1.0

ty 2.0

Bx de P 1.7

By de P -1.0

1.4 Rotaciones en 3D: alrededor de x, y, z ✔ entendido

Intuición

En 3D giras alrededor de un eje a la vez. El eje alrededor del cual giras no se mueve; los otros dos giran en su plano, igual que en 2D. La regla de la mano derecha dice hacia dónde es el giro positivo: pulgar en el eje, los dedos doblados marcan el sentido.

Fórmulas (Corke p. 27)

Rx(θ)= 1 0 0 0 c −s 0 s c Ry(θ)= c 0 s 0 1 0 −s 0 c Rz(θ)= c −s 0 s c 0 0 0 1 c = cos θ, s = sin θ

Truco para no memorizar: la fila y la columna del eje de giro son “1 y ceros”. El resto es la matriz 2D. En Ry el signo menos queda abajo, porque el orden cíclico es z → x.

Leer una R por columnas (p. 27)

Si `R = rotx(pi/2)`, sus columnas son (1,0,0), (0,0,1) y (0,−1,0): el nuevo x sigue en x, el nuevo y quedó donde estaba z, y el nuevo z quedó apuntando a −y.

Error común

Usar grados donde la función espera radianes. Las funciones de Corke y las tuyas usan radianes: `pi/2`, no `90`.

- [ ] Lo entendí

1.5 El orden importa: componer rotaciones ✔ entendido

Intuición

Toma el celular: gíralo 90° sobre x y luego 90° sobre y. Ahora empieza de nuevo en el orden contrario. Termina en otra posición. En 3D, A·B no es igual a B·A (Corke Fig. 2.11).

La regla para leer productos

- **Multiplicar a la derecha** (R·Ry): el giro nuevo es alrededor de los ejes **actuales** del marco, los que ya giraron. Es lo que hace Corke en `rotx(pi/2)*roty(pi/2)`: “rota otra vez, esta vez sobre *su* eje y”.
- **Multiplicar a la izquierda** (Ry·R): el giro es alrededor de los ejes **fijos** del mundo.
- En un brazo siempre multiplicas a la derecha: cada junta gira respecto al eslabón anterior.

Error común

Escribir la cadena al revés. Si un resultado “casi” coincide pero con ejes cambiados, prueba invirtiendo el orden.

- [ ] Lo entendí

#### Visual 2 · Mismo giro, distinto orden

Las dos figuras usan los mismos ángulos, solo cambia el orden del producto. Ejes: x rojo, y verde, z azul. La cara sombreada es la “pantalla” del celular (+z).

α sobre x 90°

β sobre y 90°

Rx(α) · Ry(β)

Ry(β) · Rx(α)

1.6 Ángulos de Euler, roll-pitch-yaw y el bloqueo de cardán ✔ entendido

Intuición

Una matriz de rotación tiene 9 números pero solo 3 son independientes. Por eso cualquier orientación se puede describir con 3 ángulos aplicados en una secuencia de ejes. Hay 12 secuencias posibles y cada campo usa la suya. Los ángulos son cómodos para que una persona los lea, pero tienen un problema: en ciertas posiciones dos ejes se alinean y pierdes un grado de libertad (gimbal lock, el problema del Apolo 13).

Las convenciones de Corke (verificadas con sus ejemplos)

- **Euler** = secuencia ZYZ: R = Rz(φ)·Ry(θ)·Rz(ψ). Singular cuando θ = 0.
- **Roll-pitch-yaw** en esta edición = secuencia XYZ: R = Rx(roll)·Ry(pitch)·Rz(yaw). Singular cuando pitch = ±90°.
- **MathWorks** `eul2rotm` usa por defecto ZYX. Es otra secuencia y da otra matriz con los mismos números.

Para tu brazo

Trabaja con matrices R y T. Usa ángulos solo para mostrar o para dar una orientación a mano, y escribe siempre la secuencia (“ZYX”). De matriz a ángulos hay varias respuestas válidas (Corke p. 29–30), así que no te asustes si MATLAB te devuelve otros ángulos que dan la misma matriz.

- [ ] Lo entendí

1.7 Ángulo-eje y cuaterniones (solo saber que existen) ✔ entendido

Intuición

Toda rotación en 3D equivale a girar un solo ángulo alrededor de un solo eje (teorema de Euler). Un **cuaternión** guarda ese eje y ese ángulo en 4 números. No tiene singularidades y sirve para interpolar suavemente entre dos orientaciones. Lo vas a volver a ver en la Fase 4, cuando la pinza tenga que girar de una orientación a otra.

Por ahora basta con saber que existe y para qué sirve. No hace falta dominar su álgebra. Corke p. 33–37; en MATLAB, `quaternion` y `axang2rotm`.

- [ ] Lo entendí

1.8 Matriz homogénea 4×4: componer e invertir ✔ entendido

Intuición

Es lo mismo que en 2D con una dimensión más: R de 3×3 arriba a la izquierda, t a la derecha y una fila \[0 0 0 1\] abajo. Encadenar marcos (base → hombro → codo → pinza) es multiplicar estas matrices de izquierda a derecha. Es la herramienta central del proyecto.

Fórmulas (Corke Ec. 2.19–2.21)

ATB = R t 0 0 0 1 ATC = ATB · BTC T⁻¹ = Rᵀ −Rᵀt 0 0 0 1

Leer un producto como un recorrido (p. 38)

`transl(1,0,0)*trotx(pi/2)*transl(0,1,0)` se lee así: camina 1 en x, gira 90° sobre x, camina 1 en el *nuevo* y (que ahora apunta donde estaba z). Terminas en (1, 0, 1).

Error común

Invertir T transponiendo toda la matriz. Solo la parte R se transpone; la traslación de la inversa es −Rᵀt.

- [ ] Lo entendí

### Ejercicios a mano

Hazlos en papel. Escribe el resultado y presiona Revisar. Las pistas van de menos a más; la solución se habilita después de intentarlo.

1 {B} está en **t** = (2, 1) respecto a {A} y girado θ = 90°. Un punto tiene B**p** = (1, 0). ¿Dónde está visto desde {A}? (Tu mini ejercicio pendiente.)

ᴬx ᴬy

R(90°) = \[0 −1; 1 0\], así que R·(1,0) = (0, 1). Sumando t: A**p** = (0+2, 1+1) = **(2, 2)**. En el dibujo: el origen de {B} está en (2,1) y su eje x apunta hacia arriba, así que avanzar 1 en xB te sube a (2,2).

2 Ejemplo de Corke (p. 21–23): el marco {1} está en (1, 2) girado 30°. El punto P está en (3, 2) en el mundo. ¿Cuáles son sus coordenadas vistas desde {1}?

¹x ¹y

P − t = (2, 0). Girando −30°: (2cos30°, −2sin30°) = **(1.7321, −1.0000)**. Es el mismo resultado que imprime Corke con `inv(T1)*[P;1]`. La y negativa significa que P queda “debajo” del eje x de {1}.

3 ¿Cuánto vale el determinante de esta matriz? 1 0 0 0 1 0 0 0 −1 ¿Es una rotación?

det

det = 1·1·(−1) = **−1**. Es ortonormal pero **no es una rotación**: es una reflexión (como un espejo que invierte z). Convierte un marco de mano derecha en uno de mano izquierda. Si tu código produce algo con det = −1, cambiaste un signo o el orden de dos columnas.

4 Calcula Rx(90°)·Ry(90°) a mano (Corke p. 28). Escribe la matriz fila por fila.

Resultado: \[0 0 1; 1 0 0; 0 1 0\]. Leído por columnas: el nuevo x apunta a y del mundo, el nuevo y apunta a z, el nuevo z apunta a x. Es el resultado que muestra Corke. Si cambias el orden, Ry·Rx da \[0 1 0; 0 0 −1; −1 0 0\]: otra orientación. Compruébalo en el visual 2 con α = β = 90°.

5 T = Tras(1,0,0) · Rx(90°) · Tras(0,1,0) (Corke p. 38). ¿Dónde queda el origen del marco final?

x y z

Avanzas 1 en x → (1,0,0). Giras 90° sobre x: tu “y” ahora apunta a +z del mundo. Avanzas 1 en tu y → **(1, 0, 1)**.

6 T tiene R = Rz(90°) y **t** = (0.1, 0, 0.2) m (la del checklist de Notion). ¿Cuál es la traslación de T⁻¹?

x y z

Rᵀt = (0·0.1 + 1·0 + 0, −1·0.1 + 0 + 0, 0.2) = (0, −0.1, 0.2). Con el signo: −Rᵀt = **(0, 0.1, −0.2)** m. Verificación: T·T⁻¹ debe dar la identidad.

7 Con la misma T, un punto está en B**p** = (0.05, 0, 0) m. ¿Dónde está en {A}?

x y z

R·(0.05, 0, 0) = (0, 0.05, 0). Más t: **(0.1, 0.05, 0.2)** m.

8 Si multiplicas R·Ry(β) (Ry a la derecha), ¿alrededor de qué eje y gira?

El eje y del mundo (fijo)  
El eje y actual del marco, el que ya fue girado por R  
Depende de β

Multiplicar a la **derecha** gira alrededor de los ejes **actuales** del marco. Multiplicar a la izquierda gira alrededor de los ejes fijos. En un brazo siempre multiplicas a la derecha.

### Tareas en MATLAB (el código lo escribes tú)

Crea una carpeta `fase1`. Cada archivo trae la firma y un `TODO`. El script de pruebas te dice qué falla, sin darte la respuesta.

#### Tus rotaciones elementales

Rx.m

```
function R = Rx(theta)
% Rx  Rotación elemental alrededor del eje x. theta en RADIANES.
% Corke p. 27. Se llama Rx (no rotx) para no chocar con otra rotx de MATLAB que usa grados.
% TODO (Carlos): escribe la matriz 3x3.
%   Pista: la fila y la columna de x son "1 y ceros"; el resto es la rotación 2D.
R = [];
end
```

Ry.m y Rz.m

```
% Igual que Rx.m, uno por archivo:
%   function R = Ry(theta)   % ojo con dónde queda el signo menos
%   function R = Rz(theta)
% TODO (Carlos)
```

#### Matriz homogénea, inversa y transformar un punto

htm.m

```
function T = htm(R, t)
% HTM  Arma la transformación homogénea 4x4 desde R (3x3) y t (3x1). Corke Ec. 2.19.
% TODO (Carlos)
end
```

invhtm.m

```
function Ti = invhtm(T)
% INVHTM  Inversa de una HTM SIN usar inv(): usa la estructura [R' -R'*t; 0 0 0 1].
% TODO (Carlos)
end
```

transformar.m

```
function pA = transformar(T_AB, pB)
% TRANSFORMAR  Pasa un punto de {B} a {A}: pA = T_AB * [pB; 1], devolviendo 3x1.
% TODO (Carlos)
end
```

#### Pruebas de la Fase 1

Corre `test_fase1` en la Command Window. Si algo falla, el mensaje te dice qué propiedad no se cumple.

test_fase1.m

```
% test_fase1.m  —  >> test_fase1
tol = 1e-9;
R = Rz(pi/2);
assert(isequal(size(R), [3 3]), 'Rz debe devolver una matriz 3x3');
assert(norm(R - [0 -1 0; 1 0 0; 0 0 1]) < tol, 'Rz(pi/2) no da la matriz esperada');
fs = {@Rx, @Ry, @Rz};
for k = 1:3
    R = fs{k}(0.7);
    assert(norm(R'*R - eye(3)) < tol, sprintf('La rotación %d no es ortonormal (R''*R ~= I)', k));
    assert(abs(det(R) - 1) < tol, sprintf('La rotación %d tiene det ~= +1', k));
end
A = Rx(pi/2)*Ry(pi/2);
B = Ry(pi/2)*Rx(pi/2);
assert(norm(A - [0 0 1; 1 0 0; 0 1 0]) < tol, 'Rx(pi/2)*Ry(pi/2) no coincide con Corke p. 28');
assert(norm(A - B) > 0.5, 'Cambiar el orden debería cambiar el resultado');
T = htm(Rz(pi/2), [0.1; 0; 0.2]);
assert(isequal(size(T), [4 4]), 'htm debe devolver 4x4');
assert(norm(T(4,:) - [0 0 0 1]) < tol, 'La última fila de una HTM es [0 0 0 1]');
Ti = invhtm(T);
assert(norm(T*Ti - eye(4)) < tol, 'T*invhtm(T) debe dar la identidad');
assert(norm(Ti(1:3,4) - [0; 0.1; -0.2]) < tol, 'La traslación de la inversa es -R''*t');
p = transformar(T, [0.05; 0; 0]);
assert(norm(p - [0.1; 0.05; 0.2]) < tol, 'transformar: el punto no quedó donde debe');
T2 = htm(eye(3), [1;0;0]) * htm(Rx(pi/2), [0;0;0]) * htm(eye(3), [0;1;0]);
assert(norm(T2(1:3,4) - [1; 0; 1]) < tol, 'El ejemplo de Corke p. 38 debería terminar en (1,0,1)');
disp('Fase 1: todas las pruebas pasaron ✔')
```

comparar_rst_fase1.m (opcional)

```
% Compara tus funciones contra Robotics System Toolbox (confirma firmas con doc).
d1 = norm(Rx(pi/3) - axang2rotm([1 0 0 pi/3]));
d2 = norm(htm(Rz(0.4), [1;2;3]) - trvec2tform([1 2 3]) * rotm2tform(Rz(0.4)));
fprintf('Diferencias con RST: %.1e y %.1e (deberían ser ~0)\n', d1, d2);
```

#### Extra de Corke (ejercicio 4, p. 41): el cubo que gira

Opcional y muy útil para “ver” las rotaciones con tus propias funciones.

cubo.m

```
% TODO (Carlos):
% a) Define las 8 esquinas de un cubo de lado 1 centrado en el origen (matriz 3x8).
% b) Escribe una función que reciba una HTM, transforme las esquinas con transformar()
%    y dibuje las 12 aristas con plot3.
% c) Anima: for th = linspace(0, 2*pi, 100) ... dibuja con htm(Rx(th), [0;0;0]) ... drawnow
% d) Repite girando sobre varios ejes a la vez y prueba cambiar el orden.
```

**Listo para la Fase 2 cuando…**

- [ ] Explico con mis palabras por qué las columnas de R son los ejes nuevos
- [ ] Paso un punto entre dos marcos en 2D y en 3D a mano
- [ ] Sé por qué el orden de las rotaciones importa
- [ ] test_fase1 pasa en mi MATLAB
- [ ] Invierto una HTM sin inv()

[← F0 Mapa](#f0) [F2 Cinemática →](#f2)

Fase 2 · Corke cap. 7

## Cinemática del brazo: Denavit-Hartenberg, directa e inversa

Con las matrices de la Fase 1 ya puedes describir un brazo entero: un marco por eslabón y una matriz entre cada par. La cinemática directa responde “con estos ángulos, ¿dónde queda la pinza?”. La inversa responde lo contrario: “quiero la pinza aquí, ¿qué ángulos pongo?”.

6–8 h Corke p. 137–162

#### Dónde está en el libro

| 7.1 | Describir un brazo: eslabones, juntas y los 4 parámetros DH | p. 137–140 |
| --- | --- | --- |
| 7.2 | Cinemática directa: robot de 2 eslabones y robot de 6 ejes (Puma 560), base y herramienta | p. 140–146 |
| 7.3 | Cinemática inversa: solución cerrada, numérica, brazos con menos o más de 6 juntas | p. 146–152 |
| 7.5.1 | Offsets de junta: cuando el “cero” del CAD no es el cero de DH | p. 158 |
| 7.5.2 | Cómo sacar los parámetros DH de un brazo real (clave para el CERES) | p. 159–160 |
| 7.5.3 | DH modificado (convención de Craig) | p. 160–162 |

### Conceptos

2.1 Eslabones, juntas y el vector q ✔ entendido

Intuición

Un brazo es una cadena: base (eslabón 0) → junta 1 → eslabón 1 → junta 2 → … → pinza. La junta j mueve al eslabón j. Si tiene N juntas, todo su estado cabe en un vector **q** = (q₁, …, qN). El “espacio articular” son todos los q posibles; el “espacio de tarea” son las poses posibles de la pinza.

Para poner la pinza en cualquier posición *y* cualquier orientación necesitas 6 grados de libertad (3 de posición + 3 de giro). Con 5 juntas hay orientaciones que no alcanzas. Con 7 hay infinitas formas de llegar al mismo punto.

- [ ] Lo entendí

2.2 Los 4 parámetros de Denavit-Hartenberg (estándar) ✔ entendido

Intuición

En vez de dar 6 números para cada matriz entre eslabones, DH pone los marcos con unas reglas fijas y así bastan 4: dos describen el eslabón (qué tan largo es y qué tan torcido) y dos describen la junta (cuánto se desplaza y cuánto gira). En una junta rotacional solo θ cambia; los otros tres son constantes del diseño.

Fórmula (Corke Ec. 7.1–7.2)

j−1Aj = Rz(θj) · Tz(dj) · Tx(aj) · Rx(αj) cθ −sθ·cα sθ·sα a·cθ sθ cθ·cα −cθ·sα a·sθ 0 sα cα d 0 0 0 1

Recorrido: gira θ sobre z, sube d por z, avanza a por el nuevo x, tuerce α sobre ese x.

| Parámetro | Nombre en Corke | Qué mide (DH estándar) |
| --- | --- | --- |
| θj | joint angle | Giro sobre zj−1, de xj−1 a xj. Es la variable de una junta rotacional. |
| dj | link offset | Distancia a lo largo de zj−1, de xj−1 a xj. |
| aj | link length | Distancia a lo largo de xj, de zj−1 a zj (la perpendicular común). |
| αj | link twist | Giro sobre xj, de zj−1 a zj. |

Error común

Mezclar DH estándar con DH modificado (7.5.3): cambian dónde se pone cada marco y el orden de las 4 operaciones. Escoge uno y anótalo. Y ojo con el orden de columnas: Corke escribe `[θ d a α]`, MathWorks `[a α d θ]`.

- [ ] Lo entendí

2.3 Cinemática directa: multiplicar la cadena ✔ entendido

Intuición

Si sabes la matriz de cada eslabón, la pose de la pinza es multiplicarlas todas en orden. Además puedes poner una matriz de **base** al inicio (dónde está montado el brazo en el rover) y una de **herramienta** al final (de la muñeca a la punta de la pinza).

Fórmula (Corke Ec. 7.3–7.4)

TE = Tbase · ⁰A₁(q₁) · ¹A₂(q₂) ⋯ N−1AN(qN) · Ttool

Robot de 2 eslabones (p. 141)

Planar, a₁ = a₂ = 1, todo lo demás 0. La punta queda en x = a₁cos q₁ + a₂cos(q₁+q₂), y = a₁sin q₁ + a₂sin(q₁+q₂). Es tu caso de prueba favorito: lo puedes verificar a mano.

- [ ] Lo entendí

#### Visual 3 · Brazo de 2 eslabones en el plano vertical

El mismo brazo sirve para la Fase 2 (directa e inversa) y la Fase 5 (jacobiano y gravedad). En modo inversa, toca el lienzo para poner el objetivo.

q₁ 40°

q₂ -60°

a₁ 0.40 m

a₂ 0.30 m

m₁ 2.0 kg

m₂ 1.5 kg

carga 5.0 kg

Masas de ejemplo, no del CERES. Eslabones como barras uniformes (centro de masa a la mitad); carga en la punta.

2.4 Cinemática inversa: cerrada y numérica ✔ entendido

Intuición

Ir de la pose a los ángulos es más difícil que al revés. Puede haber varias soluciones (codo arriba o codo abajo), una sola, o ninguna si el punto está fuera de alcance. Para brazos sencillos hay una fórmula cerrada con trigonometría. Para brazos generales, MATLAB busca la solución numéricamente, probando ángulos hasta que la directa coincide con el objetivo.

Solución cerrada del 2 eslabones

cos q₂ = (x² + y² − a₁² − a₂²) / (2a₁a₂) q₁ = atan2(y, x) − atan2(a₂sin q₂, a₁ + a₂cos q₂)

q₂ = ±acos(…): las dos soluciones. Usa siempre `atan2` y no `atan`, porque `atan2` sabe en qué cuadrante estás.

Si el brazo tiene menos de 6 juntas (p. 149)

No puede cumplir los 6 valores de una pose a la vez. Hay que decirle al solucionador qué le importa (por ejemplo, posición sí, giro alrededor de z no). En MathWorks eso se hace con los **pesos** de `inverseKinematics`. Esto aplica si el brazo de CERES tiene 5 juntas.

Error común

Creer el primer resultado numérico sin comprobarlo. Siempre verifica: directa(inversa(objetivo)) ≈ objetivo. Y fíjate en qué solución te dio (codo arriba o abajo): puede chocar con el rover.

- [ ] Lo entendí

2.5 Sacar la tabla DH de un brazo real y los offsets ✔ entendido

Intuición

Con el CAD del CERES vas a hacer esto a mano una vez: poner un eje z en cada junta, trazar la perpendicular común entre ejes vecinos (ese es x) y medir los 4 parámetros. Suele pasar que la posición “cero” del CAD no coincide con θ = 0 de DH. La diferencia es un **offset** fijo que se suma al ángulo (7.5.1).

Receta (Corke 7.5.2, DH estándar)

- Dibuja el brazo en su posición cero y numera las juntas desde la base.
- zj−1 va a lo largo del eje de la junta j.
- xj va por la perpendicular común entre zj−1 y zj. Si los ejes se cortan, x es perpendicular a ambos; si son paralelos, escoges la perpendicular más cómoda.
- Mide θ, d, a, α para cada fila y anota las unidades (metros, radianes).
- Comprueba la directa en 2 o 3 posiciones que puedas medir en el CAD.

Para el CERES

El URDF o el modelo de Simscape que sale del CAD (Fase 3) **no usa DH**: usa la posición y el eje de cada junta directamente. La tabla DH sigue siendo útil para entender el brazo, hacer cálculos a mano y verificar que el modelo importado está bien.

- [ ] Lo entendí

### Ejercicios a mano

1 Una fila DH estándar tiene θ = 90°, d = 0.1 m, a = 0.2 m, α = 90°. ¿Dónde queda el origen del marco {j} y hacia dónde apunta su eje z, vistos desde {j−1}?

x y z z  
j  
·x  
z  
j  
·y  
z  
j  
·z

Posición: (a·cθ, a·sθ, d) = **(0, 0.2, 0.1)**. Eje z: (sθ·sα, −cθ·sα, cα) = **(1, 0, 0)**. Recorrido: giras 90° en z, subes 0.1, avanzas 0.2 por el nuevo x (que apunta a y) y tuerces 90°.

2 Robot de 2 eslabones de Corke (a₁ = a₂ = 1). Con q = (45°, −45°), ¿dónde queda la punta y con qué ángulo φ = q₁ + q₂?

x y φ (°)

x = cos45° + cos0° = **1.7071**, y = sin45° + sin0° = **0.7071**, φ = **0°**. Compruébalo en el visual 3 con a₁ = a₂ = 1.

3 Mismo robot. Quieres la punta en (1, 1). Encuentra las dos soluciones de la inversa.

|q₂| (°) q₁ si q₂>0 (°) q₁ si q₂\<0 (°)

cos q₂ = 0 → q₂ = ±90°. Con q₂ = +90°: q₁ = 45° − 45° = **0°**. Con q₂ = −90°: q₁ = 45° + 45° = **90°**. Verificación de (0°, 90°): x = 1 + cos90° = 1, y = 0 + sin90° = 1 ✓. Pruébalo en el visual 3, modo Inversa.

4 Con a₁ = 0.4 m y a₂ = 0.3 m, ¿cuál es el radio máximo y el mínimo que alcanza la punta?

r máx (m) r mín (m)

rmáx = a₁ + a₂ = **0.7 m**; rmín = |a₁ − a₂| = **0.1 m**. El espacio de trabajo es un anillo (si las juntas giran completas). Justo en el borde de afuera el brazo está estirado: es una singularidad (Fase 5).

5 El brazo de CERES tiene 5 juntas. ¿Qué pasa si le pides a la inversa una pose completa (posición + orientación cualquiera)?

Siempre encuentra solución exacta  
En general no puede cumplir los 6 valores: hay que decirle qué priorizar (pesos)  
Encuentra infinitas soluciones

Con 5 juntas tienes 5 grados de libertad y la pose tiene 6. Hay que escoger qué le importa (por ejemplo, posición y dirección de la pinza, pero no el giro alrededor de su eje). En RST eso se hace con los **pesos** de `inverseKinematics`. Infinitas soluciones es el caso contrario: un brazo redundante, con 7 juntas o más.

### Tareas en MATLAB

#### Una fila DH y la cinemática directa

dh_std.m

```
function A = dh_std(theta, d, a, alpha)
% DH_STD  Transformación de una fila DH estándar: Rz(theta)*Tz(d)*Tx(a)*Rx(alpha). Corke Ec. 7.1.
% Puedes armarla con tus funciones de la Fase 1 o escribir la matriz directamente.
% TODO (Carlos)
end
```

fk_dh.m

```
function T = fk_dh(tabla, q)
% FK_DH  Cinemática directa de un brazo con juntas rotacionales.
%   tabla: N x 4, cada fila [d a alpha offset]   (unidades: m y rad)
%   q:     1 x N ángulos de junta (rad). El ángulo DH de la fila j es q(j) + offset(j).
% TODO (Carlos): empieza con T = eye(4) y multiplica fila por fila (a la DERECHA).
end
```

ik2R.m

```
function Q = ik2R(x, y, a1, a2)
% IK2R  Inversa cerrada del brazo de 2 eslabones. Devuelve 2x2: cada fila es [q1 q2].
% Usa atan2. Si el punto está fuera de alcance, lanza un error con un mensaje claro.
% TODO (Carlos)
end
```

#### Pruebas de la Fase 2

test_fase2.m

```
% test_fase2.m  —  >> test_fase2
tol = 1e-9;
A = dh_std(pi/2, 0.1, 0.2, pi/2);
assert(norm(A - [0 0 1 0; 1 0 0 0.2; 0 1 0 0.1; 0 0 0 1]) < tol, 'dh_std: revisa el orden Rz*Tz*Tx*Rx');
tabla = [0 1 0 0; 0 1 0 0];          % el 2 eslabones de Corke: [d a alpha offset]
T = fk_dh(tabla, [pi/4 -pi/4]);
assert(norm(T(1:2,4) - [1+sqrt(2)/2; sqrt(2)/2]) < tol, 'fk_dh: la punta no quedó donde debe');
Q = ik2R(1, 1, 1, 1);
assert(isequal(size(Q), [2 2]), 'ik2R debe devolver 2 soluciones (matriz 2x2)');
for k = 1:2
    Tk = fk_dh(tabla, Q(k,:));
    assert(norm(Tk(1:2,4) - [1; 1]) < tol, 'ik2R: la directa de tu solución no llega a (1,1)');
end
assert(norm(Q(1,:) - Q(2,:)) > 1e-3, 'ik2R: las dos soluciones deberían ser distintas');
disp('Fase 2: tus funciones pasaron ✔')
```

comparar_rst_fase2.m

```
% Arma el mismo brazo con Robotics System Toolbox y compáralo con tu fk_dh.
robot = rigidBodyTree('DataFormat', 'row');
dhp = [1 0 0 0; 1 0 0 0];             % ¡orden de MathWorks: [a alpha d theta]!
padre = robot.BaseName;
for i = 1:2
    cuerpo = rigidBody(sprintf('eslabon%d', i));
    junta  = rigidBodyJoint(sprintf('junta%d', i), 'revolute');
    setFixedTransform(junta, dhp(i,:), 'dh');
    cuerpo.Joint = junta;
    addBody(robot, cuerpo, padre);
    padre = cuerpo.Name;
end
q = [0.3 -0.8];
T_rst = getTransform(robot, q, 'eslabon2');
T_mia = fk_dh([0 1 0 0; 0 1 0 0], q);
fprintf('Diferencia entre tu directa y la de RST: %.2e\n', norm(T_rst - T_mia));
show(robot, q); view(2); axis equal
% Si la diferencia no es ~0: lee en "doc setFixedTransform" qué hace la opción 'dh'
% y qué pasa con theta en juntas rotacionales.
```

**Listo para la Fase 3 cuando…**

- [ ] Escribo una fila DH y sé qué mide cada parámetro
- [ ] Saco la directa del 2 eslabones a mano y con fk_dh
- [ ] Encuentro las dos soluciones de la inversa
- [ ] test_fase2 pasa y mi directa coincide con RST
- [ ] Tengo un borrador de la tabla DH del CERES

[← F1 Rotaciones](#f1) [F3 CAD →](#f3)

Fase 3 · fuera de Corke

## Del CAD de SolidWorks a MATLAB

Esta fase no está en el libro, porque es de las herramientas de MathWorks. Aquí metes el brazo real del CERES a MATLAB con sus masas e inercias, para usarlo en trayectorias y torques. Puedes empezarla apenas llegue el CAD, en paralelo con la Fase 2: importar no requiere la tabla DH.

3–5 h Confirma cada paso en la doc de R2026a

### Dos caminos para importar

| Camino | Pasos | Te da |
| --- | --- | --- |
| **A · Simscape Multibody Link** | Instalas el complemento de MathWorks para SolidWorks, exportas el ensamble (XML + piezas) y en MATLAB corres `smimport('archivo.xml')`. | Un modelo de Simscape con la geometría y las masas, listo para simular dinámica. Con `importrobot` se puede pasar a `rigidBodyTree`. |
| **B · URDF** | Exportas a URDF desde SolidWorks (con el exportador de URDF para SolidWorks) y en MATLAB corres `importrobot('brazo.urdf')`. | Un `rigidBodyTree` para cinemática y dinámica con RST. También se puede llevar a Simscape. |

Instalación, opciones y nombres exactos de cada paso cambian entre versiones. Antes de empezar, lee la página de `smimport` e `importrobot` en la documentación de tu MATLAB.

### Conceptos

3.1 Cómo debe estar armado el CAD para que importe bien ✔ entendido

Intuición

El importador convierte cada *relación de posición* (mate) entre piezas en una junta. Si el ensamble tiene piezas sueltas o mates de más, el robot sale con juntas fantasma o bloqueado.

- Cada eslabón como una pieza o un subensamble rígido.
- Las juntas definidas con mates concéntrico + coincidente (rotacional), sin mates extra que bloqueen el movimiento.
- La base fija. El ensamble guardado en la posición cero que quieres usar.
- Material asignado a cada pieza, para que las masas y las inercias sean reales.
- Unidades claras: si exportas en mm, convierte a metros en MATLAB.

- [ ] Lo entendí

3.2 Revisar el modelo importado ✔ entendido

Intuición

Importar sin error no significa importar bien. Revisa que los ejes de las juntas apunten a donde deben, que la masa total coincida con SolidWorks y que la directa del modelo coincida con tu tabla DH en varias posiciones. Es la misma idea de verificación del revisor de URDF que planeaste en el repo `ceres-paper`.

- `showdetails(robot)`: lista de cuerpos, juntas y quién es padre de quién.
- `show(robot, homeConfiguration(robot))`: dibujo del brazo en la posición cero.
- Masas: `robot.Bodies{i}.Mass` y centro de masa `robot.Bodies{i}.CenterOfMass`.
- Gravedad: `robot.Gravity = [0 0 -9.81]` (revisa qué eje es “arriba” en tu CAD).

- [ ] Lo entendí

### Ejercicios de comprensión

1 Importas el URDF y la masa total sale 1000 veces mayor que en SolidWorks. ¿Cuál es la causa más probable?

Faltan materiales  
Unidades: se exportó en mm o g y MATLAB espera m y kg  
La gravedad está en el eje equivocado

Un factor de 1000 casi siempre es de unidades (g ↔ kg, mm ↔ m). Revisa las opciones de exportación y las unidades del documento de SolidWorks.

2 El modelo importado se ve bien en `show`, pero un brazo de tu tabla DH y el del URDF dan poses distintas con los mismos q. ¿Qué revisas primero?

Los offsets: el cero del CAD no coincide con el θ = 0 de DH  
El color de las piezas  
La versión de MATLAB

Lo más común es el offset de junta (Corke 7.5.1) o un eje con signo contrario. Compara en q = 0: si ya ahí no coinciden, es un offset o una longitud. Si coinciden en cero pero no al girar, es el sentido de un eje.

### Tareas en MATLAB

#### Importar el brazo de CERES

Cambia el nombre del archivo. Confirma la sintaxis en `doc importrobot` y `doc smimport`.

importar_ceres.m

```
% importar_ceres.m
robot = importrobot('brazo_ceres.urdf', 'DataFormat', 'row');   % camino B (URDF)
% Camino A: smimport('brazo_ceres.xml') crea un modelo de Simscape; revisa en la doc
% cómo pasarlo a rigidBodyTree con importrobot.
showdetails(robot)
q0 = homeConfiguration(robot);
show(robot, q0); axis equal
masa_total = sum(cellfun(@(b) b.Mass, robot.Bodies));
fprintf('Masa total: %.3f kg (compárala con SolidWorks)\n', masa_total);
robot.Gravity = [0 0 -9.81];   % TODO (Carlos): confirma qué eje es "arriba" en tu CAD
```

#### Verificar contra tu tabla DH

verificar_ceres.m

```
% verificar_ceres.m — compara el modelo importado con tu tabla DH del CERES
% TODO (Carlos): llena tablaCERES = [d a alpha offset] por junta (Fase 2)
tablaCERES = [];
nombrePinza = '';            % TODO: nombre del cuerpo final (míralo en showdetails)
rng(1);
for k = 1:20
    q = randomConfiguration(robot);
    T_urdf = getTransform(robot, q, nombrePinza);
    T_dh   = fk_dh(tablaCERES, q);
    fprintf('%2d  error de posición: %.2e m\n', k, norm(T_urdf(1:3,4) - T_dh(1:3,4)));
end
% Si hay error: compara primero en q = 0 (offsets y longitudes), luego girando una junta a la vez.
```

**Listo para la Fase 4 cuando…**

- [ ] El CAD del CERES está en MATLAB como rigidBodyTree
- [ ] La masa total coincide con SolidWorks
- [ ] La directa del modelo coincide con mi tabla DH

[← F2 Cinemática](#f2) [F4 Trayectorias →](#f4)

Fase 4 · Corke cap. 3.1 y 7.4

## Trayectorias: moverse suave y a tiempo

Un **camino** es por dónde pasas; una **trayectoria** es el camino con horario. Las trayectorias suaves evitan saltos de aceleración, y los saltos de aceleración son picos de torque. Aquí está la conexión directa con tu tesis: la forma de la trayectoria cambia el torque pico y la energía.

3–4 h Corke p. 43–51 y 152–158

#### Dónde está en el libro

| 3.1.1 | Trayectoria de 1 dimensión: polinomio de grado 5 (`tpoly`) y perfil trapezoidal (`lspb`) | p. 43–46 |
| --- | --- | --- |
| 3.1.2–3 | Varias juntas a la vez y pasando por puntos intermedios (`mtraj`, `mstraj`) | p. 46–48 |
| 3.1.4–5 | Interpolar orientación (cuaterniones) y movimiento cartesiano (`trinterp`) | p. 48–51 |
| 7.4 | En el brazo: en espacio articular (`jtraj`), cartesiano (`ctraj`), pasar por una singularidad y cambiar de configuración | p. 152–158 |

### Conceptos

4.1 Polinomio de grado 5 (quíntico) ✔ entendido

Intuición

Quieres ir de A a B arrancando y llegando quieto, sin tirones. Eso son 6 condiciones (posición, velocidad y aceleración al inicio y al final), y un polinomio de grado 5 tiene justo 6 coeficientes. Corke dice que se resuelven con el operador `\` de MATLAB.

Caso que arranca y llega en reposo, con τ = t/T

s(τ) = Δ·(10τ³ − 15τ⁴ + 6τ⁵) ṡmáx = 1.875·Δ/T s̈máx ≈ 5.774·Δ/T²

- [ ] Lo entendí

4.2 Perfil trapezoidal (LSPB) ✔ entendido

Intuición

Acelera parejo, va a velocidad constante y frena parejo. La gráfica de velocidad parece un trapecio. Es lo que usan los drivers de motores industriales. Llega con menos aceleración pico que el quíntico, pero la aceleración salta de golpe (tirón infinito), y eso excita vibraciones.

Con velocidad de crucero V

tb = T − Δ/V a = V / tb válido si Δ/T \< V ≤ 2Δ/T

- [ ] Lo entendí

#### Visual 4 · Quíntico contra trapezoidal

Mismo movimiento y mismo tiempo. Mira cómo cambian los picos de velocidad y de aceleración: la aceleración pico es la que se convierte en torque pico.

Δ ángulo 90°

Tiempo T 2.0 s

V del trapecio 1.50·Δ/T

4.3 Espacio articular contra cartesiano ✔ entendido

Intuición

En **espacio articular** interpolas los ángulos: cada junta va suave, pero la pinza dibuja una curva rara. En **espacio cartesiano** interpolas la pose de la pinza (línea recta) y resuelves la inversa en cada instante. La pinza va derecho, pero cerca de una singularidad las juntas pueden pedir velocidades enormes (7.4.3).

Para mover muestras en el rover, lo normal es articular para movimientos grandes y cartesiano solo para acercarse al objeto. En MathWorks: `quinticpolytraj` o `trapveltraj` para articular, y `transformtraj` para cartesiano.

- [ ] Lo entendí

### Ejercicios a mano

1 Polinomio quíntico de 0° a 90° en 2 s, arrancando y llegando quieto. ¿Velocidad y aceleración pico?

ṡ máx (°/s) s̈ máx (°/s²)

ṡmáx = 1.875 × 90 / 2 = **84.4 °/s** (en t = 1 s). s̈máx = 5.774 × 90 / 4 = **129.9 °/s²**. Compáralo en el visual 4.

2 Mismo movimiento con perfil trapezoidal y velocidad de crucero V = 1.5·Δ/T. ¿Cuánto vale V, el tiempo de aceleración tb y la aceleración?

V (°/s) t_b (s) a (°/s²)

V = 1.5 × 90 / 2 = **67.5 °/s**; tb = 2 − 90/67.5 = **0.667 s**; a = 67.5 / 0.667 = **101.25 °/s²**. Menos aceleración pico que el quíntico, pero aparece y desaparece de golpe.

### Tareas en MATLAB

#### Tu polinomio quíntico

quintica.m

```
function [s, sd, sdd] = quintica(q0, qf, T, t)
% QUINTICA  Polinomio de grado 5 de q0 a qf en T segundos, arrancando y llegando en reposo.
% t puede ser un vector fila. Devuelve posición, velocidad y aceleración en esos instantes.
% TODO (Carlos):
%   1) Escribe las 6 condiciones: s(0)=q0, s'(0)=0, s''(0)=0, s(T)=qf, s'(T)=0, s''(T)=0
%   2) Arma la matriz 6x6 M y el vector b, y resuelve c = M\b  (Corke 3.1.1)
%   3) Evalúa s, sd y sdd en t (cuidado con el orden de los coeficientes si usas polyval)
end
```

test_fase4.m

```
% test_fase4.m  —  >> test_fase4
t = linspace(0, 2, 201);
[s, sd, sdd] = quintica(0, pi/2, 2, t);
assert(abs(s(1)) < 1e-9 && abs(s(end) - pi/2) < 1e-9, 'No arranca o no llega donde debe');
assert(abs(sd(1)) < 1e-9 && abs(sd(end)) < 1e-9, 'Debe arrancar y llegar con velocidad 0');
assert(abs(sdd(1)) < 1e-9 && abs(sdd(end)) < 1e-9, 'Debe arrancar y llegar con aceleración 0');
assert(abs(max(sd) - 1.875*(pi/2)/2) < 1e-6, 'La velocidad pico debería ser 1.875*Δ/T');
q_rst = quinticpolytraj([0 pi/2], [0 2], t);     % Robotics System Toolbox
assert(max(abs(q_rst - s)) < 1e-9, 'No coincide con quinticpolytraj');
disp('Fase 4: pruebas pasaron ✔')
```

#### Articular contra cartesiano en el brazo de 2 eslabones

comparar_trayectorias.m

```
% comparar_trayectorias.m — usa fk_dh, ik2R y quintica
tabla = [0 0.4 0 0; 0 0.3 0 0];
pA = [0.5; 0.2];  pB = [0.1; 0.55];          % puntos de ejemplo
t = linspace(0, 2, 101);
% TODO (Carlos):
% 1) Articular: qA = ik2R(pA(1), pA(2), 0.4, 0.3); qB = ... (misma solución en ambos)
%    interpola cada junta con quintica y calcula la punta con fk_dh en cada instante.
% 2) Cartesiano: interpola la punta en línea recta con el mismo perfil s(t)
%    y resuelve ik2R en cada instante.
% 3) Grafica los dos caminos de la punta y las velocidades de junta.
%    ¿Cuál pide velocidades de junta más altas? ¿Qué pasa si la recta pasa cerca del borde?
```

**Listo para la Fase 5 cuando…**

- [ ] Explico la diferencia entre quíntico y trapezoidal
- [ ] test_fase4 pasa
- [ ] Comparé trayectoria articular contra cartesiana

[← F3 CAD](#f3) [F5 Torques →](#f5)

Fase 5 · Corke caps. 8 y 9

## Velocidades, fuerzas y torques

Aquí sale lo que necesitas para escoger motores y reductores y para tu tesis: cuánto torque pide cada junta en cada instante, y de ahí la energía. Primero el jacobiano (cómo se traducen velocidades y fuerzas entre la pinza y las juntas) y luego la ecuación de movimiento completa.

6–8 h Corke p. 171–217 Apénd. G y E

#### Dónde está en el libro

| 8.1 | Jacobiano del manipulador, en el marco del mundo o de la pinza; manipulabilidad | p. 171–180 |
| --- | --- | --- |
| 8.2 | Control por velocidad resuelta y singularidades | p. 180–186 |
| 8.3 | Fuerzas: de una fuerza en la pinza a torques en las juntas | p. 186–187 |
| 9.1 | Ecuación de movimiento: gravedad, inercia, Coriolis, efecto de la carga | p. 191–200 |
| 9.2 | Tren de transmisión: reductor y fricción | p. 200–202 |
| 9.3–9.4 | Dinámica directa (simular) y control de juntas | p. 202–215 |

### Conceptos

5.1 El jacobiano y las singularidades ✔ entendido

Intuición

El jacobiano J(q) es una matriz que dice: si muevo las juntas a estas velocidades, la pinza se mueve a esta velocidad. Depende de la postura. En una **singularidad** (por ejemplo, el brazo totalmente estirado) hay una dirección en la que la pinza no se puede mover, por rápido que giren las juntas. El determinante de J vale 0.

Fórmulas (Corke Ec. 8.2)

**ν** = J(q) · **q̇** 2 eslabones: J = −a₁s₁ − a₂s₁₂ −a₂s₁₂ a₁c₁ + a₂c₁₂ a₂c₁₂ det J = a₁a₂·sin q₂

s₁₂ = sin(q₁+q₂). En el visual 3, modo Jacobiano, la elipse muestra hacia dónde se mueve fácil la pinza; se aplana al estirar el brazo.

Error común

Comparar el jacobiano de Corke con el de MathWorks sin fijarte en el orden de filas: Corke pone primero velocidad lineal y luego angular; `geometricJacobian` pone primero la angular.

- [ ] Lo entendí

5.2 Fuerza en la pinza → torque en las juntas ✔ entendido

Intuición

El mismo jacobiano, transpuesto, convierte una fuerza en la pinza (por ejemplo, el peso de una muestra de 5 kg) en el torque que debe hacer cada junta para sostenerla. Así sacas rápido el torque estático de la carga sin toda la dinámica.

Fórmula (Corke 8.3.2)

**τ** = Jᵀ(q) · **w** w = fuerza (y momento) en la pinza

- [ ] Lo entendí

5.3 La ecuación de movimiento del brazo ✔ entendido

Intuición

El torque de cada junta se reparte en: sostener el peso (gravedad), acelerar las masas (inercia), los efectos de girar varias juntas a la vez (Coriolis y centrífugo) y vencer la fricción. Para movimientos lentos domina la gravedad; para movimientos rápidos, la inercia.

Fórmula (Corke Ec. 9.1)

**τ** = M(q)·q̈ + C(q, q̇)·q̇ + F(q̇) + G(q) + Jᵀ·**w**

- **M(q)**: matriz de inercia, cambia con la postura (9.1.2).
- **C(q, q̇)**: Coriolis y centrífugo (9.1.3).
- **F**: fricción viscosa y de Coulomb (9.2.1).
- **G(q)**: carga gravitacional (9.1.1).

Corke la calcula con Newton-Euler recursivo (`rne`). Tú tienes tus ecuaciones de Lagrange: deben dar lo mismo. En MathWorks: `inverseDynamics`, `gravityTorque`, `massMatrix`, `velocityProduct`.

Error común

Dar la inercia de SolidWorks respecto al marco equivocado. RST la pide respecto al marco del cuerpo; SolidWorks la puede dar respecto al centro de masa o a otro sistema. Revisa la documentación y usa el teorema de Steiner si toca.

- [ ] Lo entendí

5.4 Reductor: lo que ve el motor ✔ entendido

Intuición

Con un reductor de relación G, el motor hace G veces menos torque, pero gira G veces más rápido. La inercia del motor, vista desde la junta, se multiplica por G² (9.2). Por eso un reductor grande hace que la inercia del motor pese tanto como la del eslabón.

Fórmulas

τmotor = τjunta / (G·η) ωmotor = G·ωjunta Jvista en junta = G²·Jmotor

- [ ] Lo entendí

5.5 De torque a energía (fuera de Corke, para tu tesis) ✔ entendido

Intuición

La potencia mecánica de una junta es torque por velocidad. Integrada en el tiempo da la energía. Corke no lo trata directamente. Para la batería del rover también cuentan las pérdidas del motor (corriente al cuadrado por resistencia), y esa es una decisión de modelo que debes acordar con Jesús.

Pj(t) = τj(t)·q̇j(t) E = ∫ Σj Pj dt

- [ ] Lo entendí

Usa el [visual 3 de la Fase 2](#f2) en modo Jacobiano y Gravedad para ver estos conceptos.

### Ejercicios a mano

1 Robot de 2 eslabones con a₁ = a₂ = 1. ¿Cuánto vale det J con q₂ = 0° y con q₂ = 90°?

det J (q₂=0°) det J (q₂=90°)

q₂ = 0 → det J = **0**: brazo estirado, singular, la punta no se puede mover en la dirección del brazo. q₂ = 90° → det J = **1**: la postura más “ágil” de este brazo.

2 Brazo horizontal (q = 0, 0) en el plano vertical: a₁ = 0.4 m, a₂ = 0.3 m, m₁ = 2 kg, m₂ = 1.5 kg (barras uniformes) y una carga de 5 kg en la punta. g = 9.81 m/s². ¿Torque por gravedad en cada junta? (Números de ejemplo, no del CERES.)

τ₁ (N·m) τ₂ (N·m)

τ₂ = 9.81·(1.5·0.15 + 5·0.3) = **16.92 N·m**. τ₁ = 9.81·(2·0.2 + 1.5·0.55 + 5·0.7) = **46.35 N·m**. La carga sola aporta 34.3 de los 46.4 en el hombro: por eso la carga de 5 kg define los motores.

3 Comprueba la parte de la carga con τ = −Jᵀ·F, donde F = (0, −5·9.81) N es el peso en la punta y q = (0, 0).

τ₁ carga τ₂ carga

Jᵀ·F = (0.7·(−49.05), 0.3·(−49.05)) = (−34.3, −14.7). Con el signo: **(34.3, 14.7) N·m**. Coincide con la parte de la carga del ejercicio anterior: dos caminos, mismo resultado.

4 El hombro pide 46.35 N·m. Usas un reductor cicloidal G = 30 con eficiencia 0.85. ¿Qué torque hace el motor? Si el rotor del motor tiene inercia 1×10⁻⁴ kg·m², ¿cuánta inercia “ve” la junta?

τ motor (N·m) J vista (kg·m²)

τmotor = 46.35/(30·0.85) = **1.82 N·m**. J = 30²·10⁻⁴ = **0.09 kg·m²**. Para comparar: una barra de 2 kg y 0.4 m girando por un extremo tiene m·L²/3 ≈ 0.107 kg·m², o sea que la inercia del motor pesa casi lo mismo que el eslabón.

5 Una junta sostiene 20 N·m mientras gira a 1 rad/s durante 2 s. ¿Potencia mecánica y energía?

P (W) E (J)

P = 20 × 1 = **20 W**; E = 20 × 2 = **40 J**. Ojo: si la junta estuviera quieta sosteniendo la carga, la potencia mecánica sería 0, pero el motor igual gasta energía en calor (corriente × resistencia). Ese es el tipo de supuesto que debes acordar con Jesús para el paper.

### Tareas en MATLAB

#### Jacobiano y gravedad del brazo de 2 eslabones

jacobiano2R.m

```
function J = jacobiano2R(q, a1, a2)
% JACOBIANO2R  Jacobiano lineal 2x2 de la punta (plano). Corke 8.1.
% TODO (Carlos): deriva x(q) y y(q) respecto a q1 y q2.
end
```

gravedad2R.m

```
function tau = gravedad2R(q, a1, a2, m1, m2, mp, g)
% GRAVEDAD2R  Torque para sostener el brazo en el plano vertical (2x1, N·m).
% Eslabones = barras uniformes (centro de masa a la mitad); mp = carga en la punta.
% Puedes usar tus ecuaciones de Lagrange (término G(q)) o estática directa.
% TODO (Carlos)
end
```

test_fase5.m

```
% test_fase5.m  —  >> test_fase5
q = [0.3 0.9];  h = 1e-6;
p = @(q) [0.4*cos(q(1)) + 0.3*cos(q(1)+q(2)); 0.4*sin(q(1)) + 0.3*sin(q(1)+q(2))];
Jnum = [(p(q+[h 0]) - p(q-[h 0]))/(2*h), (p(q+[0 h]) - p(q-[0 h]))/(2*h)];
assert(norm(jacobiano2R(q, 0.4, 0.3) - Jnum) < 1e-6, 'Tu jacobiano no coincide con la derivada numérica');
assert(abs(det(jacobiano2R([0.5 0], 0.4, 0.3))) < 1e-12, 'Con q2 = 0 el brazo está estirado: det(J) debe ser 0');
tau = gravedad2R([0 0], 0.4, 0.3, 2, 1.5, 5, 9.81);
assert(norm(tau(:) - [46.35225; 16.92225]) < 1e-6, 'gravedad2R: revisa los brazos de palanca de cada masa');
F = [0; -5*9.81];
tau_carga = -jacobiano2R([0 0], 0.4, 0.3)' * F;
tau_sin   = gravedad2R([0 0], 0.4, 0.3, 2, 1.5, 0, 9.81);
assert(norm(tau(:) - tau_sin(:) - tau_carga) < 1e-9, 'La parte de la carga no cuadra con J''*F');
disp('Fase 5: pruebas pasaron ✔')
```

#### Tu primer mapa de calor de torque (semilla de la tesis)

Este script ya está completo: solo usa tu función. Cambia los números por los del CERES cuando los tengas.

mapa_torque.m

```
% mapa_torque.m — |tau1| por gravedad en todo el espacio articular (datos de ejemplo)
q1 = linspace(-pi/2, pi/2, 121);  q2 = linspace(-pi, pi, 241);
[Q1, Q2] = meshgrid(q1, q2);
T1 = zeros(size(Q1));
for k = 1:numel(Q1)
    tau = gravedad2R([Q1(k) Q2(k)], 0.4, 0.3, 2, 1.5, 5, 9.81);
    T1(k) = tau(1);
end
imagesc(rad2deg(q1), rad2deg(q2), abs(T1)); axis xy; colorbar
xlabel('q_1 (°)'); ylabel('q_2 (°)'); title('|\tau_1| por gravedad (N·m) — DATOS DE EJEMPLO')
```

#### Torque y energía en una trayectoria del CERES

Necesita el modelo de la Fase 3. El cálculo de energía es una suposición simple: acuérdala con Jesús.

torque_trayectoria.m

```
% torque_trayectoria.m
% TODO (Carlos): q_ini y q_fin como vectores COLUMNA del tamaño del número de juntas
t = linspace(0, 3, 301);
[q, qd, qdd] = quinticpolytraj([q_ini q_fin], [0 3], t);
n = numel(q_ini);
tau = zeros(numel(t), n);
for k = 1:numel(t)
    tau(k,:) = inverseDynamics(robot, q(:,k)', qd(:,k)', qdd(:,k)');
end
P = sum(tau .* qd', 2);       % potencia mecánica total (W)
E = trapz(t, abs(P));         % SUPOSICIÓN: sin regeneración ni pérdidas del motor
fprintf('Torque pico por junta (N·m): %s\n', mat2str(max(abs(tau)), 3));
fprintf('Energía mecánica (J): %.2f\n', E);
plot(t, tau); xlabel('t (s)'); ylabel('\tau (N·m)'); grid on
```

**Cerraste la ruta cuando…**

- [ ] Sé qué es una singularidad y la veo en el jacobiano
- [ ] Calculo torques estáticos con J transpuesta
- [ ] test_fase5 pasa
- [ ] Tengo mi primer mapa de calor de torque
- [ ] Saqué torque y energía de una trayectoria del CERES

[← F4 Trayectorias](#f4)