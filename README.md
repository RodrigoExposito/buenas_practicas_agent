# /iniciarproyecto

Convierte tu idea en un plan claro y en fases pequeñas, para que Claude Code construya el proyecto
paso a paso y cada avance quede comprobado.

[![CI](https://github.com/RodrigoExposito/buenas_practicas_agent/actions/workflows/ci.yml/badge.svg)](https://github.com/RodrigoExposito/buenas_practicas_agent/actions/workflows/ci.yml)
[![Licencia: MIT](https://img.shields.io/badge/licencia-MIT-blue.svg)](LICENSE)
[![Versión](https://img.shields.io/badge/versi%C3%B3n-4.1.0-informational.svg)](CHANGELOG.md)
[![Hecho para Claude Code](https://img.shields.io/badge/hecho%20para-Claude%20Code-d97757.svg)](https://code.claude.com/docs/en/overview)

<!-- grabar en Fase 3 -->
![Demo de /iniciarproyecto: se escribe una idea de app de facturas, Claude hace unas preguntas, propone el alcance y el plan por fases, y termina con el proyecto listo para empezar la fase 1](docs/assets/demo.gif)

## ¿Para quién es?

- **Personas que construyen con IA sin ser programadoras**: quieren una app funcionando sin perderse a mitad de camino.
- **Desarrolladores que quieren estructura**: plan, decisiones anotadas, revisión del código y verificación antes de cada commit.
- **Quien ya tiene un proyecto desordenado**: el kit documenta lo que hay, marca lo frágil y arma un plan para ordenarlo (*retrofit*).

No es para ti si buscas un generador de apps de un clic: aquí se aprueba cada paso y el `git push` siempre lo haces tú.

## El problema y la idea

Pedirle a una IA "constrúyeme una app" sin un plan suele terminar en código espagueti: funciona
hasta que cambias algo, nadie sabe por qué está escrito así y cada arreglo rompe otra cosa.

La idea del kit: **planificar primero, avanzar en fases chicas y verificar cada una con evidencia**.
Los agentes hacen el trabajo; tú decides qué se construye y apruebas lo que queda.

## Empieza en 3 pasos

1. **Instala el kit** (una sola vez):
   ```bash
   git clone https://github.com/RodrigoExposito/buenas_practicas_agent.git
   cd buenas_practicas_agent && ./install.sh
   ```
2. **Reinicia Claude Code** para que cargue los comandos nuevos.
3. **En una carpeta vacía**, abre Claude Code y escribe tu idea:
   ```
   /iniciarproyecto app para que freelancers lleven el control de sus facturas
   ```

Claude te hace unas preguntas, propone el alcance, la tecnología y el plan, y se detiene en cada
etapa para que apruebes. Si ya tienes un proyecto, ejecuta `/iniciarproyecto` dentro de él.

¿Nunca usaste Claude Code? → [docs/EMPEZAR.md](docs/EMPEZAR.md)

## Qué obtienes

| Archivo | Qué es |
|---------|--------|
| `docs/PRODUCT.md` | Qué hace la app, para quién, y qué queda fuera de la primera versión. |
| `docs/ARCHITECTURE.md` | Cómo está armada por dentro: piezas, datos y [flujos críticos](docs/GLOSARIO.md#flujo-critico). |
| `docs/adr/` | Las decisiones importantes y su motivo, como [ADR](docs/GLOSARIO.md#adr). |
| `ROADMAP.md` | El plan en fases chicas, cada una con criterios de "terminado" que se pueden comprobar. |
| `AGENTS.md` y `CLAUDE.md` | Las reglas del proyecto que Claude lee en cada sesión. |
| `SYNC.md` | Dónde quedó el trabajo y qué se hizo en cada sesión. |

Además deja controles automáticos ([hooks](docs/GLOSARIO.md#hook) de git y de edición) y una lista
corta de [MCPs](docs/GLOSARIO.md#mcp) permitidos.
Ejemplo completo: [ejemplos/facturas-freelance/](ejemplos/facturas-freelance/)

## Tu día a día

Una sesión por fase o por tarea. Empieza cada una con `/clear`.

| Comando | Cuándo usarlo | Qué hace |
|---------|---------------|----------|
| `/retomar` | Al abrir una sesión | Resume dónde quedó el proyecto y qué sigue. |
| `/fase` | Para avanzar el plan | Construye la siguiente fase del roadmap, la verifica y la deja lista para commit. |
| `/tarea <qué>` | Para todo lo demás | Arregla un bug, hace un cambio chico, ordena código o responde una pregunta sobre el proyecto. |
| `/revisar` | Antes de guardar un cambio grande | Revisa el cambio buscando errores y código mal ubicado o duplicado. |
| `/commit` | Al terminar | Guarda el trabajo en git con un mensaje claro y anota la sesión. |

Cuando todo está listo, haces `git push` tú. Solo se te pide probar a mano cuando el cambio toca
un flujo crítico.

## Requisitos

- **Sistema**: macOS, Linux o Windows con [WSL](https://learn.microsoft.com/es-es/windows/wsl/install) (el instalador es un script de bash).
- **Claude Code** con una cuenta que lo incluya: plan Pro, Max, Ultra, Team o Enterprise, o una cuenta de
  Console con pago por uso. El plan gratuito no lo incluye.
  [Ver cuentas compatibles](https://code.claude.com/docs/en/setup).
- **git**, **python3** y **node** (para el navegador que usa Claude al verificar la app).

> **Sobre el costo:** la planificación y la revisión usan Opus, el modelo más capaz y el que más
> consume de tu plan. Antes de un proyecto largo, lee [docs/COSTOS.md](docs/COSTOS.md).

## Más información

- [Empezar desde cero](docs/EMPEZAR.md): instalar Claude Code y dar los primeros pasos.
- [Glosario](docs/GLOSARIO.md): los términos técnicos, en lenguaje simple.
- [Problemas frecuentes](docs/PROBLEMAS.md): qué hacer cuando algo no funciona.
- [Costos](docs/COSTOS.md): cuánto consume cada comando y cómo bajarlo.
- [Qué toca el kit](docs/QUE-TOCA.md): qué archivos crea o modifica en tu equipo y en tu proyecto.
- [Referencia](docs/REFERENCIA.md): el flujo completo, qué instala, opcionales y ajustes.
- [Changelog](CHANGELOG.md): qué cambió en cada versión.
- [Cómo contribuir](CONTRIBUTING.md)

<!--
Pendientes (los links ya apuntan a su ruta final):
- Se crea en Fase 2: docs/EMPEZAR.md, docs/PROBLEMAS.md, docs/COSTOS.md, docs/QUE-TOCA.md,
  CONTRIBUTING.md, ejemplos/facturas-freelance/, resto de docs/GLOSARIO.md.
- Se crea en Fase 3: docs/assets/demo.gif, .github/workflows/ci.yml.
-->

## Licencia

[MIT](LICENSE)
