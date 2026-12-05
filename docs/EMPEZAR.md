# Tu primer proyecto, desde cero

Esta guía no da nada por sabido. Cada paso es una sola acción.
Si algo no sale como dice aquí, busca el mensaje en [PROBLEMAS.md](PROBLEMAS.md).

<a id="paso-0"></a>
## Paso 0: qué vas a lograr

Al terminar vas a tener:

- Claude Code y el kit instalados.
- Un proyecto nuevo con su plan: qué hace, cómo está armado y en qué fases se construye.
- La primera fase construida, comprobada y subida a GitHub.

**Cuánto tarda:** entre 1 y 3 horas la primera vez.

- Instalar herramientas: de 15 a 45 minutos, según lo que ya tengas.
- Planificar el proyecto con `/iniciarproyecto`: de 30 a 60 minutos. Depende de cuánto converses.
- La primera fase: de 15 a 60 minutos.

No hace falta hacerlo todo de una vez. Puedes cortar al final de cualquier paso.

**Qué necesitas:** una computadora con macOS, Linux o Windows 10/11, y una cuenta de Claude que
incluya Claude Code (plan Pro, Max, Ultra, Team o Enterprise; el plan gratuito no la incluye).
[Ver cuentas compatibles](https://code.claude.com/docs/en/setup).

### Cómo usar la terminal

Todo se hace en la **terminal**: una ventana donde escribes comandos.

- Cada comando de esta guía está en su propio recuadro. Cópialo entero, pégalo en la terminal y
  presiona Enter.
- Si la terminal pide tu contraseña, escríbela y presiona Enter. Mientras escribes no se ve nada:
  es normal.
- Las palabras entre `<` y `>` son para reemplazar. `<tu nombre>` significa "escribe aquí tu nombre",
  sin los signos.

<a id="paso-1"></a>
## Paso 1: instalar las herramientas

Vas a instalar tres programas que usa el kit:

- **git**: guarda el historial de cambios de tu proyecto.
- **python3**: ejecuta los scripts de control del kit. Necesitas la versión 3.9 o más nueva.
- **node**: lo usa Claude para abrir un navegador y probar tu app. Necesitas la versión 18 o más nueva.

Abre la sección de tu sistema.

<details>
<summary><strong>macOS</strong></summary>

1. Abre la terminal: presiona Cmd + Espacio, escribe `Terminal` y presiona Enter.
2. Instala Homebrew, el instalador de programas para Mac. Las instrucciones oficiales están en
   [brew.sh](https://brew.sh/). Este es el comando que indican:
   ```bash
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
   ```
   Al terminar, Homebrew puede mostrar unas líneas bajo **Next steps**. Si aparecen, cópialas y
   ejecútalas también.
3. Instala las tres herramientas:
   ```bash
   brew install git python node
   ```
4. Sigue en [Comprobar la instalación](#comprobar).

</details>

<details>
<summary><strong>Linux (Ubuntu o Debian)</strong></summary>

1. Abre la terminal: presiona Ctrl + Alt + T.
2. Actualiza la lista de programas:
   ```bash
   sudo apt update
   ```
3. Instala las herramientas (incluye `curl`, que se usa en el Paso 2):
   ```bash
   sudo apt install -y git python3 nodejs npm curl
   ```
4. Sigue en [Comprobar la instalación](#comprobar).

</details>

<a id="windows"></a>
<details>
<summary><strong>Windows</strong></summary>

En Windows el kit funciona dentro de **WSL**, que es un Linux que corre dentro de Windows.
El instalador del kit es un script de Linux, por eso hace falta.

1. Abre PowerShell como administrador: clic derecho en el botón Inicio → **Terminal (administrador)**
   o **Windows PowerShell (administrador)**.
2. Instala WSL con Ubuntu:
   ```powershell
   wsl --install
   ```
3. Reinicia la computadora cuando lo pida.
4. Al volver, se abre una ventana de **Ubuntu**. Si no se abre, búscala en el menú Inicio.
5. Ubuntu te pide un nombre de usuario y una contraseña. Elige ambos y anótalos: la contraseña se
   usa con `sudo`.
6. Desde aquí, todo se hace dentro de esa ventana de Ubuntu. Sigue los pasos de la sección
   **Linux (Ubuntu o Debian)** desde el paso 2.

Guía oficial de Microsoft: [Instalar WSL](https://learn.microsoft.com/es-es/windows/wsl/install).

</details>

<a id="comprobar"></a>
### Comprobar la instalación

Ejecuta cada comando. Debajo está lo que debería verse; los números pueden ser otros.

```bash
git --version
```
Debería verse algo como `git version 2.43.0`.

```bash
python3 --version
```
Debería verse `Python 3.9` o un número mayor, como `Python 3.12.3`.

```bash
node --version
```
Debería verse `v18` o un número mayor, como `v22.11.0`.

Si `node --version` muestra un número menor que 18, instala una versión nueva desde
[nodejs.org](https://nodejs.org/es/download). Si un comando dice `command not found`, la herramienta
no se instaló: repite el paso de instalación de tu sistema.

### Presentarte a git

git anota quién hizo cada cambio. Dile tu nombre:

```bash
git config --global user.name "<tu nombre>"
```

Y tu email (el mismo que usarás en GitHub):

```bash
git config --global user.email "<tu email>"
```

Para comprobarlo:

```bash
git config --global user.name
```
Debería verse tu nombre.

<a id="paso-2"></a>
## Paso 2: instalar Claude Code

El método oficial vigente está en la [guía de instalación de Claude Code](https://code.claude.com/docs/en/setup).
Si algo de aquí no coincide con esa guía, sigue la guía.

1. En la terminal (en Windows, en la ventana de Ubuntu), ejecuta el instalador oficial:
   ```bash
   curl -fsSL https://claude.ai/install.sh | bash
   ```
2. Cierra la terminal y abre una nueva, para que reconozca el programa nuevo.
3. Comprueba que se instaló:
   ```bash
   claude --version
   ```
   Debería verse un número seguido de `(Claude Code)`, como `2.1.211 (Claude Code)`.
   Si dice `command not found: claude`, mira [PROBLEMAS.md](PROBLEMAS.md#claude-no-encontrado).

### Iniciar sesión

1. Abre Claude Code:
   ```bash
   claude
   ```
2. La primera vez te pide iniciar sesión. Elige la opción de tu cuenta de Claude (la del plan Pro,
   Max u otro).
3. Se abre el navegador. Inicia sesión y autoriza. Si el navegador no se abre solo (pasa a veces en
   WSL), copia el enlace que muestra la terminal y pégalo en el navegador.
4. Vuelve a la terminal. Claude Code queda esperando que escribas.
5. Para salir, escribe:
   ```
   /exit
   ```

Si más adelante necesitas volver a iniciar sesión, dentro de Claude Code escribe `/login`.

<a id="paso-3"></a>
## Paso 3: instalar el kit

1. Ve a tu carpeta personal. `cd` significa "entrar a una carpeta"; `~` es tu carpeta personal:
   ```bash
   cd ~
   ```
2. Descarga el kit. `git clone` copia el repositorio de GitHub a una carpeta nueva llamada
   `buenas_practicas_agent`:
   ```bash
   git clone https://github.com/RodrigoExposito/buenas_practicas_agent.git
   ```
3. Entra a esa carpeta:
   ```bash
   cd buenas_practicas_agent
   ```
4. Mira qué va a instalar, sin cambiar nada todavía. `--dry-run` significa "ensayo":
   ```bash
   ./install.sh --dry-run
   ```
   Verás una lista de líneas que empiezan con `crearía` (archivos nuevos) o `reemplazaría (con backup)`
   (archivos que ya tenías). Qué es cada uno: [QUE-TOCA.md](QUE-TOCA.md).
5. Instala:
   ```bash
   ./install.sh
   ```
   Primero revisa que tengas todo lo necesario: cada herramienta encontrada aparece con `✓`.
   Al final debería verse `Kit /iniciarproyecto v4.1.0 → ` seguido de la carpeta, `✓ instalado` y
   un resumen con cuántos archivos instaló. Si aparece una línea con `✗ error` o `! aviso`, mira
   [PROBLEMAS.md](PROBLEMAS.md#aviso-instalador).

El kit queda instalado en `~/.claude`, la carpeta de configuración de Claude Code. La carpeta
`buenas_practicas_agent` ya no hace falta para trabajar, pero consérvala para actualizar el kit.

<a id="paso-4"></a>
## Paso 4: tu primer proyecto

### Crear la carpeta

1. Vuelve a tu carpeta personal:
   ```bash
   cd ~
   ```
2. Crea la carpeta del proyecto. Cambia `mi-app` por el nombre que quieras, sin espacios:
   ```bash
   mkdir mi-app
   ```
3. Entra a ella:
   ```bash
   cd mi-app
   ```
4. Conviértela en un repositorio de git, para que se guarde el historial:
   ```bash
   git init
   ```
5. Abre Claude Code. Al abrirse carga el kit que instalaste en el Paso 3:
   ```bash
   claude
   ```
6. Comprueba que el kit está cargado:
   ```
   /agents
   ```
   Deberían aparecer **arquitecto**, **programador**, **verificador** y **revisor**. Si no aparecen,
   mira [PROBLEMAS.md](PROBLEMAS.md#agentes). Presiona Esc para cerrar la lista.

### Contar la idea

Escribe `/iniciarproyecto` y, en la misma línea, tu idea en una frase:

```
/iniciarproyecto app para que freelancers lleven el control de sus facturas y sepan quién les debe
```

### Las 8 etapas

`/iniciarproyecto` avanza por etapas. **Al final de cada una se detiene** y espera tu respuesta:

- **"ok"** significa "aprobado, sigue con la próxima etapa". Puedes escribir `ok` tal cual.
- Si algo no te convence, escribe la corrección en lugar de "ok". Por ejemplo:
  `ok, pero saca el login de la primera versión`. Claude corrige y vuelve a preguntar.

No hay respuestas técnicas obligatorias. Si no sabes algo, dilo: "no sé, recomiéndame".

| Etapa | Qué te pregunta | Ejemplo de buena respuesta |
|-------|-----------------|---------------------------|
| **0. Recon** | Nada. Mira la carpeta y te dice si es un proyecto nuevo o uno existente. | `ok` |
| **1. Idea** | Para quién es, qué es lo principal que hace la persona usuaria, en qué se inspira y dónde se usa (web, móvil…). Primero una pregunta abierta, después tandas de 2 o 3. | "Para diseñadores freelance que facturan a 5–10 clientes. Lo principal: ver de un vistazo quién les debe y cuánto. Como una planilla, pero que avise sola. En la web." |
| **2. Alcance** | Qué entra en la primera versión, qué queda para después ([Parking Lot](GLOSARIO.md#parking-lot)) y cuáles son los [flujos críticos](GLOSARIO.md#flujo-critico). | "Ok. Pasa la exportación a PDF a la V2. Agrega como flujo crítico marcar una factura como pagada." |
| **3. Stack** | Muestra 2 o 3 formas de construirla, con pros y contras, y recomienda una. También qué [MCPs](GLOSARIO.md#mcp) usar. | "Ok, la recomendada." Si no sabes de tecnología, la recomendada suele ser la correcta. |
| **4. Arquitectura** | Muestra cómo se va a organizar el código y qué datos guarda. | "Ok." O una pregunta: "¿por qué hace falta una tabla de clientes aparte?" |
| **5. Plan** | Muestra el [roadmap](GLOSARIO.md#roadmap): las fases en orden, cada una con sus [criterios](GLOSARIO.md#criterio-binario). | "Ok. Pon el listado de facturas antes que los recordatorios." |
| **6. Scaffolding** | Crea la configuración del proyecto y pregunta si quieres review automática en GitHub (gasta tokens de la API aparte de tu plan; ver [COSTOS.md](COSTOS.md#review-en-github-opcional)). | "No, sin review en GitHub por ahora." |
| **7. Baseline** | Nada. Guarda todo en 4 commits ([baseline](GLOSARIO.md#baseline)) y te dice los pasos siguientes. | — |

Al terminar:

1. Sal de Claude Code:
   ```
   /exit
   ```
2. Vuelve a abrirlo, para que tome la configuración nueva del proyecto:
   ```bash
   claude
   ```
3. Te va a pedir aprobar el MCP de Playwright. Apruébalo: es lo que usa Claude para probar tu app en
   un navegador. Más detalle en [PROBLEMAS.md](PROBLEMAS.md#mcp-playwright).

<a id="paso-5"></a>
## Paso 5: tu primera fase

Sigues dentro de Claude Code, en la carpeta de tu proyecto.

1. Empieza con la memoria limpia. `/clear` borra la conversación anterior (tus archivos no se tocan):
   ```
   /clear
   ```
2. Pide el resumen de dónde está el proyecto y qué sigue:
   ```
   /retomar
   ```
   Si muestra "propuestas de entorno", responde si las apruebas o no.
3. Construye la siguiente fase:
   ```
   /fase
   ```
   Esto lleva un rato. Claude programa, otro agente prueba la app sin ver el código, otro revisa el
   cambio y, al final, se hace el commit. Si la fase toca un flujo crítico, te pide probar algo a mano
   y te dice exactamente qué. Si aparece un **BLOQUEO**, mira [PROBLEMAS.md](PROBLEMAS.md#bloqueo).

Para cada fase siguiente, repite estos tres comandos.

### Tu primer `git push`

`git push` sube tus commits a GitHub. Claude nunca lo hace por ti: lo decides tú.
La primera vez hay que crear el repositorio en GitHub. La forma más corta es con la herramienta
oficial de GitHub, `gh`.

1. Si no tienes cuenta de GitHub, créala en [github.com](https://github.com/signup).
2. Sal de Claude Code:
   ```
   /exit
   ```
3. Instala `gh`. En macOS:
   ```bash
   brew install gh
   ```
   En Linux o WSL:
   ```bash
   sudo apt install -y gh
   ```
   Si `apt` dice que no encuentra `gh`, sigue las
   [instrucciones oficiales para Linux](https://github.com/cli/cli/blob/trunk/docs/install_linux.md).
4. Conecta `gh` con tu cuenta. Responde las preguntas con las opciones que vienen marcadas y
   autoriza en el navegador:
   ```bash
   gh auth login
   ```
5. Crea el repositorio en GitHub, privado, y sube tus commits:
   ```bash
   gh repo create --source=. --private --push
   ```
   Al final muestra la dirección del repositorio en GitHub. Ábrela para ver tus archivos.

Desde la segunda vez, para subir lo nuevo alcanza con:

```bash
git push
```

## Si algo sale mal

Busca el mensaje que ves en [PROBLEMAS.md](PROBLEMAS.md). Si no está, abre un issue en GitHub
contando qué hiciste y qué apareció en la terminal. No hay preguntas tontas.

Para entender un término: [GLOSARIO.md](GLOSARIO.md).
