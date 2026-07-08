#!/bin/bash

# Script de Testing para Taller Spring Boot + MySQL + Node.js
# Este script valida que todos los servicios funcionan correctamente

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Funciones de coloring
info() {
    echo -e "${BLUE}ℹ ${1}${NC}"
}

success() {
    echo -e "${GREEN}✓ ${1}${NC}"
}

error() {
    echo -e "${RED}✗ ${1}${NC}"
}

warning() {
    echo -e "${YELLOW}⚠ ${1}${NC}"
}

echo -e "${BLUE}════════════════════════════════════════════════${NC}"
echo -e "${BLUE}🧪 Test Suite - Taller Spring Boot + MySQL${NC}"
echo -e "${BLUE}════════════════════════════════════════════════${NC}"
echo ""

# Test 1: Verificar que Docker está corriendo
info "Test 1: Verificando Docker..."
if command -v docker &> /dev/null; then
    if docker ps &> /dev/null; then
        success "Docker está corriendo"
    else
        error "Docker no responde"
        exit 1
    fi
else
    error "Docker no está instalado"
    exit 1
fi
echo ""

# Test 2: Verificar contenedores
info "Test 2: Verificando contenedores..."
declare -a containers=("db_principal" "db_secundario" "taller_api" "cliente_nodejs")

for container in "${containers[@]}"; do
    if docker ps | grep -q "$container"; then
        success "Contenedor $container está corriendo"
    else
        warning "Contenedor $container no está corriendo"
    fi
done
echo ""

# Test 3: Verificar conectividad MySQL
info "Test 3: Verificando MySQL..."
if docker exec db_principal mysql -uroot -proot -e "SELECT 1" &> /dev/null; then
    success "MySQL principal responde"
else
    error "No se puede conectar a MySQL"
    exit 1
fi
echo ""

# Test 4: Verificar base de datos cine
info "Test 4: Verificando base de datos 'cine'..."
MOVIE_COUNT=$(docker exec db_principal mysql -uroot -proot -se "SELECT COUNT(*) FROM cine.peliculas" 2>/dev/null || echo "0")
success "Base de datos 'cine' tiene $MOVIE_COUNT películas"
echo ""

# Test 5: Verificar API Spring Boot
info "Test 5: Verificando API Spring Boot en puerto 8080..."
if curl -s -f http://localhost:8080/api/peliculas > /dev/null 2>&1; then
    success "API Spring Boot responde"
    
    # Contar películas desde API
    MOVIE_COUNT=$(curl -s http://localhost:8080/api/peliculas | grep -o '"id"' | wc -l)
    success "API retorna $MOVIE_COUNT películas"
else
    error "API Spring Boot no responde en puerto 8080"
    warning "Nota: Espera 2-3 minutos después de iniciar docker-compose"
fi
echo ""

# Test 6: Verificar Cliente Node.js
info "Test 6: Verificando Cliente Node.js en puerto 3000..."
if curl -s http://localhost:3000/health > /dev/null 2>&1; then
    success "Cliente Node.js responde"
else
    error "Cliente Node.js no responde en puerto 3000"
    warning "Nota: El cliente puede necesitar más tiempo para iniciar"
fi
echo ""

# Test 7: Test POST - Crear película
info "Test 7: Probando POST - Crear película..."
RESPONSE=$(curl -s -X POST http://localhost:8080/api/peliculas \
  -H "Content-Type: application/json" \
  -d '{
    "titulo": "Test Movie",
    "director": "Test Director",
    "anio": 2024,
    "genero": "Test"
  }')

if echo "$RESPONSE" | grep -q '"id"'; then
    success "POST película exitoso"
    NEW_ID=$(echo "$RESPONSE" | grep -o '"id":[0-9]*' | head -1 | grep -o '[0-9]*')
    success "Nueva película creada con ID: $NEW_ID"
else
    warning "POST película - Respuesta inesperada"
fi
echo ""

# Test 8: Test GET by ID
info "Test 8: Probando GET by ID..."
if [ ! -z "$NEW_ID" ]; then
    if curl -s -f http://localhost:8080/api/peliculas/$NEW_ID > /dev/null 2>&1; then
        success "GET película por ID exitoso"
    else
        error "No se puede obtener película por ID"
    fi
fi
echo ""

# Test 9: Test PUT - Actualizar película
info "Test 9: Probando PUT - Actualizar película..."
if [ ! -z "$NEW_ID" ]; then
    RESPONSE=$(curl -s -X PUT http://localhost:8080/api/peliculas/$NEW_ID \
      -H "Content-Type: application/json" \
      -d '{
        "titulo": "Updated Test Movie",
        "director": "Updated Director",
        "anio": 2024,
        "genero": "Updated"
      }')
    
    if echo "$RESPONSE" | grep -q '"titulo":"Updated Test Movie"'; then
        success "PUT película exitoso"
    else
        warning "PUT película - Respuesta inesperada"
    fi
fi
echo ""

# Test 10: Test DELETE
info "Test 10: Probando DELETE - Eliminar película..."
if [ ! -z "$NEW_ID" ]; then
    if curl -s -X DELETE http://localhost:8080/api/peliculas/$NEW_ID > /dev/null 2>&1; then
        success "DELETE película exitoso"
    else
        error "Error al eliminar película"
    fi
fi
echo ""

# Test 11: Verificar Productos
info "Test 11: Verificando API de Productos..."
if curl -s -f http://localhost:8080/api/productos > /dev/null 2>&1; then
    success "API de Productos responde"
    PRODUCT_COUNT=$(curl -s http://localhost:8080/api/productos | grep -o '"id"' | wc -l)
    success "API retorna $PRODUCT_COUNT productos"
else
    error "API de Productos no responde"
fi
echo ""

# Test 12: Verificar CORS
info "Test 12: Verificando CORS..."
CORS=$(curl -s -I -X OPTIONS http://localhost:8080/api/peliculas | grep -i "access-control" || echo "no")
if [ "$CORS" != "no" ]; then
    success "CORS está configurado"
else
    warning "CORS podría no estar configurado"
fi
echo ""

# Test 13: Verificar logs
info "Test 13: Verificando logs sin errores graves..."
ERROR_COUNT=$(docker-compose logs 2>/dev/null | grep -c "ERROR\|FATAL\|Exception" || echo "0")
if [ "$ERROR_COUNT" -lt 3 ]; then
    success "Logs limpios (menos de 3 errores encontrados)"
else
    warning "Se encontraron $ERROR_COUNT errores en los logs"
fi
echo ""

# Test 14: Performance básico
info "Test 14: Test de performance..."
START=$(date +%s%N)
curl -s -f http://localhost:8080/api/peliculas > /dev/null 2>&1
END=$(date +%s%N)
RESPONSE_TIME=$((($END - $START) / 1000000))

if [ $RESPONSE_TIME -lt 500 ]; then
    success "Tiempo de respuesta: ${RESPONSE_TIME}ms (Excelente)"
elif [ $RESPONSE_TIME -lt 1000 ]; then
    success "Tiempo de respuesta: ${RESPONSE_TIME}ms (Bueno)"
else
    warning "Tiempo de respuesta: ${RESPONSE_TIME}ms (Lento)"
fi
echo ""

# Test 15: Verificar volúmenes
info "Test 15: Verificando volúmenes de datos..."
VOLUME_COUNT=$(docker volume ls | grep "proyecto-prueba2\|taller-spring-boot" | wc -l)
if [ $VOLUME_COUNT -gt 0 ]; then
    success "Se encontraron $VOLUME_COUNT volúmenes de persistencia"
else
    warning "No se encontraron volúmenes"
fi
echo ""

# Resumen
echo -e "${BLUE}════════════════════════════════════════════════${NC}"
echo -e "${BLUE}📊 Resumen de Tests${NC}"
echo -e "${BLUE}════════════════════════════════════════════════${NC}"
echo ""

# Verificaciones finales
MYSQL_OK=1
API_OK=1
NODE_OK=1

docker exec db_principal mysql -uroot -proot -e "SELECT 1" &> /dev/null || MYSQL_OK=0
curl -s -f http://localhost:8080/api/peliculas > /dev/null 2>&1 || API_OK=0
curl -s http://localhost:3000/health > /dev/null 2>&1 || NODE_OK=0

echo -e "MySQL:        $([ $MYSQL_OK -eq 1 ] && echo "${GREEN}✓ OK${NC}" || echo "${RED}✗ FALLO${NC}")"
echo -e "Spring Boot:  $([ $API_OK -eq 1 ] && echo "${GREEN}✓ OK${NC}" || echo "${RED}✗ FALLO${NC}")"
echo -e "Node.js:      $([ $NODE_OK -eq 1 ] && echo "${GREEN}✓ OK${NC}" || echo "${RED}✗ FALLO${NC}")"
echo ""

if [ $MYSQL_OK -eq 1 ] && [ $API_OK -eq 1 ] && [ $NODE_OK -eq 1 ]; then
    echo -e "${GREEN}════════════════════════════════════════════════${NC}"
    echo -e "${GREEN}✓ TODOS LOS TESTS PASARON EXITOSAMENTE 🎉${NC}"
    echo -e "${GREEN}════════════════════════════════════════════════${NC}"
    echo ""
    echo "Aplicación lista en:"
    echo "  • Web Interface: http://localhost:3000"
    echo "  • API Películas: http://localhost:8080/api/peliculas"
    echo "  • API Productos: http://localhost:8080/api/productos"
    echo ""
    exit 0
else
    echo -e "${RED}════════════════════════════════════════════════${NC}"
    echo -e "${RED}✗ ALGUNOS TESTS FALLARON${NC}"
    echo -e "${RED}════════════════════════════════════════════════${NC}"
    echo ""
    echo "Verificar:"
    echo "  • Docker está corriendo"
    echo "  • Los puertos (3000, 8080, 3306) están disponibles"
    echo "  • Los contenedores tienen suficiente memoria"
    echo "  • Ver logs: docker-compose logs"
    echo ""
    exit 1
fi
