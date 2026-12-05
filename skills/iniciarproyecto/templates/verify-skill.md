---
name: verify-{{app}}
description: Cómo arrancar, manejar y comprobar {{app}} ({{superficie: web / CLI / pipeline / librería / API}}) como lo haría un usuario. Usar siempre que haya que verificar que un cambio funciona en este proyecto.
---

<!-- Al completar esta plantilla, borrá este comentario.
- Se completa mirando el repo, no preguntando: comandos reales, rutas reales, nombres reales. Sin placeholders.
- La lee un agente en frío. Cada receta tiene que poder copiarse y correrse.
- Antes de entregarla hay que correrla una vez de punta a punta. Una skill de verificación que nunca se ejecutó es un borrador.
-->

# Verificar {{app}}

## Superficie
{{qué toca de verdad el usuario: páginas, comandos, archivos de salida, endpoints. Si hay más de una, la principal primero.}}

## Arrancar
```
{{comando exacto para dejarla lista para probar, desde un estado limpio}}
```
Está lista cuando: {{señal concreta: línea de log, puerto que responde, archivo que aparece}}.
Si no hace falta arrancar nada (librería, CLI de una corrida): decilo acá.

## Chequeo previo
```
{{un comando de solo lectura que responde "¿vale la pena probar esta instancia?": versión, puerto, dependencias, datos de prueba}}
```

## Recorridos
Uno por feature que el usuario usa. Los 3 a 5 principales para empezar.

### {{feature}}
- Cómo se llega: {{pasos como usuario}}
- Cómo se maneja: `{{comando, selector o request real}}`
- Funciona si: {{estado final observable: texto en pantalla, archivo generado, fila creada, código de salida}}
- Ojo con: {{lo que suele engañar}}

## Evidencia
Qué se guarda como prueba y dónde: {{salida de comando, captura, archivo generado, log}}.
- Se prueba el camino real del usuario, no funciones internas ni endpoints de test.
- Se captura la acción y el estado que dejó, no solo la pantalla final.
- Se comprueban los efectos: archivos escritos, filas insertadas, mensajes enviados.

## Limpiar
```
{{cómo bajar lo que esta prueba levantó y borrar datos de prueba}}
```
Se baja solo lo que la prueba arrancó. La evidencia no se borra.

## Qué no se puede verificar acá
{{lo que necesita una cuenta real, un servicio pago, hardware o una revisión a ojo: eso lo prueba el humano}}
