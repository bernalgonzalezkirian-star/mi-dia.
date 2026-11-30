# Mi Día ☀️

Aplicación de escritorio para Windows para organizar tareas y recordatorios.

## Crear el instalador desde Windows (sin GitHub Actions)

1. Instala **Node.js LTS** desde https://nodejs.org/ y reinicia la terminal si estaba abierta.
2. Descarga el repositorio como ZIP desde GitHub y extrae todos sus archivos en una carpeta.
3. Entra en la carpeta donde está `package.json`.
4. Haz doble clic en `build-windows.bat`.
5. Al terminar, abre la carpeta `dist`: allí estará el instalador de Mi Día con extensión `.exe`.

También puedes abrir CMD en esa carpeta y ejecutar:

```bat
npm install
npm run dist
```

El instalador permite elegir la carpeta de instalación y crea accesos directos.

## Funciones
- Añadir tareas y asignarles fecha.
- Marcar tareas como completadas.
- Eliminar tareas.
- Barra de progreso.
- Guardado local en el equipo.

## Compilación automática opcional
El flujo de GitHub Actions sigue disponible en la pestaña **Actions**. La compilación local con `build-windows.bat` es una alternativa independiente.
