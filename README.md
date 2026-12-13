# Temporizador de jugadas

Temporizador web sencillo para jugar con tres minutos iniciales. Al pulsar **Jugada completada**, añade 10 segundos al tiempo restante.

## Uso

- **Iniciar / Pausar** (o `Espacio`): controla la cuenta atrás.
- **Jugada completada +10 s** (o `Enter` / `N`): añade diez segundos, tanto durante la cuenta como en pausa.
- **Reset** (o `R`): vuelve a 03:00.
- Guarda el estado en `localStorage`, así que una recarga del navegador conserva la cuenta atrás.

## Servidor de la Raspberry Pi

En la red local, abre el temporizador en el puerto 8101 de la Pi:

`http://<IP-de-la-Pi>:8101/`

## Railway

El repositorio incluye un `Dockerfile`. Railway lo detecta automáticamente al desplegar el repositorio. El servidor escucha en la variable `PORT` que Railway proporciona; no hacen falta dependencias externas.

Para probarlo localmente con Docker:

```sh
docker build -t jugada-timer .
docker run --rm -p 8080:8080 -e PORT=8080 jugada-timer
```

Abre `http://localhost:8080/`.
