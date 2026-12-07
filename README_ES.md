[English](README.md) | **Español**

# Red Three VR

Versión PCVR del recomp de **Star Wars: Rogue Squadron III – Rebel Strike** (GameCube), por LoKuS.

Basado en la versión 0.3.1 de Red Three: https://github.com/TypingTurtle/red_three

**No se incluyen datos del juego**: necesitas tu propia imagen de disco de la versión estadounidense
(`GLRE64`), en `.iso`, `.gcm`, `.ciso`, `.rvz` o `.wia`, tanto para las descargas como para tu propia
compilación. No hace falta ningún otro disco, tampoco para jugar en castellano.

**Descarga**: el zip para Windows está en la página de [Releases](../../releases). Descomprímelo
donde quieras y ejecuta `red_three.exe`; si no encuentra el disco, el launcher lo pide (un
`GLRE64.rvz` junto a `red_three.exe` se encuentra solo). El zip es portable (todo lo tuyo se queda en
su carpeta `user`) y lleva el runtime de Visual C++. La primera vez, el juego dice que la tarjeta de
memoria contiene datos dañados, porque es nueva: elige "Formatear".

## Realidad virtual

- Un visor con OpenXR activo antes de arrancar: Virtual Desktop, Quest Link o SteamVR.
- Pestaña **VR** del launcher > **Jugar en VR** arranca en el visor a partir del siguiente inicio;
  `red_three.exe --xr` lo hace solo esa vez y `red_three.exe --no-xr` arranca en el monitor.
- Misiones en 3D estereoscópico con seguimiento de cabeza, en vuelo, a pie y en caminantes, con el
  HUD a distancia fija. Menús, hangar y cinemáticas van en una pantalla virtual, con profundidad 3D
  ajustable en el hangar y las cinemáticas.
- Los mandos Touch vibran cuando el juego usa la vibración. No hace falta un gamepad, aunque también
  funciona.

La pestaña VR:

| Ajuste | Qué hace |
|---|---|
| Frecuencia de refresco | la del visor: la suya, 72, 80, 90 o 120 Hz (el juego sigue a 60 fps) |
| Resolución | líneas que se dibujan por ojo, de Baja (1728) a Godlike (3200), la del visor o la de la página Pantalla |
| 3D estéreo en vuelo | desactivado: todo en la pantalla virtual |
| Distancia del HUD | de cerca a muy lejos |
| Rango de visión | cuánto mundo se dibuja alrededor de la cámara del juego (de 3x a 8x). Súbelo si falta suelo a los lados; bájalo si lo lejano aparece tarde |
| Resetear zoom de cámara | deshace el zoom hecho con el grip derecho |
| Invertir eje Y en vuelo | stick arriba sube y abajo baja. Solo en naves: a pie, en caminantes y en los menús no cambia nada |
| Ordenador de puntería alterna | Y lo activa y lo desactiva, en vez de mantenerlo pulsado |
| Tamaño / profundidad de pantalla | la pantalla virtual |

### Mandos Touch

| Control | Qué hace |
|---|---|
| A, B, X, Y | los botones de GameCube de la misma letra (mantener B 1 segundo: saltar cinemática) |
| Gatillos | L y R (frenar y acelerar en vuelo; a pie, R agacha) |
| Stick izquierdo | dirigir / caminar |
| Stick derecho | C-stick |
| Grip derecho | Z |
| Grip izquierdo + stick izquierdo | cruceta: órdenes a tu escuadrón |
| Grip derecho + stick derecho arriba / abajo | acercar o alejar la cámara en vuelo |
| Grip derecho + stick derecho izquierda / derecha | profundidad 3D |
| Botón de menú | Start |
| Clic del stick izquierdo | abre el menú de Red Three |

### Problemas conocidos en VR

- El fondo del menú de pausa es una imagen fija que sigue a la cabeza.
- La pantalla partida de dos jugadores no está probada en VR, ni tampoco todas las misiones y naves.
- Los problemas propios de Red Three están en [docs/KNOWN_ISSUES.md](docs/KNOWN_ISSUES.md) (en inglés).

## Castellano

Los textos y subtítulos en castellano ya están en el disco USA: PANTALLA > Idioma del juego > Español.
Las voces siguen en inglés: ninguna edición del juego las tiene en castellano. El ajuste **Idioma**,
aparte, pone en castellano el launcher y los menús de Red Three.

## Compilar (Windows)

Necesitas Python 3, Visual Studio 2022 Build Tools con C++ y sus herramientas Clang, CMake 3.25 o
posterior y Ninja. Clona este repositorio con `--recursive` y, desde su carpeta:

```powershell
# 1. Extraer el código que el juego guarda en sus ficheros de datos (sin él, las cinemáticas van lentas)
python tools/extract_resource_code.py "<tu Rebel Strike.rvz>" ../rescode

# 2. Compilar (30 minutos o más la primera vez)
powershell -ExecutionPolicy Bypass -File tools\build.ps1 -Disc "<tu Rebel Strike.rvz>" -BuildDir build\rs -CMakeArgs "-DR2_GAME=GLRE64 -DR2_EXTRA_CODE=<ruta completa de rescode>"

# 3. Ejecutar
build\rs\red_three.exe
```

El código C++ generado a partir de tu disco queda en `build/`: no lo subas ni lo compartas.

`tools\make_release_vr.ps1` empaqueta la compilación en
`build\release-vr\RedThreeVR-v<versión>-windows-x64.zip`.

## Jugar

- **Menú**: F1, o Back en un mando, abre los mismos ajustes que el launcher.
- **Mandos**: Xbox, PlayStation y casi todos los demás. En un mando de Xbox los botones coinciden por
  letra. Se pueden reasignar en la página Controles.
- **Teclado**: WASD o flechas para volar, Espacio = A, Shift izquierdo = B, E = X, Q = Y, R = Z,
  1 / 2 = L / R, Enter = Start, TFGH = cruceta, IJKL = C-stick.
- **Teclas**: F11 pantalla completa, F5 guardar estado, F8 cargar estado, F6 / F7 cambiar de ranura.
- **Patrón de tramado** (PANTALLA): el original de GameCube, que a alta resolución se ve como una
  rejilla en el cielo. Desactivado de serie.
- **Trucos**: todas las contraseñas del juego como interruptores, en la pestaña Trucos.
- **Tus ficheros**: ajustes, tarjeta de memoria, estados guardados, logs y caché de shaders están en
  `user`, junto a `red_three.exe`. Para actualizar, descomprime la versión nueva y copia en ella esa
  carpeta.

Lo demás (cooperativo y versus, gráficos, sonido, packs de texturas) es como en Red Three: mira
[su README](docs/RED_THREE_README.md) (en inglés).

## Informar de un problema

Di qué pasó y en qué parte del juego, qué visor usas y cómo lo conectas (Virtual Desktop, Quest Link,
SteamVR), y adjunta el log de esa sesión, de `user\logs`. Informa aquí de los problemas de la versión
VR, no a los autores de Red Three o Red Two.

## Créditos

- [Red Three](https://github.com/TypingTurtle/red_three), de TypingTurtle: la recompilación de Rebel
  Strike en la que se basa esta versión. Los arreglos que tomó de otros proyectos están en
  [su README](docs/RED_THREE_README.md#borrowed-fixes).
- [Red Two](https://github.com/gminustwo/red_two), de gminustwo y colaboradores: el recompilador, el
  runtime, los gráficos, el audio, los menús y el launcher de los que parte Red Three.
- [Red Two VR](https://github.com/lokus77/RedTwoVR), de LoKuS: la parte VR y los menús en castellano.
- [Aurora](https://github.com/encounter/aurora) se encarga del dibujado y
  [OpenXR](https://github.com/KhronosGroup/OpenXR-SDK), de Khronos, de la conexión con el visor.

## Legal

Se publica bajo la [licencia MIT](LICENSE). Cubre solo el código propio de este repositorio, no el
código del juego que una compilación (y las descargas) contienen en forma recompilada.

Este repositorio no contiene código ni recursos del juego. Star Wars, Rogue Leader y Rebel Strike son
marcas de Lucasfilm Ltd.; GameCube es una marca de Nintendo. Este proyecto no está afiliado a ellos
ni cuenta con su respaldo.
