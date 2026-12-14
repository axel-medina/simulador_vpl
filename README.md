<div align="center">

# 🧪 Simulador VPL para C

**Practicá simulacros de examen en tu compu, como si tuvieras el VPL**

![Lenguaje](https://img.shields.io/badge/Lenguaje-C-00599C?style=for-the-badge&logo=c&logoColor=white)
![Sistema](https://img.shields.io/badge/Sistema-Windows-0078D6?style=for-the-badge)
![Editor](https://img.shields.io/badge/VS%20Code-opcional-6C4AB6?style=for-the-badge)

[Instalación](#descargar) •
[Primera prueba](#probar) •
[Simulacros](#simulacro) •
[Uso diario](#diario) •
[Ayuda](#ayuda)

</div>

---

## ✨ ¿Qué hace?

Al VPL (Laboratorio Virtual de Programación) solo tenemos acceso cuando el profesor pone un ejercicio. Con este simulador podés practicar cuando quieras:

| 1️⃣ 🤖 | 2️⃣ 💻 | 3️⃣ 🧪 | 4️⃣ 📊 |
|:---:|:---:|:---:|:---:|
| **La IA crea**<br>el ejercicio | **Vos programás**<br>la solución | **El simulador**<br>la prueba | **Ves**<br>tu nota |

🔁 **¿Algún caso falla?** Corregí tu código y volvé a probar.

Así se ve un resultado:

```text
Suma simple: OK
Con negativos: FALLO
Entrada:
-4 10

Esperado:
6

Obtenido:
14

1 de 2 correctos
Nota: 50 / 100
```

<a id="inicio"></a>

## 🗺️ Guía rápida

| Paso | Qué vas a hacer | Cuántas veces |
|:---:|---|:---:|
| 1 | [Descargar el simulador](#descargar) | Una sola |
| 2 | [Instalar el compilador](#compilador) | Una sola |
| 3 | [Probar que todo funciona](#probar) | Una sola |
| 4 | [Armar un simulacro](#simulacro) | Cada práctica |
| 5 | [Cargar los casos de prueba](#casos) | Cada práctica |
| 6 | [Probar tu solución](#diario) | Cada práctica |

---

<a id="descargar"></a>

## 📥 Paso 1 · Descargar el simulador

1. En esta página de GitHub, tocá el botón verde **Code** y después **Download ZIP**.
2. Hacé clic derecho sobre el ZIP y elegí **Extraer todo**. No uses los archivos desde adentro del ZIP.
3. Guardá la carpeta en un lugar sin tildes ni ñ en la ruta, por ejemplo `C:\LP1\simulador-vpl`.

Adentro vas a encontrar:

| Archivo o carpeta | Para qué sirve |
|---|---|
| `probar.bat` | Compilar y probar **sin VS Code** |
| `.vscode` | Tareas ya configuradas **para VS Code** |
| `simulador_vpl_*.ps1` | El simulador en sí (no hace falta tocarlos) |
| `ejemplo` | Un ejercicio listo para probar |

---

<a id="compilador"></a>

## ⚙️ Paso 2 · Instalar el compilador

El compilador (`gcc`) convierte tu código en un programa. Se hace **una sola vez**.

### 2.1 Instalar

Descargá **codeblocks-25.03mingw-setup.exe** desde la [página oficial de Code::Blocks](https://www.codeblocks.org/downloads/binaries) e instalalo con las opciones que vienen marcadas. Tiene que ser el que dice **mingw**, porque trae el compilador.

### 2.2 Avisarle a Windows dónde está `gcc`

1. Abrí el menú Inicio y buscá **variables de entorno**.
2. Entrá en **Editar las variables de entorno del sistema** y tocá **Variables de entorno**.
3. En la lista de arriba, seleccioná **Path** y tocá **Editar**. Si no existe, crealo con **Nueva**.
4. Tocá **Nuevo** y pegá esta ruta:

   ```text
   C:\Program Files\CodeBlocks\MinGW\bin
   ```

5. Aceptá todas las ventanas.

### 2.3 Comprobar

Abrí una ventana **nueva** de PowerShell (buscala en el menú Inicio) y escribí:

```powershell
gcc --version
```

Si aparece un número de versión, ya está. Si dice que no reconoce `gcc`, revisá la ruta del punto anterior.

---

<a id="probar"></a>

## ✅ Paso 3 · Probar que todo funciona

Usá la carpeta `ejemplo`. Elegí **una** de las dos formas.

### Opción A: sin VS Code

Arrastrá la carpeta `ejemplo` y soltala **encima** de `probar.bat`.

> [!NOTE]
> Si Windows muestra un aviso azul de protección, tocá **Más información** y **Ejecutar de todas formas**.

### Opción B: con VS Code

1. Instalá [VS Code](https://code.visualstudio.com/).
2. En la sección **Extensiones** (`Ctrl + Shift + X`), instalá **C/C++ Runner** (de *franneck94*). Es la que compila y crea `build\Debug\outDebug.exe`.
3. Entrá en **Archivo > Abrir carpeta** y elegí la carpeta `simulador-vpl` completa (no solo `ejemplo`). Si pregunta si confiás en los autores, aceptá.
4. Abrí `ejemplo/main.c`.
5. En la barra de abajo, tocá el nombre de la carpeta y elegí `ejemplo`.
6. Compilá con `Ctrl + Alt + B`.
7. Entrá en **Terminal > Ejecutar tarea** y elegí **Probar casos C - Proyecto actual**.

Las tareas ya vienen configuradas. Si querés entender cómo, o usarlas desde otra carpeta, mirá [Configurar las tareas](#tareas).

> [!TIP]
> 🎉 En los dos casos tiene que aparecer **Nota: 100 / 100**.

---

<a id="tareas"></a>

## 🛠️ Configurar las tareas de VS Code

Una **tarea** es un atajo que VS Code ejecuta por vos. Elegí **un solo caso**.

### Caso 1: usás la carpeta `simulador-vpl` (recomendado)

No tenés que configurar nada. Las tareas están en `.vscode/tasks.json` y aparecen al abrir la carpeta completa.

### Caso 2: querés usarlas desde cualquier carpeta

<details>
<summary><b>Ver la configuración paso a paso</b></summary>
<br>

> [!WARNING]
> **Tenés que cambiar las rutas.** El código de abajo usa `C:\\LP1\\simulador-vpl` solo como ejemplo. Reemplazala en las **dos** tareas por la carpeta donde guardaste el simulador, usando `\\` doble. Si no la cambiás y tu carpeta es otra, las tareas no van a funcionar.

1. Presioná `Ctrl + Shift + P`.
2. Escribí **Tasks: Open User Tasks** (en español: **Tareas: Abrir tareas de usuario**) y presioná Enter. Si pide una plantilla, elegí **Others**.
3. Reemplazá el contenido por este. Si ya tenías tareas propias, agregá solo los dos bloques dentro de `"tasks"`.

```json
{
    "version": "2.0.0",
    "tasks": [
        {
            "label": "Probar casos C - Proyecto actual",
            "type": "process",
            "command": "powershell.exe",
            "args": [
                "-NoProfile",
                "-ExecutionPolicy", "Bypass",
                "-File", "C:\\LP1\\simulador-vpl\\simulador_vpl_proyecto_actual.ps1",
                "-Raiz", "${workspaceFolder}"
            ],
            "options": { "cwd": "${fileDirname}" },
            "presentation": { "reveal": "always", "clear": true },
            "problemMatcher": []
        },
        {
            "label": "Probar casos C - Elegir carpeta",
            "type": "process",
            "command": "powershell.exe",
            "args": [
                "-NoProfile",
                "-STA",
                "-ExecutionPolicy", "Bypass",
                "-File", "C:\\LP1\\simulador-vpl\\simulador_vpl_elegir_carpeta.ps1",
                "-Raiz", "${workspaceFolder}"
            ],
            "options": { "cwd": "${workspaceFolder}" },
            "presentation": { "reveal": "always", "clear": true },
            "problemMatcher": []
        }
    ]
}
```

4. Cambiá `C:\\LP1\\simulador-vpl` por **tu ruta** (aparece dos veces). En este archivo cada `\` se escribe doble: `\\`.
5. Guardá con `Ctrl + S`.

Para usarlas, abrí primero una carpeta en VS Code (**Archivo > Abrir carpeta**) y después un archivo `.c`.

</details>

<details>
<summary><b>⌨️ Opcional: probar con un atajo de teclado</b></summary>
<br>

1. Presioná `Ctrl + Shift + P` y elegí **Preferences: Open Keyboard Shortcuts (JSON)**.
2. Agregá esto dentro de los corchetes `[ ]`:

```json
{
    "key": "ctrl+alt+p",
    "command": "workbench.action.tasks.runTask",
    "args": "Probar casos C - Proyecto actual"
}
```

Ahora `Ctrl + Alt + P` prueba el programa. Antes compilá con `Ctrl + Alt + B`.

</details>

---

<a id="simulacro"></a>

## 📝 Paso 4 · Armar un simulacro

### 4.1 Pedile el ejercicio a una IA

Copiá este pedido y cambiá lo que está entre corchetes:

```text
Sos profesor de programación en C. Creá un simulacro de examen tipo VPL.
Temas: [por ejemplo: vectores, cadenas, structs, listas enlazadas]
Cantidad de ejercicios: [1]
Dificultad: [intermedia]

Para cada ejercicio dame:
1. El enunciado, con el formato exacto de entrada y de salida.
2. Los casos de prueba en un solo bloque, con formato VPL: Case =, input =, output =.

Incluí casos límite y no uses tildes en entradas ni salidas.
El programa no debe mostrar mensajes para pedir datos.
No me des la solución hasta que yo la pida.

Ejemplo del formato:

Case = Suma simple
input = 2 3
output = 5
```

### 4.2 Creá las carpetas

Creá una carpeta `mis_ejercicios` dentro del simulador, con **una subcarpeta por ejercicio**:

```text
simulador-vpl
└── mis_ejercicios
    ├── ejercicio1
    │   ├── main.c
    │   └── casos.txt
    └── ejercicio2
        ├── main.c
        ├── func.c
        ├── lib.h
        └── casos.txt
```

- `main.c` y `casos.txt` van en **la misma carpeta**.
- Podés usar un solo `.c` o el formato de 3 archivos.
- Se compilan **todos los `.c` de la carpeta**, así que no mezcles dos ejercicios.

Para escribir el código podés usar VS Code, Code::Blocks, el Bloc de notas o el editor que quieras. Lo importante es **guardar** antes de probar.

---

<a id="casos"></a>

## 🧾 Paso 5 · Los casos de prueba

Pegá los casos que te dio la IA en un archivo llamado `casos.txt`. En el Bloc de notas, guardalo con ese nombre y fijate que no quede como `casos.txt.txt`.

Cada caso tiene tres partes:

```text
Case = Suma simple
input = 2 3
output = 5

Case = Varias lineas
input = 3
10 20 30
output = Total: 60
```

- `Case =` es el nombre del caso.
- `input =` es lo que tu programa va a leer (como si lo escribieras por teclado).
- `output =` es lo que tu programa tiene que mostrar.

Si la entrada o la salida tienen varios renglones, seguí escribiendo abajo.

**Reglas:**

- Cada caso empieza con `Case =`.
- No dejes renglones vacíos entre `input` y `output`, porque cuentan como entrada.
- No uses tildes ni ñ en entradas ni salidas.

> [!IMPORTANT]
> La IA se puede equivocar: **revisá las salidas esperadas** antes de culpar a tu código.

---

<a id="diario"></a>

## 🚀 Paso 6 · Uso diario

### Sin VS Code

1. Escribí tu código y **guardá**.
2. Arrastrá la carpeta del ejercicio encima de `probar.bat`.
3. Corregí lo que falle, guardá y presioná una tecla en la ventana para probar de nuevo.

`probar.bat` compila y prueba todo solo.

### Con VS Code

1. Abrí la carpeta `simulador-vpl`.
2. Abrí cualquier archivo del ejercicio (por ejemplo su `main.c`).
3. **Guardá** con `Ctrl + S`.
4. Mirá en la barra de abajo que esté elegida **la carpeta de ese ejercicio**.
5. Compilá con `Ctrl + Alt + B`.
6. Entrá en **Terminal > Ejecutar tarea** y elegí una:

| Tarea | Qué hace |
|---|---|
| **Probar casos C - Proyecto actual** | Prueba el ejercicio del archivo abierto |
| **Probar casos C - Elegir carpeta** | Te deja elegir otra carpeta y la prueba |

Ninguna de las dos compila: **si cambiaste el código, compilá antes**.

---

<a id="consideraciones"></a>

## ⚠️ Consideraciones importantes

- **No muestres mensajes de más.** Un `printf("Ingrese un numero: ");` cuenta como salida y hace fallar el caso.
- **La salida tiene que ser exacta.** Importan las mayúsculas y los espacios. Solo se ignoran los espacios al final de cada renglón y los renglones vacíos del final.
- **Si se queda colgado**, probablemente hay un ciclo infinito o el programa espera más datos. Presioná `Ctrl + C`.
- **En VS Code, compilá antes de probar.** Si no, se prueba la versión vieja del programa.
- **No reemplaza al VPL real.** La nota es orientativa: el VPL puede tener otros casos o comparar distinto.

---

<a id="ayuda"></a>

## 🆘 Problemas comunes

| Mensaje o problema | Solución |
|---|---|
| `gcc` no se reconoce | Repetí el Paso 2.2 y **cerrá y volvé a abrir** VS Code o la ventana |
| `No existe casos.txt` | Ponelo en la misma carpeta que `main.c` y revisá el nombre |
| `No existe .\build\Debug\outDebug.exe` | Compilá con `Ctrl + Alt + B` y revisá que esté elegida la carpeta correcta |
| `multiple definition of main` | Hay dos `main` en la misma carpeta |
| `Permission denied` al compilar | El programa anterior sigue abierto: cerralo |
| No aparecen las tareas en VS Code | Abrí la carpeta `simulador-vpl` completa, no una subcarpeta |
| Falla y se ve igual | Revisá mayúsculas, espacios y signos |

---

<div align="center">

**¡Éxitos en el examen!** 💪

[⬆️ Volver a la guía rápida](#inicio)

</div>
