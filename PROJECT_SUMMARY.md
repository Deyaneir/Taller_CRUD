# 📋 Resumen del Proyecto - Taller Spring Boot + MySQL + Node.js

## 🎯 Objetivo

Crear una aplicación web completa que:
1. Consume datos de una base de datos MySQL
2. Procesa los datos mediante una API REST en Spring Boot
3. Publica los datos en endpoints HTTP accesibles
4. Proporciona una interfaz web para gestionar películas y productos
5. Todo orquestado con Docker Compose

## 🏗️ Arquitectura

```
┌─────────────────────────────────────────────────────────────┐
│                   Cliente Web (Node.js)                     │
│                    Express.js + EJS                         │
│              http://localhost:3000                          │
│                                                             │
│  ┌─ Películas  ─ Productos                                │
│  │ • Agregar   • Agregar                                   │
│  │ • Listar    • Listar                                    │
│  │ • Editar    • Editar                                    │
│  │ • Eliminar  • Eliminar                                  │
└──┼────────────────────────────────────────────────────────┘
   │
   │ HTTP (JSON)
   │
┌──▼────────────────────────────────────────────────────────┐
│            API REST (Spring Boot)                          │
│           http://localhost:8080/api                        │
│                                                            │
│  ┌──────────────────┐  ┌──────────────────┐              │
│  │  /api/peliculas  │  │ /api/productos   │              │
│  │  • GET           │  │ • GET            │              │
│  │  • POST          │  │ • POST           │              │
│  │  • PUT           │  │ • PUT            │              │
│  │  • DELETE        │  │ • DELETE         │              │
│  └──────────────────┘  └──────────────────┘              │
└──┬────────────────────────────────────────────────────────┘
   │
   │ JDBC
   │
┌──▼────────────────────────────────────────────────────────┐
│                 MySQL (Master-Slave)                       │
│                                                            │
│  ┌─────────────────┐            ┌────────────────────┐   │
│  │  mysql_principal│            │ mysql_secundario  │   │
│  │  (puerto 3306)  │ ◄──────────│ (puerto 3307)      │   │
│  │                 │  Replica   │                    │   │
│  │  • cine         │            │  • cine            │   │
│  │  • productosdb  │            │  • productosdb     │   │
│  └─────────────────┘            └────────────────────┘   │
└────────────────────────────────────────────────────────────┘
```

## 📁 Estructura de Archivos

### Backend (Spring Boot)
```
taller-spring-boot/
├── src/main/java/com/example/taller/
│   ├── TallerApplication.java               # Clase principal
│   ├── controller/
│   │   ├── PeliculaController.java          # REST endpoints películas
│   │   └── ProductoController.java          # REST endpoints productos
│   ├── service/
│   │   ├── PeliculaService.java             # Lógica negocios películas
│   │   └── ProductoService.java             # Lógica negocios productos
│   ├── repository/
│   │   ├── PeliculaRepository.java          # Acceso datos JPA
│   │   └── ProductoRepository.java
│   └── model/
│       ├── Pelicula.java                    # Entidad JPA
│       └── Producto.java                    # Entidad JPA
├── src/main/resources/
│   └── application.properties                # Config Spring Boot
├── pom.xml                                   # Dependencias Maven
└── Dockerfile                                # Imagen Docker
```

### Frontend (Node.js)
```
cliente-nodejs/
├── server.js                                 # Servidor Express
├── package.json                              # Dependencias npm
├── Dockerfile                                # Imagen Docker
├── views/
│   ├── index.ejs                             # Página películas
│   └── productos.ejs                         # Página productos
└── public/
    ├── styles.css                            # Estilos
    └── script.js                             # JavaScript
```

## 🚀 Inicio Rápido

### Opción 1: Con Docker Compose (Recomendado)
```bash
cd proyecto-prueba2
docker-compose up --build
```

### Opción 2: Solo Spring Boot + Node.js
```bash
cd taller-spring-boot
docker-compose up --build
```

### Acceso
- **Web**: http://localhost:3000
- **API**: http://localhost:8080/api

## 📊 Tecnologías Utilizadas

### Backend
| Tecnología | Versión | Uso |
|-----------|---------|-----|
| Java | 25 | Lenguaje de programación |
| Spring Boot | 2.7.14 | Framework web |
| Spring Data JPA | 2.7.x | ORM y persistencia |
| Maven | 3.8+ | Gestión de dependencias |
| MySQL Connector | 8.0.33 | Driver JDBC |

### Base de Datos
| Tecnología | Versión | Uso |
|-----------|---------|-----|
| MySQL | 8.0 | Base de datos relacional |
| Replicación | Master-Slave | Alta disponibilidad |

### Frontend
| Tecnología | Versión | Uso |
|-----------|---------|-----|
| Node.js | 18 | Runtime JavaScript |
| Express.js | 4.18 | Framework web |
| EJS | 3.1 | Template engine |
| Axios | 1.6 | HTTP client |
| CSS3 | - | Estilos |

### DevOps
| Tecnología | Uso |
|-----------|-----|
| Docker | Containerización |
| Docker Compose | Orquestación |

## 📝 Funcionalidades

### API REST - Películas
- ✅ Listar todas las películas
- ✅ Obtener película por ID
- ✅ Crear nueva película
- ✅ Actualizar película existente
- ✅ Eliminar película

### API REST - Productos
- ✅ Listar todos los productos
- ✅ Obtener producto por ID
- ✅ Crear nuevo producto
- ✅ Actualizar producto existente
- ✅ Eliminar producto

### Interfaz Web
- ✅ Dashboard responsive
- ✅ Formularios CRUD
- ✅ Tablas dinámicas
- ✅ Navegación intuitiva
- ✅ Validación de datos
- ✅ Alertas de éxito/error

## 🔧 Configuración

### Variables de Entorno (Spring Boot)
```properties
SPRING_DATASOURCE_URL=jdbc:mysql://mysql_principal:3306/cine
SPRING_DATASOURCE_USERNAME=root
SPRING_DATASOURCE_PASSWORD=root
SPRING_JPA_HIBERNATE_DDL_AUTO=update
SERVER_PORT=8080
```

### Variables de Entorno (Node.js)
```bash
API_URL=http://taller-api:8080/api
PORT=3000
```

## 🧪 Testing

### Pruebas de API
```bash
# Listar películas
curl http://localhost:8080/api/peliculas

# Crear película
curl -X POST http://localhost:8080/api/peliculas \
  -H "Content-Type: application/json" \
  -d '{"titulo":"Test","director":"Test","anio":2024,"genero":"Test"}'
```

### Prueba de Interfaz
1. Navegar a http://localhost:3000
2. Crear una película
3. Verificar que aparece en la tabla
4. Editar y eliminar

### Script de Testing
```bash
chmod +x test.sh
./test.sh
```

## 📊 Base de Datos

### Esquema: cine
**Tabla: peliculas**
```sql
CREATE TABLE peliculas (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  titulo VARCHAR(255) NOT NULL,
  director VARCHAR(255) NOT NULL,
  anio INT,
  genero VARCHAR(100)
);
```

### Esquema: productosdb
**Tabla: productos**
```sql
CREATE TABLE productos (
  id BIGINT PRIMARY KEY AUTO_INCREMENT,
  nombre VARCHAR(255) NOT NULL,
  categoria VARCHAR(100),
  precio DOUBLE,
  stock INT
);
```

## 🐳 Comandos Docker

### Ver estado
```bash
docker-compose ps
```

### Ver logs
```bash
docker-compose logs -f
docker-compose logs -f taller-api
```

### Detener servicios
```bash
docker-compose stop
docker-compose down    # Sin borrar datos
docker-compose down -v # Borrar todo
```

### Reiniciar servicios
```bash
docker-compose restart taller-api
```

## 📈 Performance

| Operación | Tiempo Esperado |
|----------|-----------------|
| GET list | < 100ms |
| POST | 100-200ms |
| PUT | 100-200ms |
| DELETE | 50-100ms |

## ✅ Checklist de Implementación

- [x] Entidades JPA (Pelicula, Producto)
- [x] Repositorios Spring Data JPA
- [x] Servicios de lógica de negocio
- [x] Controladores REST
- [x] Configuración de aplicación
- [x] Dockerfile Spring Boot
- [x] Cliente Node.js Express
- [x] Vistas EJS
- [x] Estilos CSS
- [x] Docker Compose
- [x] Documentación API
- [x] Guía de instalación
- [x] Script de testing
- [x] README

## 🎓 Objetivos de Aprendizaje

Después de completar este taller, entenderás:

1. **Spring Boot**
   - Crear aplicaciones REST con Spring Boot
   - Usar Spring Data JPA para acceso a datos
   - Configurar conexiones a base de datos

2. **MySQL**
   - Crear y modelar bases de datos
   - Usar replicación Master-Slave
   - Optimizar queries

3. **Node.js + Express**
   - Crear servidores web con Express
   - Consumir APIs REST externas
   - Usar template engines (EJS)

4. **Docker**
   - Containerizar aplicaciones
   - Orquestar servicios con Docker Compose
   - Networking de contenedores

5. **APIs REST**
   - Diseñar endpoints RESTful
   - Implementar CRUD completo
   - Manejo de errores HTTP

## 📚 Recursos Adicionales

- [Spring Boot Documentation](https://spring.io/projects/spring-boot)
- [MySQL Documentation](https://dev.mysql.com/doc/)
- [Express.js Guide](https://expressjs.com/)
- [Docker Documentation](https://docs.docker.com/)
- [REST API Best Practices](https://restfulapi.net/)

## 👥 Equipo

- **Backend**: Spring Boot + MySQL
- **Frontend**: Node.js Client (2 integrantes)
- **DevOps**: Docker & Docker Compose

## 📞 Soporte

Para problemas:
1. Verificar logs: `docker-compose logs`
2. Revisar la documentación en README.md
3. Consultar API_DOCUMENTATION.md
4. Ver SETUP.md para troubleshooting

## 🎉 Próximos Pasos

1. Ejecutar `docker-compose up --build`
2. Acceder a http://localhost:3000
3. Probar crear/editar/eliminar películas y productos
4. Explorar la API en http://localhost:8080/api
5. Revisar logs para entender el flujo

## 📄 Licencia

MIT - Libre para uso educativo y comercial

---

**Versión**: 1.0.0
**Última actualización**: 2024
**Estado**: Production Ready 🚀
