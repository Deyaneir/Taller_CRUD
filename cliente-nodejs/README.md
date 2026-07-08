# 📱 Cliente Node.js - Consumidor de API Spring Boot

Cliente web interactivo desarrollado con Express.js y EJS que consume la API REST de Spring Boot para gestionar películas y productos.

## Características

✅ **Interfaz Web Responsive**
- Diseño moderno con gradientes CSS
- Navegación intuitiva entre películas y productos
- Formularios elegantes y funcionales

✅ **Operaciones CRUD Completas**
- Crear nuevas películas y productos
- Listar todos los registros
- Actualizar registros existentes
- Eliminar registros

✅ **Integración con API**
- Comunicación REST con Spring Boot
- Manejo de errores
- Health checks

## Estructura

```
cliente-nodejs/
├── package.json          # Dependencias npm
├── Dockerfile            # Imagen Docker
├── server.js             # Servidor Express principal
├── views/
│   ├── index.ejs        # Página de películas
│   └── productos.ejs    # Página de productos
└── public/
    ├── styles.css       # Estilos CSS
    └── script.js        # JavaScript del cliente
```

## Dependencias

- **express**: Framework web
- **axios**: Cliente HTTP
- **ejs**: Template engine
- **body-parser**: Parseo de JSON

## Instalación Local

### Requisitos
- Node.js 14+
- npm o yarn

### Pasos

1. **Instalar dependencias**
```bash
npm install
```

2. **Configurar variables de entorno**
```bash
# Crear archivo .env (opcional)
echo "API_URL=http://localhost:8080/api" > .env
```

3. **Iniciar el servidor**
```bash
npm start
```

O en modo desarrollo con auto-reload:
```bash
npm run dev
```

## Endpoints del Cliente

### Películas
- `GET /` - Página de películas
- `POST /peliculas/agregar` - Crear película
- `PUT /peliculas/:id` - Actualizar película
- `DELETE /peliculas/:id` - Eliminar película

### Productos
- `GET /productos` - Página de productos
- `POST /productos/agregar` - Crear producto
- `PUT /productos/:id` - Actualizar producto
- `DELETE /productos/:id` - Eliminar producto

### Health Check
- `GET /health` - Verificar estado del servidor

## Uso

### Acceder a la interfaz

1. Abrir navegador: http://localhost:3000
2. Navegar entre películas y productos usando el menú superior
3. Usar los formularios para crear registros
4. Hacer clic en "Editar" o "Eliminar" para gestionar registros

### Crear película
1. Completar todos los campos (Título, Director, Año, Género)
2. Hacer clic en "Agregar Película"
3. La película se agregará automáticamente a la lista

### Editar película
1. Hacer clic en "Editar" en la película deseada
2. Ingresar los nuevos valores en los prompts
3. Confirmar los cambios
4. La lista se actualizará automáticamente

### Eliminar película
1. Hacer clic en "Eliminar" en la película deseada
2. Confirmar la eliminación
3. La película desaparecerá de la lista

## Estilos

El cliente utiliza CSS moderno con:

- **Gradientes**: Transiciones suaves de colores
- **Responsive Design**: Adaptable a móviles y tablets
- **Flexbox/Grid**: Layouts flexibles
- **Animaciones**: Transiciones suaves y hover effects
- **Variables CSS**: Fácil personalización de temas

### Colores utilizados
- **Primario**: #667eea (Azul)
- **Secundario**: #764ba2 (Púrpura)
- **Éxito**: #4CAF50 (Verde)
- **Advertencia**: #FFC107 (Amarillo)
- **Peligro**: #f5576c (Rojo)

## Docker

### Construir imagen
```bash
docker build -t cliente-nodejs .
```

### Ejecutar contenedor
```bash
docker run -p 3000:3000 \
  -e API_URL=http://localhost:8080/api \
  cliente-nodejs
```

### Con Docker Compose
```bash
docker-compose up cliente-nodejs
```

## Variables de Entorno

| Variable | Default | Descripción |
|----------|---------|-------------|
| `PORT` | 3000 | Puerto donde escucha el servidor |
| `API_URL` | http://localhost:8080/api | URL base de la API |

## Comandos npm

```bash
# Iniciar servidor
npm start

# Modo desarrollo con auto-reload
npm run dev

# Ver dependencias
npm list

# Actualizar dependencias
npm update
```

## Resolución de Problemas

### Puerto 3000 en uso
```bash
# Especificar puerto diferente
PORT=3001 npm start
```

### Error al conectar a API
1. Verificar que Spring Boot esté corriendo en puerto 8080
2. Verificar URL de API: `http://localhost:8080/api/peliculas`
3. Verificar CORS habilitado en Spring Boot
4. Ver logs: `docker logs cliente_nodejs`

### Formulario no envía datos
1. Verificar consola del navegador (F12)
2. Verificar que los campos estén completos
3. Reiniciar el servidor

## Arquitectura

```
Cliente (Navegador)
       │
       ├─► GET / (index.ejs)
       ├─► GET /productos (productos.ejs)
       │
       └─► public/
           ├─► styles.css
           └─► script.js
                    │
                    └─► Fetch API
                         │
                         ▼
                    Express.js Server
                    (server.js)
                         │
                    ┌────┴─────────────┐
                    │                  │
              GET/POST/PUT/DELETE     /health
                    │
                    └──────────────────────────────►
                           API Spring Boot
                           (http://taller-api:8080/api)
```

## Mejoras Futuras

- [ ] Validación del lado del cliente
- [ ] Toast notifications
- [ ] Modal de confirmación
- [ ] Filtros de búsqueda
- [ ] Paginación
- [ ] Exportar a CSV/PDF
- [ ] Autenticación y autorización
- [ ] Caché local
- [ ] PWA (Progressive Web App)

## Testing

### Test manual de endpoints
```bash
# Obtener películas
curl http://localhost:3000/

# Verificar salud
curl http://localhost:3000/health
```

## Licencia

MIT

## Contacto

Para preguntas o sugerencias, contactar al equipo de desarrollo.
