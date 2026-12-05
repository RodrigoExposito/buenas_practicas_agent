# Glosario

Los términos que aparecen en el kit, en orden alfabético y en lenguaje simple.

<a id="adr"></a>
## ADR

*Architecture Decision Record*, o registro de decisión. Un documento corto que anota una decisión
importante, las opciones que había y por qué se eligió esa. Ejemplo: `docs/adr/0001-stack.md` explica
por qué la app usa Next.js y SQLite.

<a id="agente"></a>
## Agente / subagente

Una instancia de Claude con un solo trabajo y sus propias instrucciones. El kit trae cuatro:
**arquitecto** (planifica), **programador** (escribe código), **verificador** (prueba la app) y
**revisor** (revisa el cambio). Se les dice subagentes porque los lanza la sesión principal.

<a id="baseline"></a>
## Baseline

Los primeros commits del proyecto, con el plan y la configuración pero sin código de la app.
Es el punto de partida limpio al que se puede volver.

<a id="bloqueo"></a>
## BLOQUEO

Lo que un agente escribe cuando no pudo hacer o comprobar algo, con la causa exacta. Ejemplo:
"BLOQUEO: la app no arranca, falta la variable `DATABASE_URL`". Nunca se reporta "listo" sin evidencia.
Qué hacer: [PROBLEMAS.md](PROBLEMAS.md#bloqueo).

<a id="claude-code"></a>
## Claude Code

El asistente de programación de Anthropic que se usa desde la terminal. Lee y edita archivos,
ejecuta comandos y pide permiso antes de lo delicado. El kit se instala dentro de él.

<a id="comando-slash"></a>
## Comando slash

Una orden que se escribe en Claude Code empezando con `/`. Ejemplo: `/fase`. Algunos vienen con
Claude Code (`/clear`, `/agents`) y otros los agrega el kit.

<a id="criterio-binario"></a>
## Criterio binario

Una condición de "terminado" que se cumple o no, sin opinión de por medio. "Funciona bien" no es
binario; "al enviar el formulario vacío aparece el error 'Campo requerido'" sí.

<a id="fase"></a>
## Fase

Un paso chico del [roadmap](#roadmap): una sola funcionalidad, con 3 a 6
[criterios binarios](#criterio-binario). Se construye con `/fase`.

<a id="flujo-critico"></a>
## Flujo crítico (CF)

Un recorrido de la app que, si se rompe, deja al producto sin sentido. Ejemplo: "crear factura" en
una app de facturas. Cada uno tiene un ID (`CF-01`, `CF-02`…) y un test obligatorio, y pide prueba
humana cuando un cambio lo toca.

<a id="haiku"></a>
<a id="opus"></a>
<a id="sonnet"></a>
## Haiku, Opus y Sonnet

Los modelos de Claude. **Opus** razona mejor y consume más; **Sonnet** es el equilibrio para escribir
código; **Haiku** es el más rápido y barato, para tareas mecánicas. Qué usa cada pieza: [COSTOS.md](COSTOS.md).

<a id="hook"></a>
## Hook

Un script que se ejecuta solo en un momento fijo, sin que nadie lo pida. Ejemplo: antes de cada
commit, el hook del kit frena si encuentra una contraseña en el código.

<a id="mcp"></a>
## MCP

*Model Context Protocol*. Una forma estándar de darle a Claude herramientas extra. Ejemplo: el MCP
de Playwright le permite abrir un navegador y usar la app. El kit permite solo los MCPs aprobados
en cada proyecto.

<a id="parking-lot"></a>
## Parking Lot

La lista de ideas que quedan fuera de la primera versión, cada una con su motivo y para qué versión
queda. Así nada se pierde y la versión 1 sigue chica. Está en `docs/PRODUCT.md`.

<a id="retrofit"></a>
## Retrofit

Aplicar el kit a un proyecto que ya existe. Documenta cómo está armado de verdad, marca lo frágil
y arma un plan para ordenarlo, sin tocar el código de la app.

<a id="roadmap"></a>
## Roadmap

El plan del proyecto dividido en [fases](#fase), en orden. Vive en `ROADMAP.md`.

<a id="sesion"></a>
<a id="contexto"></a>
## Sesión y contexto (`/clear`)

Una sesión es una conversación con Claude Code. El contexto es todo lo que Claude tiene presente en
ella: mensajes, archivos leídos, resultados. Cuanto más se llena, peor rinde y más consume.
`/clear` lo vacía; el kit recomienda usarlo al empezar cada fase o tarea.

<a id="skill"></a>
## Skill

Un archivo de instrucciones que Claude carga solo cuando hace falta. Ejemplo: `convenciones-api`
dice cómo escribir un endpoint en ese proyecto. `/iniciarproyecto` también es una skill.

<a id="smoke-test"></a>
## Smoke test

Una prueba rápida después de publicar la app: visita unas rutas y comprueba que respondan.
Ejemplo: `bash scripts/smoke-test.sh https://mi-app.vercel.app`.

<a id="verificador"></a>
## Verificador

El agente que prueba la fase como lo haría una persona: abre la app, recorre los criterios y
devuelve evidencia (capturas, salidas de comandos). No edita código y no ve cómo se programó.
