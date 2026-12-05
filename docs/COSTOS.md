# Costos

Cuánto consume cada pieza del kit y cómo gastar menos.

Con un plan Pro, Max o Ultra no pagas por cada mensaje: el plan trae un límite de uso que se renueva
cada cierto tiempo. Para ver cuánto llevas, escribe en Claude Code:

```
/usage
```

Si te quedas sin uso, mira [PROBLEMAS.md](PROBLEMAS.md#limite-de-uso).

## Qué modelo usa cada pieza

Sale del campo `model:` de cada archivo. Las piezas sin ese campo usan el modelo que tengas elegido en
la sesión (lo cambias con `/model`).

| Pieza | Archivo | Modelo |
|-------|---------|--------|
| `/iniciarproyecto` | `skills/iniciarproyecto/SKILL.md` | Opus |
| Agente arquitecto | `agents/arquitecto.md` | Opus |
| Agente revisor | `agents/revisor.md` | Opus |
| Agente programador | `agents/programador.md` | Sonnet |
| Agente verificador | `agents/verificador.md` | Sonnet |
| `/retomar` | `commands/retomar.md` | Sonnet |
| `/commit` | `commands/commit.md` | Haiku |
| `/fase`, `/tarea`, `/revisar` | `commands/` | el de la sesión |
| `/auditarsesion`, `/revisarcomponente` (opcionales) | `opcionales/commands/` | Sonnet |
| `/humanizar`, `/postdeploy` (opcionales) | `opcionales/commands/` | el de la sesión |

Los [modelos](GLOSARIO.md#opus) de mayor a menor consumo: Opus, Sonnet, Haiku.

## Qué consume más

1. **`/revisar`** (también corre dentro de `/fase`). Lanza dos o tres revisores en paralelo, todos con
   Opus: correctitud y estructura siempre, convenciones si el proyecto las tiene. Después lanza un
   revisor más por cada hallazgo que bloquea, para confirmarlo. Fuente: `commands/revisar.md`.
2. **`/iniciarproyecto`**, sobre todo la Etapa 3. Corre entera con Opus, y en la Etapa 3 compara
   2 o 3 enfoques de tecnología antes de decidir. En un proyecto existente grande, además explora con
   2 o 3 subagentes en paralelo. Fuente: `skills/iniciarproyecto/SKILL.md`.
3. **`/fase` cuando la verificación falla.** Si el verificador rechaza, el programador vuelve a
   intentar (hasta 2 vueltas) y se verifica de nuevo. Fuente: `commands/fase.md`.

Una sesión larga también consume más: todo lo acumulado se vuelve a leer en cada mensaje. Empieza
cada fase o tarea con `/clear`.

<a id="modo-economico"></a>
## Modo económico

Para usar Sonnet en lugar de Opus, edita estos archivos en tu computadora y cambia `model: opus` por
`model: sonnet`:

- `~/.claude/agents/revisor.md` (el ahorro más grande)
- `~/.claude/agents/arquitecto.md`
- `~/.claude/skills/iniciarproyecto/SKILL.md`

Reinicia Claude Code después de editarlos.

Qué pierdes: Sonnet encuentra menos problemas de estructura en la revisión y propone planes menos
finos. Para `/iniciarproyecto` vale la pena dejar Opus: se corre una vez por proyecto.

Ten en cuenta que `./install.sh` vuelve a poner `opus` cuando reinstalas. Tu versión editada queda
guardada como copia `.bak-<fecha>` al lado del archivo.

<a id="review-en-github-opcional"></a>
## Review en GitHub (opcional)

Si en la Etapa 6 aceptas la review automática de pull requests, cada PR gasta tokens de la API con tu
clave `ANTHROPIC_API_KEY`. Ese gasto se cobra aparte de tu plan.
Fuente: `skills/iniciarproyecto/templates/github/claude-review.yml`.
