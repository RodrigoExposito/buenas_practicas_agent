# Glosario

Términos técnicos que aparecen en el kit, explicados en lenguaje simple.
<!-- Primera versión con los términos del README. Se completa en Fase 2. -->

<a id="adr"></a>
## ADR

*Architecture Decision Record* (registro de decisión de arquitectura). Un documento corto que anota
una decisión importante del proyecto (por ejemplo, qué lenguaje o base de datos usar), qué otras
opciones había y por qué se eligió esa. Sirve para que, meses después, nadie (ni Claude) tenga que
adivinar el motivo. El kit los guarda en `docs/adr/`.

<a id="flujo-critico"></a>
## Flujo crítico

Un recorrido de la app que no puede romperse sin que el producto deje de servir: iniciar sesión,
pagar, guardar una factura. El kit les pone un identificador (`CF-01`, `CF-02`…), les exige un test
y pide una prueba humana cada vez que un cambio los toca.

<a id="hook"></a>
## Hook

Un script que Claude Code o git ejecutan solos en un momento fijo: antes de un commit, después de
editar un archivo, al abrir una sesión. El kit los usa para controles que no dependen de que el
modelo "se acuerde": buscar claves filtradas, formatear el código, revisar tipos.

<a id="mcp"></a>
## MCP

*Model Context Protocol*. Una forma estándar de darle a Claude herramientas extra, como manejar un
navegador o leer una base de datos. Cada MCP amplía lo que Claude puede hacer, y también lo que
puede romper, así que el kit mantiene una lista corta de MCPs permitidos por proyecto
(por defecto, solo Playwright para probar la app en el navegador).
