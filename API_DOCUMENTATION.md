# 📚 Documentación de API REST - Spring Boot

## Base URL

```
http://localhost:8080/api
```

## Autenticación

No se requiere autenticación en esta versión.

## CORS

La API tiene CORS habilitado para todos los orígenes:
```
Access-Control-Allow-Origin: *
Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS
Access-Control-Allow-Headers: Content-Type
```

---

## 🎬 Películas

### 1. Obtener todas las películas

**Endpoint**
```
GET /api/peliculas
```

**Parámetros**
- Ninguno

**Ejemplo de Solicitud**
```bash
curl http://localhost:8080/api/peliculas
```

**Respuesta (200 OK)**
```json
[
  {
    "id": 1,
    "titulo": "Inception",
    "director": "Christopher Nolan",
    "anio": 2010,
    "genero": "Ciencia Ficción"
  },
  {
    "id": 2,
    "titulo": "The Matrix",
    "director": "The Wachowskis",
    "anio": 1999,
    "genero": "Ciencia Ficción"
  }
]
```

---

### 2. Obtener película por ID

**Endpoint**
```
GET /api/peliculas/{id}
```

**Parámetros**
- `id` (path): ID de la película (requerido)

**Ejemplo de Solicitud**
```bash
curl http://localhost:8080/api/peliculas/1
```

**Respuesta (200 OK)**
```json
{
  "id": 1,
  "titulo": "Inception",
  "director": "Christopher Nolan",
  "anio": 2010,
  "genero": "Ciencia Ficción"
}
```

**Respuesta (404 Not Found)**
```json
```

---

### 3. Crear película

**Endpoint**
```
POST /api/peliculas
```

**Parámetros**
- `titulo` (body): Título de la película (requerido, string)
- `director` (body): Director de la película (requerido, string)
- `anio` (body): Año de lanzamiento (optional, integer)
- `genero` (body): Género de la película (optional, string)

**Ejemplo de Solicitud**
```bash
curl -X POST http://localhost:8080/api/peliculas \
  -H "Content-Type: application/json" \
  -d '{
    "titulo": "Interstellar",
    "director": "Christopher Nolan",
    "anio": 2014,
    "genero": "Ciencia Ficción"
  }'
```

**Respuesta (201 Created)**
```json
{
  "id": 3,
  "titulo": "Interstellar",
  "director": "Christopher Nolan",
  "anio": 2014,
  "genero": "Ciencia Ficción"
}
```

---

### 4. Actualizar película

**Endpoint**
```
PUT /api/peliculas/{id}
```

**Parámetros**
- `id` (path): ID de la película (requerido)
- `titulo` (body): Nuevo título (requerido, string)
- `director` (body): Nuevo director (requerido, string)
- `anio` (body): Nuevo año (optional, integer)
- `genero` (body): Nuevo género (optional, string)

**Ejemplo de Solicitud**
```bash
curl -X PUT http://localhost:8080/api/peliculas/1 \
  -H "Content-Type: application/json" \
  -d '{
    "titulo": "Inception - Enhanced",
    "director": "Christopher Nolan",
    "anio": 2010,
    "genero": "Ciencia Ficción"
  }'
```

**Respuesta (200 OK)**
```json
{
  "id": 1,
  "titulo": "Inception - Enhanced",
  "director": "Christopher Nolan",
  "anio": 2010,
  "genero": "Ciencia Ficción"
}
```

**Respuesta (404 Not Found)**
- Si el ID no existe

---

### 5. Eliminar película

**Endpoint**
```
DELETE /api/peliculas/{id}
```

**Parámetros**
- `id` (path): ID de la película (requerido)

**Ejemplo de Solicitud**
```bash
curl -X DELETE http://localhost:8080/api/peliculas/1
```

**Respuesta (204 No Content)**
- Sin cuerpo de respuesta

**Respuesta (404 Not Found)**
- Si el ID no existe

---

## 📦 Productos

### 1. Obtener todos los productos

**Endpoint**
```
GET /api/productos
```

**Respuesta (200 OK)**
```json
[
  {
    "id": 1,
    "nombre": "Popcorn",
    "categoria": "Snacks",
    "precio": 5.99,
    "stock": 100
  }
]
```

---

### 2. Obtener producto por ID

**Endpoint**
```
GET /api/productos/{id}
```

**Ejemplo de Solicitud**
```bash
curl http://localhost:8080/api/productos/1
```

---

### 3. Crear producto

**Endpoint**
```
POST /api/productos
```

**Parámetros**
- `nombre` (body): Nombre del producto (requerido, string)
- `categoria` (body): Categoría (requerido, string)
- `precio` (body): Precio (optional, double)
- `stock` (body): Cantidad en stock (optional, integer)

**Ejemplo de Solicitud**
```bash
curl -X POST http://localhost:8080/api/productos \
  -H "Content-Type: application/json" \
  -d '{
    "nombre": "Refrescante",
    "categoria": "Bebidas",
    "precio": 3.50,
    "stock": 50
  }'
```

---

### 4. Actualizar producto

**Endpoint**
```
PUT /api/productos/{id}
```

**Parámetros**
- `id` (path): ID del producto
- `nombre`, `categoria`, `precio`, `stock` (body)

---

### 5. Eliminar producto

**Endpoint**
```
DELETE /api/productos/{id}
```

---

## 🔄 Códigos de Respuesta HTTP

| Código | Descripción |
|--------|------------|
| 200 | OK - Solicitud exitosa |
| 201 | Created - Recurso creado exitosamente |
| 204 | No Content - Eliminación exitosa |
| 400 | Bad Request - Parámetros inválidos |
| 404 | Not Found - Recurso no encontrado |
| 500 | Internal Server Error - Error del servidor |

---

## 📝 Modelos de Datos

### Película

```json
{
  "id": 0,
  "titulo": "string (required)",
  "director": "string (required)",
  "anio": 0,
  "genero": "string"
}
```

**Validaciones**
- `titulo`: No puede estar vacío
- `director`: No puede estar vacío
- `anio`: Debe ser un año válido (generalmente 1900-2100)
- `genero`: Opcional

---

### Producto

```json
{
  "id": 0,
  "nombre": "string (required)",
  "categoria": "string (required)",
  "precio": 0.00,
  "stock": 0
}
```

**Validaciones**
- `nombre`: No puede estar vacío
- `categoria`: No puede estar vacío
- `precio`: Debe ser mayor a 0
- `stock`: Debe ser mayor o igual a 0

---

## 🧪 Testing con Postman

### Importar en Postman

1. Crear nueva colección: "Taller Spring Boot"
2. Agregar requests para cada endpoint

### Ejemplo: GET Películas
- **Método**: GET
- **URL**: `{{base_url}}/api/peliculas`
- **Variables**: `base_url` = `http://localhost:8080`

### Ejemplo: POST Película
- **Método**: POST
- **URL**: `{{base_url}}/api/peliculas`
- **Headers**: 
  - `Content-Type: application/json`
- **Body** (raw JSON):
```json
{
  "titulo": "Test Movie",
  "director": "Test Director",
  "anio": 2024,
  "genero": "Test"
}
```

---

## 🐚 Testing con cURL

### Script de Testing Completo

```bash
#!/bin/bash

API="http://localhost:8080/api"

echo "=== Testing Películas ==="

# GET ALL
echo "1. GET todas las películas"
curl -s $API/peliculas | jq .

# POST
echo "2. POST nueva película"
RESPONSE=$(curl -s -X POST $API/peliculas \
  -H "Content-Type: application/json" \
  -d '{
    "titulo": "Test Movie",
    "director": "Test Director",
    "anio": 2024,
    "genero": "Test"
  }')
echo $RESPONSE | jq .
MOVIE_ID=$(echo $RESPONSE | jq '.id')

# GET BY ID
echo "3. GET película por ID"
curl -s $API/peliculas/$MOVIE_ID | jq .

# PUT
echo "4. PUT actualizar película"
curl -s -X PUT $API/peliculas/$MOVIE_ID \
  -H "Content-Type: application/json" \
  -d '{
    "titulo": "Updated Movie",
    "director": "Updated Director",
    "anio": 2024,
    "genero": "Updated"
  }' | jq .

# DELETE
echo "5. DELETE película"
curl -s -X DELETE $API/peliculas/$MOVIE_ID

echo ""
echo "=== Testing Productos ==="

# Similar para productos...
```

---

## 🌐 Testing con JavaScript/Fetch API

```javascript
const BASE_URL = 'http://localhost:8080/api';

// GET todas las películas
async function getPeliculas() {
  const response = await fetch(`${BASE_URL}/peliculas`);
  return await response.json();
}

// Crear película
async function createPelicula(pelicula) {
  const response = await fetch(`${BASE_URL}/peliculas`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(pelicula)
  });
  return await response.json();
}

// Actualizar película
async function updatePelicula(id, pelicula) {
  const response = await fetch(`${BASE_URL}/peliculas/${id}`, {
    method: 'PUT',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(pelicula)
  });
  return await response.json();
}

// Eliminar película
async function deletePelicula(id) {
  await fetch(`${BASE_URL}/peliculas/${id}`, {
    method: 'DELETE'
  });
}

// Usar
getPeliculas().then(data => console.log(data));
```

---

## 📊 Estadísticas y Métricas

### Endpoints Implementados
- ✅ 5 endpoints para Películas
- ✅ 5 endpoints para Productos
- ✅ Total: 10 endpoints REST

### Operaciones Soportadas
- ✅ CREATE (POST)
- ✅ READ (GET)
- ✅ UPDATE (PUT)
- ✅ DELETE (DELETE)
- ✅ LIST (GET)

---

## 🚀 Rendimiento

### Tiempos de Respuesta Esperados
- **GET (sin filtros)**: < 100ms
- **POST**: 100-200ms
- **PUT**: 100-200ms
- **DELETE**: 50-100ms

### Límites
- **Tamaño máximo de película**: 1000 caracteres por campo
- **Tamaño máximo de producto**: 1000 caracteres por campo
- **Sin limitación de rate**: Por ahora sin throttling

---

## 🔒 Seguridad (Futuro)

Consideraciones para versiones futuras:
- [ ] Agregar autenticación (JWT)
- [ ] Implementar validaciones más estrictas
- [ ] Agregar logging de auditoría
- [ ] Rate limiting
- [ ] Encriptación de datos sensibles

---

## 📞 Soporte

Para problemas o preguntas sobre la API:

1. Verificar que el servidor esté corriendo: `curl http://localhost:8080/api/peliculas`
2. Ver logs: `docker-compose logs taller-api`
3. Verificar conectividad a MySQL: `docker exec db_principal mysql -uroot -proot -e "SELECT 1"`

---

**Última actualización**: 2024
**Versión**: 1.0.0
**Estado**: Production Ready
