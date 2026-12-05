# Problemas frecuentes

Cada problema tiene tres partes: lo que ves (**síntoma**), por qué pasa (**causa**) y qué hacer
(**solución**). Busca tu síntoma con Ctrl+F o Cmd+F.

Si tu problema no está aquí, abre un issue en GitHub contando qué hiciste y qué viste.

<a id="agentes"></a>
## No aparecen los agentes en `/agents`

**Síntoma:** escribes `/agents` en Claude Code y no ves arquitecto, programador, verificador ni revisor.

**Causa:** Claude Code carga los agentes al arrancar. Si estaba abierto mientras instalabas el kit,
todavía no los conoce. Otra causa posible: la instalación no terminó.

**Solución:**

1. Cierra Claude Code (escribe `/exit` o cierra la terminal).
2. Ábrelo de nuevo con `claude`.
3. Escribe `/agents`.

Si siguen sin aparecer, comprueba que los archivos estén instalados:

```bash
ls ~/.claude/agents
```

Deberías ver `arquitecto.md  programador.md  revisor.md  verificador.md`. Si no están, vuelve a la
carpeta del kit y ejecuta `./install.sh` otra vez.

<a id="claude-no-encontrado"></a>
## `command not found: claude`

**Síntoma:** al escribir `claude` en la terminal aparece `command not found: claude`
(o `claude: command not found`).

**Causa:** Claude Code se instaló, pero la carpeta donde quedó no está en la lista de lugares donde la
terminal busca programas (el `PATH`). Con el instalador oficial, esa carpeta es `~/.local/bin`.

**Solución:**

1. Cierra la terminal y abre una nueva. A veces alcanza con eso.
2. Si sigue igual, sigue la guía oficial:
   [Fix your PATH](https://code.claude.com/docs/en/troubleshoot-install#command-not-found-claude-after-installation).

<a id="mcp-playwright"></a>
## Claude pide aprobar el MCP de Playwright

**Síntoma:** al abrir Claude Code en tu proyecto, aparece una pregunta para aprobar el servidor MCP
`playwright`.

**Causa:** es lo esperado. `/iniciarproyecto` crea `.mcp.json` con Playwright, la herramienta que usa
el verificador para abrir un navegador y probar la app. Claude Code pide permiso la primera vez que
ve un [MCP](GLOSARIO.md#mcp) nuevo.

**Solución:** apruébalo. Es el único MCP que el kit habilita por defecto
(`skills/iniciarproyecto/templates/mcp.json`).

Si no lo apruebas, o si no tienes `node` instalado, el verificador no puede abrir el navegador y lo
reporta como BLOQUEO con los pasos para que pruebes a mano.

<a id="post-edit-lento"></a>
## Cada edición tarda mucho

**Síntoma:** después de cada archivo que Claude edita hay una pausa larga, sobre todo en proyectos
TypeScript.

**Causa:** el [hook](GLOSARIO.md#hook) de edición (`scripts/post-edit.sh`) revisa los tipos con
`tsc`, que analiza el proyecto entero cada vez.

**Solución:** apaga ese chequeo con la variable `POST_EDIT_TSC=0`. En tu proyecto, crea o edita
`.claude/settings.local.json` para que contenga:

```json
{
  "env": {
    "POST_EDIT_TSC": "0"
  }
}
```

Reinicia Claude Code. El formato y el lint siguen corriendo; los errores de tipos los atrapa igual la
verificación de cada fase.

<a id="aviso-instalador"></a>
## El instalador dice `AVISO: faltan en el sistema`

**Síntoma:** al final de `./install.sh` aparece una línea como:

```
  AVISO: faltan en el sistema: node npx
```

**Causa:** el kit se instaló, pero falta un programa que usa después. `git` y `python3` los usan
los scripts y los hooks; `node` y `npx`, el MCP de Playwright.

**Solución:** instala lo que falte siguiendo el
[Paso 1 de EMPEZAR.md](EMPEZAR.md#paso-1). No hace falta reinstalar el kit.

Si ves `opcional: exiftool (para clean-assets.sh)` o `opcional: ffmpeg`, puedes ignorarlo. Solo hacen
falta para limpiar metadatos de imágenes y videos generados con IA.

<a id="opcion-desconocida"></a>
## El instalador dice `opción desconocida`

**Síntoma:** `./install.sh` termina con `opción desconocida: <algo>`.

**Causa:** escribiste una opción que no existe.

**Solución:** las opciones válidas son `--dry-run` y `--con-opcionales`. Para verlas:

```bash
./install.sh --help
```

<a id="limite-de-uso"></a>
## Llegaste al límite de uso

**Síntoma:** Claude Code muestra un mensaje de que alcanzaste el límite de tu plan y deja de responder.

**Causa:** los planes Pro, Max y Ultra incluyen una cantidad de uso que se renueva cada cierto tiempo.
Las piezas que usan Opus (revisión, planificación) son las que más consumen.

**Solución:**

1. Mira cuánto usaste y cuándo se renueva:
   ```
   /usage
   ```
2. Espera a que se renueve. Tu proyecto no se pierde: al volver, escribe `/retomar`.
3. Para gastar menos de ahora en adelante, lee el modo económico en [COSTOS.md](COSTOS.md#modo-economico).

<a id="bloqueo"></a>
## Un agente reporta BLOQUEO

**Síntoma:** el programador o el verificador terminan con una sección **BLOQUEO** o **BLOQUEOS**, y
`/fase` se detiene.

**Causa:** el agente no pudo hacer o comprobar algo y lo dice en lugar de inventar un "listo".
Causas típicas: falta una clave o un dato, la app no arranca, no hay red, el navegador no está
disponible. Fuentes: `agents/programador.md`, `agents/verificador.md`, `commands/fase.md`.

**Solución:**

1. Lee la causa: el agente la escribe exacta.
2. Resuélvela tú: agrega la clave al `.env`, levanta el servicio, conecta la red, aprueba el MCP.
3. Pide seguir. Por ejemplo: `ya agregué DATABASE_URL al .env, sigue con la fase`.

`scripts/smoke-test.sh` también usa la palabra: `BLOQUEO: curl no está instalado` o
`BLOQUEO <ruta> sin respuesta` si la URL no responde.

<a id="pre-commit"></a>
## El commit se frena con `pre-commit:`

**Síntoma:** al hacer commit aparece `pre-commit: archivos sensibles en stage:` o
`pre-commit: parece haber una clave o token en el diff`.

**Causa:** el hook de git del kit encontró un archivo `.env`, una clave privada o algo con forma de
token a punto de guardarse en el repositorio. Fuente: `skills/iniciarproyecto/templates/githooks/pre-commit`.

**Solución:** saca el archivo del commit con el comando que el mensaje sugiere:

```bash
git restore --staged <archivo>
```

Si era una clave real, no la subas: pásala a `.env`, que el kit deja fuera de git.

<a id="volver-atras"></a>
## Quieres volver a la versión anterior

**Síntoma:** después de instalar o actualizar el kit, algo no te gusta y quieres lo que tenías antes.

**Causa:** el instalador nunca borra. Guarda dos tipos de copias:

- **Backups**: si un archivo ya existía y era distinto, queda una copia al lado con el sufijo
  `.bak-<fecha>`. Ejemplo: `~/.claude/agents/revisor.md.bak-20261205-110000`.
- **Retirados**: los comandos que el kit ya no usa se mueven a `~/.claude/.kit-retirados-<fecha>/`.

Fuente: `install.sh`.

**Solución:**

1. Busca los backups:
   ```bash
   find ~/.claude -name '*.bak-*'
   ```
2. Restaura el que quieras copiándolo sobre el actual. Ejemplo:
   ```bash
   cp ~/.claude/agents/revisor.md.bak-20261205-110000 ~/.claude/agents/revisor.md
   ```
3. Para recuperar un comando retirado, muévelo de vuelta:
   ```bash
   ls ~/.claude/.kit-retirados-*
   ```
   ```bash
   mv ~/.claude/.kit-retirados-20261205-110000/commands/rescate.md ~/.claude/commands/
   ```
4. Reinicia Claude Code.
