# 🎬 Taller Spring Boot + MySQL + Node.js

## Descripción General

Este proyecto es un taller práctico que demuestra:

- **Backend**: API REST desarrollada en Spring Boot 2.x
- **Base de Datos**: MySQL 8.0 con arquitectura Master-Slave
- **Frontend**: Cliente Node.js con Express.js consumiendo la API
- **Orquestación**: Docker Compose para gestionar todos los servicios

## Estructura del Proyecto

```
proyecto-prueba2/
├── docker-compose.yml          # Orquestación de todos los servicios
├── peliculas.sql              # Script de inicialización de películas
├── productos.sql              # Script de inicialización de productos
├── nginx/                     # Servicio Nginx (Load Balancer)
├── nodo1/                     # Flask API - Películas
├── nodo2/                     # Flask API - Productos
└── ../taller-spring-boot/     # Proyecto Spring Boot (directorio hermano)
    ├── pom.xml                # Dependencias Maven
    ├── Dockerfile             # Imagen Docker para Spring Boot
    ├── src/
    │   ├── main/java/
    │   │   └── com/example/taller/
    │   │       ├── TallerApplication.java          # Clase principal
    │   │       ├── controller/
    │   │       │   ├── PeliculaController.java     # REST API - Películas
    │   │       │   └── ProductoController.java     # REST API - Productos
    │   │       ├── service/
    │   │       │   ├── PeliculaService.java        # Lógica de negocios
    │   │       │   └── ProductoService.java
    │   │       ├── repository/
    │   │       │   ├── PeliculaRepository.java     # Acceso a datos JPA
    │   │       │   └── ProductoRepository.java
    │   │       └── model/
    │   │           ├── Pelicula.java               # Entidad ORM
    │   │           └── Producto.java
    │   └── resources/
    │       └── application.properties               # Configuración
    └── cliente-nodejs/         # Cliente Node.js
        ├── package.json        # Dependencias npm
        ├── server.js           # Servidor Express
        ├── Dockerfile          # Imagen Docker para Node.js
        ├── views/
        │   ├── index.ejs       # Interfaz películas
        │   └── productos.ejs   # Interfaz productos
        └── public/
            ├── styles.css      # Estilos
            └── script.js       # JavaScript cliente
```

## Servicios

### 1. **mysql_principal** (Puerto 3306)
- Base de datos principal con replicación
- Contiene esquemas: `cine` y `productosdb`
- Usuario root con contraseña `root`

### 2. **mysql_secundario** (Puerto 3307)
- Réplica de la base de datos principal
- Solo lectura (replicación Master-Slave)

### 3. **taller-api** (Puerto 8080)
- API REST Spring Boot
- Endpoints disponibles:
  - `GET /api/peliculas` - Listar todas las películas
  - `GET /api/peliculas/{id}` - Obtener película por ID
  - `POST /api/peliculas` - Crear película
  - `PUT /api/peliculas/{id}` - Actualizar película
  - `DELETE /api/peliculas/{id}` - Eliminar película
  - `GET /api/productos` - Listar todos los productos
  - `GET /api/productos/{id}` - Obtener producto por ID
  - `POST /api/productos` - Crear producto
  - `PUT /api/productos/{id}` - Actualizar producto
  - `DELETE /api/productos/{id}` - Eliminar producto

### 4. **cliente-nodejs** (Puerto 3000)
- Interfaz web que consume la API REST
- Formularios para CRUD de películas y productos
- Interfaz responsive y moderna

### 5. **nginx_mundial** (Puerto 8090)
- Load Balancer para los servicios Flask

### 6. **nodo1_mundial** (Puerto 5050)
- Servicio Flask para películas

### 7. **nodo2_mundial** (Puerto 5051)
- Servicio Flask para productos

## Requisitos Previos

- Docker Desktop (versión 20.10+)
- Docker Compose (versión 1.29+)
- Git (opcional, para clonar el repositorio)

## Instalación y Ejecución

### Paso 1: Clonar el repositorio (opcional)
```bash
git clone [URL_DEL_REPOSITORIO]
cd proyecto-prueba2
```

### Paso 2: Asegurar que ambos proyectos estén presentes
Debe haber dos carpetas hermanas:
- `proyecto-prueba2/` (con docker-compose.yml)
- `taller-spring-boot/` (con el código Spring Boot y cliente Node.js)

### Paso 3: Iniciar los servicios
```bash
cd proyecto-prueba2
docker-compose up --build
```

### Paso 4: Esperar a que todo inicie
Los servicios tienen health checks:
- MySQL: ~30-50 segundos
- Spring Boot API: ~2-3 minutos
- Node.js Cliente: ~1-2 minutos

## Acceso a la Aplicación

Una vez todo esté corriendo:

- **Cliente Web (Node.js)**: http://localhost:3000
  - Películas: http://localhost:3000/
  - Productos: http://localhost:3000/productos

- **API Spring Boot** (directo):
  - Películas: http://localhost:8080/api/peliculas
  - Productos: http://localhost:8080/api/productos

- **Nginx Load Balancer**: http://localhost:8090

- **Flask nodo1**: http://localhost:5050
- **Flask nodo2**: http://localhost:5051

## Ejemplos de Uso de la API

### Obtener todas las películas
```bash
curl http://localhost:8080/api/peliculas
```

### Crear una película
```bash
curl -X POST http://localhost:8080/api/peliculas \
  -H "Content-Type: application/json" \
  -d '{
    "titulo": "Inception",
    "director": "Christopher Nolan",
    "anio": 2010,
    "genero": "Ciencia Ficción"
  }'
```

### Actualizar una película
```bash
curl -X PUT http://localhost:8080/api/peliculas/1 \
  -H "Content-Type: application/json" \
  -d '{
    "titulo": "Inception (Actualizada)",
    "director": "Christopher Nolan",
    "anio": 2010,
    "genero": "Ciencia Ficción"
  }'
```

### Eliminar una película
```bash
curl -X DELETE http://localhost:8080/api/peliculas/1
```

## Comando Útiles

### Ver logs en tiempo real
```bash
docker-compose logs -f taller-api
docker-compose logs -f cliente-nodejs
```

### Detener los servicios
```bash
docker-compose down
```

### Detener y eliminar volúmenes
```bash
docker-compose down -v
```

### Reiniciar un servicio específico
```bash
docker-compose restart taller-api
```

### Acceder a la terminal de MySQL
```bash
docker exec -it db_principal mysql -uroot -proot cine
```

## Tecnologías Utilizadas

### Backend
- **Spring Boot 2.7.14** (validado para ejecución con Java 25)
- **Spring Data JPA**
- **MySQL Connector Java 8.0.33**
- **Maven**

### Base de Datos
- **MySQL 8.0**
- **Replicación Master-Slave**

### Frontend
- **Node.js 18**
- **Express.js**
- **EJS (Embedded JavaScript)**
- **Axios (HTTP Client)**
- **CSS3**

### DevOps
- **Docker**
- **Docker Compose**
- **Nginx**

## Arquitectura

```
┌─────────────────┐
│   Nginx Load    │
│    Balancer     │
│   (8090)        │
└────────┬────────┘
         │
    ┌────┴────┐
    │          │
┌───▼───┐  ┌──▼───┐
│Flask  │  │Flask │
│Nodo1  │  │Nodo2 │
│(5050) │  │(5051)│
└───────┘  └──────┘

┌─────────────────────────┐
│  Cliente Node.js        │
│  (Express.js - 3000)    │
└────────────┬────────────┘
             │
┌────────────▼─────────────┐
│  API REST Spring Boot    │
│  (8080)                  │
└────────────┬─────────────┘
             │
    ┌────────┴──────────┐
    │                   │
┌───▼────┐         ┌───▼────┐
│  MySQL │         │  MySQL │
│Primary │◄────────┤Secondary│
│(3306) │         │(3307)  │
└────────┘         └────────┘
```

## Notas Importantes

1. **Contraseña MySQL**: Por defecto es `root`. Cambiar en producción.
2. **Network**: Los contenedores usan una red bridge llamada `taller-network`
3. **Volúmenes**: Los datos de MySQL se persisten en volúmenes nombrados
4. **Health Checks**: Cada servicio tiene health checks para garantizar disponibilidad
5. **CORS**: La API tiene CORS habilitado para acceso desde cualquier origen

## Troubleshooting

### Los contenedores no inician
```bash
# Ver logs
docker-compose logs

# Verificar que los puertos no estén en uso
netstat -an | grep LISTEN
```

### No puedo conectar a MySQL desde Spring Boot
- Verificar que `mysql_principal` esté corriendo: `docker ps`
- Verificar la contraseña en `application.properties`
- Verificar que ambos contenedores estén en la misma red

### El cliente Node.js no conecta a la API
- Verificar que `taller-api` esté corriendo
- Ver logs: `docker-compose logs cliente-nodejs`
- Probar conexión directa: `curl http://localhost:8080/api/peliculas`

### Performance lenta
- Aumentar memoria disponible para Docker
- Verificar logs: `docker-compose logs`

## Equipo de Desarrollo

- **Backend**: Spring Boot API + MySQL
- **Frontend**: Cliente Node.js (2 integrantes)
- **DevOps**: Docker Compose orchestration

## Licencia

Este proyecto es de código abierto y está disponible bajo la licencia MIT.

## Contacto

Para preguntas o sugerencias, contactar al equipo de desarrollo.
