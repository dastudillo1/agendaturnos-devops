# AgendaTurnos

Portal web estático de información y solicitud de horas médicas. Los datos son simulados y el formulario de solicitud no es funcional. El servicio se sirve con Nginx mediante Docker y se valida con un pipeline de GitHub Actions (build, test y deploy simulado en entorno de desarrollo).

## Contenido del repositorio

| Archivo | Función |
|---|---|
| `src/index.html` | Interfaz: especialidades, horarios simulados, formulario no funcional y estado del servicio |
| `src/styles.css` | Estilos del portal |
| `src/verificacion.html` | Ruta de verificación del servicio |
| `Dockerfile` | Construcción de la imagen (Nginx) |
| `docker-compose.yml` | Ejecución, healthcheck, límites y rotación de logs |
| `.github/workflows/ci-cd.yml` | Pipeline CI/CD con los jobs build, test y deploy |
| `evidencias/` | Salidas de texto de logs y métricas del contenedor |

## Requisitos

- Docker Desktop iniciado y Docker Compose.
- Git y una terminal (CMD o PowerShell).
- Puerto 8080 libre en el equipo.

## Ejecución local

```
git clone https://github.com/dastudillo1/agendaturnos-devops.git
cd agendaturnos-devops
docker compose config
docker compose up -d --build
docker compose ps
```

Verificación:

- Portal: http://localhost:8080
- Ruta de verificación: http://localhost:8080/verificacion.html

```
curl.exe --fail --silent http://localhost:8080/verificacion.html
```

## Monitoreo

```
docker logs agendaturnos-web
docker stats --no-stream agendaturnos-web
```

## Limpieza

```
docker compose down --volumes
```

## Pipeline

- **build**: valida `compose.yaml` y construye la imagen.
- **test**: comprueba archivos, contenido y la ruta `verificacion.html` en un contenedor temporal.
- **deploy**: levanta el servicio con Docker Compose, comprueba su estado y consulta `verificacion.html`. Solo se ejecuta en un push a `main`.

El repositorio no contiene credenciales, tokens ni datos personales.