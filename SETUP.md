# 🚀 Guía de Instalación y Ejecución

## Requisitos del Sistema

- **Docker Desktop** (versión 20.10 o superior)
- **Git** (para clonar el repositorio)
- **8 GB de RAM** mínimo
- **20 GB de espacio en disco**
- **Windows 10/11, macOS o Linux**

## Estructura de Directorios Requerida

```
directorio-padre/
├── proyecto-prueba2/          # Servicios Flask + Nginx + MySQL
│   ├── docker-compose.yml
│   ├── peliculas.sql
│   ├── productos.sql
│   ├── nginx/
│   ├── nodo1/
│   └── nodo2/
│
└── taller-spring-boot/        # API Spring Boot + Cliente Node.js
    ├── pom.xml
    ├── Dockerfile
    ├── README.md
    ├── src/
    ├── cliente-nodejs/
    └── docker-compose.yml
```

## Paso 1: Clonar/Preparar los Repositorios

### Opción A: Usando Git
```bash
# Ir al directorio padre donde guardarás los proyectos
cd ~/proyectos
# o en Windows: cd C:\Users\[usuario]\proyectos

# Clonar el proyecto Flask
git clone [URL_PROYECTO_FLASK] proyecto-prueba2

# Clonar el proyecto Spring Boot
git clone [URL_PROYECTO_SPRINGBOOT] taller-spring-boot
```

### Opción B: Directorio Local
Si ya tienes ambas carpetas locales, solo asegúrate de que estén al mismo nivel:
```
├── proyecto-prueba2/
└── taller-spring-boot/
```

## Paso 2: Verificar la Estructura

```bash
# En Windows (PowerShell)
Get-Item proyecto-prueba2, taller-spring-boot

# En Linux/macOS
ls -la proyecto-prueba2 taller-spring-boot
```

Deberías ver ambas carpetas listadas.

## Paso 3: Iniciar el Proyecto

### Opción A: Usando Docker Compose (Recomendado)

```bash
# Navegarse a la carpeta del proyecto Flask
cd proyecto-prueba2

# Construir todas las imágenes e iniciar contenedores
docker-compose up --build

# En otra terminal, ver los logs de servicios específicos
docker-compose logs -f taller-api
docker-compose logs -f cliente-nodejs
```

### Opción B: Iniciar Solo Spring Boot + Node.js

```bash
# Si solo quieres los servicios nuevos (sin Flask/Nginx)
cd taller-spring-boot
docker-compose up --build
```

## Paso 4: Esperar a que Todo Inicie

Los servicios se inician en este orden:

1. **MySQL (5-10 segundos)**
   ```
   ✓ mysql_principal healthy
   ✓ mysql_secundario healthy
   ```

2. **Spring Boot API (30-90 segundos)**
   ```
   ✓ taller-api healthy
   ```

3. **Cliente Node.js (10-20 segundos)**
   ```
   ✓ cliente-nodejs healthy
   ```

**Tiempo total esperado**: 2-3 minutos

## Paso 5: Acceder a la Aplicación

Una vez todo esté running:

### 🌐 Interfaz Web
- **URL**: http://localhost:3000
- **Películas**: http://localhost:3000/
- **Productos**: http://localhost:3000/productos

### 🔌 API REST
- **Base URL**: http://localhost:8080/api
- **Películas**: http://localhost:8080/api/peliculas
- **Productos**: http://localhost:8080/api/productos

### 📊 Otros Servicios
- **Nginx LB**: http://localhost:8090
- **Flask nodo1**: http://localhost:5050
- **Flask nodo2**: http://localhost:5051

## Paso 6: Verificar que Todo Funciona

### Test rápido de la API
```bash
# Obtener todas las películas
curl http://localhost:8080/api/peliculas

# Debería retornar un JSON con la lista de películas
```

### Prueba en el navegador
1. Abrir http://localhost:3000
2. Debería ver la página de películas
3. Hacer clic en "Productos" para ver la otra página
4. Intentar agregar una nueva película

## Troubleshooting

### Error: "Cannot connect to Docker daemon"
```bash
# Asegurar que Docker Desktop está corriendo
# Windows/macOS: Abrir Docker Desktop
# Linux: sudo systemctl start docker
```

### Error: "Port already in use"
Si algún puerto ya está en uso:
```bash
# Windows - Ver qué proceso usa puerto 3000
netstat -ano | findstr :3000

# macOS/Linux
lsof -i :3000

# Cambiar el puerto en docker-compose.yml
# Cambiar "3000:3000" a "3001:3000"
```

### MySQL no inicia
```bash
# Limpiar volúmenes y reintentar
docker-compose down -v
docker-compose up --build
```

### API no conecta a MySQL
```bash
# Verificar que MySQL está corriendo
docker-compose logs mysql_principal

# Verificar conexión
docker exec db_principal mysql -uroot -proot -e "SELECT 1"
```

### Cliente Node.js no conecta a API
```bash
# Verificar que taller-api está corriendo
docker ps | grep taller-api

# Ver logs del cliente
docker-compose logs cliente-nodejs

# Probar conexión directa
curl http://localhost:8080/api/peliculas
```

## Comandos Útiles

### Ver estado de servicios
```bash
docker-compose ps
```

### Ver logs en tiempo real
```bash
docker-compose logs -f
```

### Ver logs de un servicio específico
```bash
docker-compose logs -f taller-api
docker-compose logs -f cliente-nodejs
docker-compose logs -f mysql_principal
```

### Detener todos los servicios
```bash
docker-compose stop
```

### Reiniciar un servicio
```bash
docker-compose restart taller-api
```

### Eliminar todo (sin borrar base de datos)
```bash
docker-compose down
```

### Eliminar todo incluyendo datos
```bash
docker-compose down -v
```

### Acceder a la terminal de MySQL
```bash
docker exec -it db_principal mysql -uroot -proot cine
```

### Ver tamaño de imágenes
```bash
docker images
```

## Testing Completo

### 1. Test API con curl

```bash
# GET - Obtener todas las películas
curl http://localhost:8080/api/peliculas

# POST - Crear película
curl -X POST http://localhost:8080/api/peliculas \
  -H "Content-Type: application/json" \
  -d '{
    "titulo": "Test Movie",
    "director": "Test Director",
    "anio": 2024,
    "genero": "Action"
  }'

# GET by ID
curl http://localhost:8080/api/peliculas/1

# PUT - Actualizar
curl -X PUT http://localhost:8080/api/peliculas/1 \
  -H "Content-Type: application/json" \
  -d '{
    "titulo": "Updated Movie",
    "director": "New Director",
    "anio": 2024,
    "genero": "Drama"
  }'

# DELETE
curl -X DELETE http://localhost:8080/api/peliculas/1
```

### 2. Test interfaz web

```bash
# Navegar a http://localhost:3000
# 1. Agregar nueva película con el formulario
# 2. Verifiear que aparece en la tabla
# 3. Hacer clic en Editar y cambiar datos
# 4. Hacer clic en Eliminar
# 5. Ir a Productos y repetir
```

### 3. Test de conectividad

```bash
# Health check del cliente
curl http://localhost:3000/health

# Health check de MySQL
docker exec db_principal mysql -uroot -proot -e "SELECT 1"

# Verificar red de Docker
docker network ls
docker network inspect proyecto-prueba2_taller-network
```

## Ambiente de Desarrollo vs Producción

### Desarrollo (Local)
```bash
cd proyecto-prueba2
docker-compose up --build

# Para re-compilar después de cambios
docker-compose up --build --force-recreate
```

### Producción (Servidor)
```bash
# Cambiar contraseñas en docker-compose.yml
# Cambiar API_URL a la URL del servidor

docker-compose up -d

# Verificar que está corriendo
docker-compose ps
```

## Monitoreo

### Ver métricas de Docker
```bash
docker stats

# Salida esperada:
# CONTAINER ID   NAME            CPU %   MEM USAGE / LIMIT
# ...            db_principal    2.5%    450MiB / 8GiB
# ...            taller_api      5.2%    350MiB / 8GiB
# ...            cliente_nodejs  1.2%    120MiB / 8GiB
```

### Ver logs agrupados
```bash
docker-compose logs --since 10m

# Mostrar últimas 100 líneas
docker-compose logs --tail 100
```

## Backup de Base de Datos

### Exportar datos
```bash
docker exec db_principal mysqldump -uroot -proot cine > backup_cine.sql
docker exec db_principal mysqldump -uroot -proot productosdb > backup_productos.sql
```

### Restaurar datos
```bash
docker exec -i db_principal mysql -uroot -proot cine < backup_cine.sql
```

## Limpiar Espacio

```bash
# Eliminar contenedores detenidos
docker container prune

# Eliminar imágenes no usadas
docker image prune

# Eliminar volúmenes sin usar
docker volume prune

# Todo
docker system prune -a
```

## Próximos Pasos

1. ✅ Verificar que todo funciona
2. 📝 Crear repositorio en GitHub
3. 📚 Generar documentación PDF
4. 📷 Capturar screenshots de ejecución
5. 📦 Compartir con el equipo

## Contacto y Soporte

Si tienes problemas:

1. Revisar los logs: `docker-compose logs`
2. Asegurarse de que Docker está corriendo
3. Verificar que los puertos están disponibles
4. Probar con `docker-compose down -v && docker-compose up --build`

¡Listo para desarrollar! 🚀
