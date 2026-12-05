# Seguridad

## Qué toca el kit

El kit copia archivos en `~/.claude` y, en cada proyecto, crea documentación, configuración y hooks
de git. No manda nada a internet al instalarse. El detalle completo, con el archivo de origen de cada
afirmación, está en [docs/QUE-TOCA.md](docs/QUE-TOCA.md).

## Cómo reportar un problema

Si encuentras algo que podría exponer datos, saltarse un permiso o ejecutar algo que no debería,
**no abras un issue público**. Repórtalo en privado:

1. Entra a la pestaña [Security](https://github.com/RodrigoExposito/buenas_practicas_agent/security) del repositorio.
2. Elige **Report a vulnerability**
   ([enlace directo](https://github.com/RodrigoExposito/buenas_practicas_agent/security/advisories/new)).
3. Cuenta qué encontraste, cómo reproducirlo y qué impacto puede tener.

El reporte solo lo ven quienes mantienen el repositorio. Vas a recibir una respuesta en ese mismo
reporte.

## Versiones con soporte

Se corrigen problemas de seguridad en la última versión publicada. La versión instalada se ve con:

```bash
./install.sh --version
```
