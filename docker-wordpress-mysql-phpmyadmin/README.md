<div align="center" id="top"> 
  <img src="./.github/app.gif" alt="Learn Docker" />

  &#xa0;

  <!-- <a href="https://learndocker.netlify.app">Demo</a> -->
</div>

<h1 align="center">Learn Docker</h1>

<p align="center">
  <img alt="Lenguaje principal" src="https://img.shields.io/github/languages/top/MarioAran/learn-docker?color=56BEB8">

  <img alt="Cantidad de lenguajes" src="https://img.shields.io/github/languages/count/MarioAran/learn-docker?color=56BEB8">

  <img alt="Tamaño del repositorio" src="https://img.shields.io/github/repo-size/MarioAran/learn-docker?color=56BEB8">

  <img alt="Licencia" src="https://img.shields.io/github/license/MarioAran/learn-docker?color=56BEB8">
</p>

<!-- Estado -->

<!-- <h4 align="center"> 
	🚧  Learn Docker 🚀 En construcción...  🚧
</h4> 

<hr> -->

<p align="center">
  <a href="#dart-acerca-de">Acerca de</a> &#xa0; | &#xa0; 
  <a href="#sparkles-características">Características</a> &#xa0; | &#xa0;
  <a href="#rocket-tecnologías">Tecnologías</a> &#xa0; | &#xa0;
  <a href="#white_check_mark-requisitos">Requisitos</a> &#xa0; | &#xa0;
  <a href="#checkered_flag-inicio">Inicio</a> &#xa0; | &#xa0;
  <a href="#memo-licencia">Licencia</a> &#xa0; | &#xa0;
  <a href="https://github.com/{{TU_USUARIO_GITHUB}}" target="_blank">Autor</a>
</p>

<br>

## :dart: Acerca de ##

Este proyecto es un **stack completo de WordPress containerizado con Docker**, 
diseñado para aprender fundamentos de DevOps. Incluye:

- 🐳 **Orquestación multi-contenedor** con Docker Compose
- 🔐 **Aislamiento de red** (backend interno + frontend público)
- 💾 **Almacenamiento persistente** con bind mounts
- 🏥 **Healthchecks** para confiabilidad de servicios
- 📊 **Monitoreo** con Grafana
- 🚀 **Configuración lista para producción**

Perfecto para entender cómo se containerizan y despliegan aplicaciones del mundo real.

## :sparkles: Características ##

:heavy_check_mark: **WordPress + MySQL** - Plataforma de blogs completamente funcional;\
:heavy_check_mark: **phpMyAdmin** - Interfaz de gestión de base de datos;\
:heavy_check_mark: **Redis** - Caché en memoria para mejor rendimiento;\
:heavy_check_mark: **Grafana** - Dashboard de monitoreo y visualización;\
:heavy_check_mark: **Aislamiento de red** - Servicios backend sin acceso a internet;\
:heavy_check_mark: **Healthchecks** - Monitoreo automático de salud de servicios;\
:heavy_check_mark: **Volúmenes persistentes** - Los datos sobreviven reinicios de contenedores;\
:heavy_check_mark: **Variables de entorno** - Configuración segura con `.env`;

## :rocket: Tecnologías ##

Las siguientes herramientas fueron utilizadas en este proyecto:

### Infraestructura Core
- [Docker](https://www.docker.com/) - Plataforma de containerización
- [Docker Compose](https://docs.docker.com/compose/) - Orquestación multi-contenedor

### Servicios
- [WordPress](https://wordpress.org/) - Plataforma CMS
- [MySQL 8](https://www.mysql.com/) - Base de datos relacional
- [phpMyAdmin](https://www.phpmyadmin.net/) - Gestor de base de datos
- [Redis Alpine](https://redis.io/) - Almacenamiento de datos en memoria
- [Grafana](https://grafana.com/) - Monitoreo y análisis open source

### Redes
- Redes bridge personalizadas con aislamiento interno

### Estructura del proyecto 
- learn-docker/
- ├── docker-compose.yml     # Archivo principal de orquestación
- ├── .env                   # Variables de entorno (no se sube)
- ├── .gitignore            # Reglas de git ignore
- ├── LICENSE               # Licencia MIT
- └── README.md             # Este archivo

# Volúmenes (se crean en la primera ejecución)
- ~/Desktop/wordpress/
- ├── db_data/              # Archivos de base de datos MySQL
- ├── wordpress_data/       # Subidas y plugins de WordPress
- ├── redis/                # Persistencia de Redis
- └── grafana/              # Dashboards y config de Grafana

## :white_check_mark: Requisitos ##

Antes de comenzar :checkered_flag:, necesitas tener instalado:

- [Git](https://git-scm.com) - Control de versiones
- [Docker Desktop](https://www.docker.com/products/docker-desktop/) (v20.10+) - Runtime de contenedores
- [Docker Compose](https://docs.docker.com/compose/install/) (incluido con Docker Desktop)

### Requisitos del sistema
- 8GB+ de RAM (4GB mínimo)
- 10GB de espacio en disco libre
- Puertos disponibles: `8000`, `8080`, `3000`

## :checkered_flag: Inicio ##

```bash
# Clonar este proyecto
$ git clone https://github.com/{{TU_USUARIO_GITHUB}}/learn-docker

# Acceder al directorio del proyecto
$ cd learn-docker

# Crear tu archivo de variables de entorno
$ cp .env.example .env
# Edita .env con tus credenciales de base de datos

# Iniciar todos los servicios (modo detach)
$ docker compose up -d

# Ver contenedores en ejecución
$ docker compose ps

# Ver logs en tiempo real
$ docker compose logs -f

# Detener todos los servicios (conserva volúmenes)
$ docker compose down

# Detener y eliminar volúmenes (⚠️ borra todos los datos)
$ docker compose down -v


Puntos de Acceso
Servicio	        URL             	         Credenciales
WordPress	  http://localhost:8000	      Configurar durante la instalación
phpMyAdmin	http://localhost:8080	      Mismas credenciales de MySQL
Grafana	    http://localhost:3000	      admin / admin (cambiar en primer inicio)

🌐 INTERNET
                         │
                    [frontend] (red pública)
                    │    │    
            8000┌───┘    │8080
                │        │         
          [wordpress] [phpmyadmin] 
                │        │        
                └────┬───┘        
                     │             
                  [backend] (red interna, sin internet)
                  ┌──┴────┐
                  │       │
                [db]    [redis]
              (MySQL)   (caché)

```

## comandos de interes


```bash
# Acceder al shell del contenedor WordPress
$ docker compose exec wordpress bash

# Acceder a la base de datos MySQL
$ docker compose exec db mysql -u root -p

# Acceder a la CLI de Redis
$ docker compose exec redis redis-cli

# Monitorear uso de recursos
$ docker stats

# Ver información detallada del contenedor
$ docker compose inspect
```


## crea un archivo .env en el proyecto similar a este

```bash
MYSQL_ROOT_PASSWORD=tu_contraseña_root
MYSQL_DATABASE=wordpress
MYSQL_USER=wp_user
MYSQL_PASSWORD=tu_contraseña_segura
```
## nueva funciona script usala para convertir el docker compose en un k8s 


