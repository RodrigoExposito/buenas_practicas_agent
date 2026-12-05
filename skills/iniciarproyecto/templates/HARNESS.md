# Lecciones del entorno

Cada vez que el agente falla por algo del entorno (falta contexto, una regla ambigua, un permiso, un MCP ruidoso),
se arregla el **entorno**, no solo el código. `/fase` y `/tarea` dejan la entrada como `propuesta`; el humano la aprueba en el próximo `/retomar`.

Formato: `fecha · síntoma · causa · cambio (archivo) · estado`. Estados: `propuesta` · `aplicada` · `descartada`.
Un síntoma que se repite no se arregla con otra regla en prosa: va a un hook, un chequeo de pre-commit o un permiso `deny`.

| Fecha | Síntoma | Causa | Cambio | Estado |
|-------|---------|-------|--------|--------|
