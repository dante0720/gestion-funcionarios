#!/bin/bash

# ============================================================================
# FUNCIONARIOS API - EJEMPLOS DE CURL
# ============================================================================
# Archivo de referencia con ejemplos de curl para pruebas desde terminal
# Fecha: 02 de Julio de 2026
# ============================================================================

# Variables globales
BASE_URL="http://localhost:8080"
TOKEN="" # Se completa después del login

echo "=========================================================================="
echo "FUNCIONARIOS API - EJEMPLOS DE CURL"
echo "=========================================================================="
echo ""

# ============================================================================
# 1. CREAR FUNCIONARIO (POST /api/funcionarios)
# ============================================================================
echo "================================================================"
echo "1. CREAR FUNCIONARIO (Sin JWT)"
echo "================================================================"
echo ""

cat << 'EOF'
curl -X POST http://localhost:8080/api/funcionarios \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -d '{
    "primerNombre": "Juan",
    "segundoNombre": "Carlos",
    "primerApellido": "Pérez",
    "segundoApellido": "García",
    "correoInstitucional": "juan.perez@institucion.edu.co",
    "correoPersonal": "juan.perez@gmail.com",
    "numeroCelular": "+57 312 1234567",
    "documento": "1234567890",
    "tipoDocumento": "CC",
    "password": "password123",
    "isFuncionarioSecretaria": true
  }'

# Response esperado (201 Created):
# {
#   "id": 1,
#   "primerNombre": "Juan",
#   "segundoNombre": "Carlos",
#   "primerApellido": "Pérez",
#   "segundoApellido": "García",
#   "correoInstitucional": "juan.perez@institucion.edu.co",
#   "correoPersonal": "juan.perez@gmail.com",
#   "numeroCelular": "+57 312 1234567",
#   "documento": "1234567890",
#   "tipoDocumento": "CC",
#   "isFuncionarioSecretaria": true
# }
EOF

echo ""
echo ""

# ============================================================================
# 2. LOGIN (POST /auth/login)
# ============================================================================
echo "================================================================"
echo "2. LOGIN (Sin JWT)"
echo "================================================================"
echo ""

cat << 'EOF'
curl -X POST http://localhost:8080/auth/login \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -d '{
    "correoInstitucional": "juan.perez@institucion.edu.co",
    "password": "password123"
  }'

# Response esperado (200 OK):
# {
#   "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
#   "mensaje": "Bienvenido al sistema"
# }

# NOTA: Copiar el token para usar en requests protegidos
EOF

echo ""
echo ""

# ============================================================================
# 3. LISTAR FUNCIONARIOS (GET /api/funcionarios)
# ============================================================================
echo "================================================================"
echo "3. LISTAR FUNCIONARIOS (Requiere JWT)"
echo "================================================================"
echo ""

cat << 'EOF'
# Reemplazarar TOKEN_AQUI con el token obtenido del login
curl -X GET http://localhost:8080/api/funcionarios \
  -H "Authorization: Bearer TOKEN_AQUI" \
  -H "Accept: application/json"

# Response esperado (200 OK):
# [
#   {
#     "id": 1,
#     "primerNombre": "Juan",
#     ...
#   },
#   ...
# ]
EOF

echo ""
echo ""

# ============================================================================
# 4. BUSCAR FUNCIONARIO POR ID (GET /api/funcionarios/{id})
# ============================================================================
echo "================================================================"
echo "4. BUSCAR FUNCIONARIO POR ID (Requiere JWT)"
echo "================================================================"
echo ""

cat << 'EOF'
# Buscar funcionario con id=1
curl -X GET http://localhost:8080/api/funcionarios/1 \
  -H "Authorization: Bearer TOKEN_AQUI" \
  -H "Accept: application/json"

# Response esperado (200 OK):
# {
#   "id": 1,
#   "primerNombre": "Juan",
#   ...
# }

# Si no existe (404 Not Found):
# (sin cuerpo)
EOF

echo ""
echo ""

# ============================================================================
# 5. BUSCAR FUNCIONARIO POR DOCUMENTO (GET /api/funcionarios/documento/{documento})
# ============================================================================
echo "================================================================"
echo "5. BUSCAR FUNCIONARIO POR DOCUMENTO (Requiere JWT)"
echo "================================================================"
echo ""

cat << 'EOF'
# Buscar funcionario con documento=1234567890
curl -X GET "http://localhost:8080/api/funcionarios/documento/1234567890" \
  -H "Authorization: Bearer TOKEN_AQUI" \
  -H "Accept: application/json"

# Response esperado (200 OK):
# {
#   "id": 1,
#   "primerNombre": "Juan",
#   "documento": "1234567890",
#   ...
# }

# Si no existe (404 Not Found):
# (sin cuerpo)
EOF

echo ""
echo ""

# ============================================================================
# 6. ACTUALIZAR FUNCIONARIO (PUT /api/funcionarios/{id})
# ============================================================================
echo "================================================================"
echo "6. ACTUALIZAR FUNCIONARIO (Requiere JWT)"
echo "================================================================"
echo ""

cat << 'EOF'
# Actualizar funcionario con id=1
# Nota: Solo se actualizan los campos enviados
curl -X PUT http://localhost:8080/api/funcionarios/1 \
  -H "Authorization: Bearer TOKEN_AQUI" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -d '{
    "primerNombre": "Juan Carlos",
    "segundoNombre": "Miguel",
    "primerApellido": "Rodríguez",
    "segundoApellido": "López",
    "correoInstitucional": "juancarlos.rodriguez@institucion.edu.co",
    "correoPersonal": "juancarlos@gmail.com",
    "numeroCelular": "+57 312 9876543"
  }'

# Response esperado (200 OK):
# {
#   "id": 1,
#   "primerNombre": "Juan Carlos",
#   ...
# }

# Si no existe (404 Not Found):
# (sin cuerpo)
EOF

echo ""
echo ""

# ============================================================================
# 7. ACTUALIZAR SOLO NOMBRE (PUT /api/funcionarios/{id})
# ============================================================================
echo "================================================================"
echo "7. ACTUALIZAR SOLO NOMBRE (PUT Parcial - Requiere JWT)"
echo "================================================================"
echo ""

cat << 'EOF'
# Actualizar solo el primer nombre (otros campos se mantienen)
curl -X PUT http://localhost:8080/api/funcionarios/1 \
  -H "Authorization: Bearer TOKEN_AQUI" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -d '{
    "primerNombre": "Nuevo Nombre"
  }'

# Response esperado (200 OK):
# {
#   "id": 1,
#   "primerNombre": "Nuevo Nombre",
#   "segundoNombre": "Carlos",
#   ... (resto sin cambios)
# }
EOF

echo ""
echo ""

# ============================================================================
# 8. CAMBIAR PASSWORD (PUT /api/funcionarios/{id})
# ============================================================================
echo "================================================================"
echo "8. CAMBIAR PASSWORD (PUT - Requiere JWT)"
echo "================================================================"
echo ""

cat << 'EOF'
# Cambiar solo el password (se encripta automáticamente)
curl -X PUT http://localhost:8080/api/funcionarios/1 \
  -H "Authorization: Bearer TOKEN_AQUI" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -d '{
    "password": "newpassword456"
  }'

# Response esperado (200 OK):
# Funcionario actualizado con password encriptado
EOF

echo ""
echo ""

# ============================================================================
# 9. ELIMINAR FUNCIONARIO (DELETE /api/funcionarios/{id})
# ============================================================================
echo "================================================================"
echo "9. ELIMINAR FUNCIONARIO (Requiere JWT)"
echo "================================================================"
echo ""

cat << 'EOF'
# Eliminar funcionario con id=1
curl -X DELETE http://localhost:8080/api/funcionarios/1 \
  -H "Authorization: Bearer TOKEN_AQUI"

# Response esperado (204 No Content):
# (sin cuerpo)

# Si no existe (500 Internal Server Error):
# {
#   "error": "Funcionario no encontrado con id 1"
# }
EOF

echo ""
echo ""

# ============================================================================
# FLUJO COMPLETO DE EJEMPLO
# ============================================================================
echo "================================================================"
echo "FLUJO COMPLETO DE EJEMPLO (Paso a paso)"
echo "================================================================"
echo ""

cat << 'EOF'
#!/bin/bash

# Paso 1: Crear un funcionario secretaria
echo "Paso 1: Creando funcionario secretaria..."
RESPONSE=$(curl -s -X POST http://localhost:8080/api/funcionarios \
  -H "Content-Type: application/json" \
  -d '{
    "primerNombre": "Admin",
    "primerApellido": "Sistema",
    "correoInstitucional": "admin@institucion.edu.co",
    "numeroCelular": "+57 312 1111111",
    "documento": "1087654321",
    "tipoDocumento": "CC",
    "password": "admin123",
    "isFuncionarioSecretaria": true
  }')
echo $RESPONSE
echo ""

# Paso 2: Hacer login
echo "Paso 2: Haciendo login..."
LOGIN_RESPONSE=$(curl -s -X POST http://localhost:8080/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "correoInstitucional": "admin@institucion.edu.co",
    "password": "admin123"
  }')
echo $LOGIN_RESPONSE
echo ""

# Extraer token (usando jq si está disponible)
TOKEN=$(echo $LOGIN_RESPONSE | grep -o '"token":"[^"]*"' | cut -d'"' -f4)
echo "Token obtenido: $TOKEN"
echo ""

# Paso 3: Listar funcionarios
echo "Paso 3: Listando funcionarios..."
curl -s -X GET http://localhost:8080/api/funcionarios \
  -H "Authorization: Bearer $TOKEN" | json_pp
echo ""

# Paso 4: Buscar por ID
echo "Paso 4: Buscando funcionario por ID..."
curl -s -X GET http://localhost:8080/api/funcionarios/1 \
  -H "Authorization: Bearer $TOKEN" | json_pp
echo ""

# Paso 5: Actualizar
echo "Paso 5: Actualizando funcionario..."
curl -s -X PUT http://localhost:8080/api/funcionarios/1 \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"primerNombre": "Administrador"}' | json_pp
echo ""
EOF

echo ""
echo ""

# ============================================================================
# ERRORES COMUNES
# ============================================================================
echo "================================================================"
echo "ERRORES COMUNES Y SOLUCIONES"
echo "================================================================"
echo ""

cat << 'EOF'

1. 401 Unauthorized / Token inválido
   - Solución: Verificar que el token sea válido
   - Asegurarse de incluir "Bearer " antes del token
   - El token expira en 24 horas

2. 403 Forbidden / Token expirado
   - Solución: Hacer login nuevamente para obtener un nuevo token

3. 404 Not Found
   - Solución: Verificar que el ID o documento exista en la BD
   - Usar primero GET /api/funcionarios para listar todos

4. 400 Bad Request / Validación fallida
   - Solución: Verificar que todos los campos obligatorios estén presentes
   - Validaciones comunes:
     * primerNombre: min 2, max 50 caracteres
     * Email válido (correo@dominio.com)
     * Documento: debe ser único
     * Correo institucional: debe ser único

5. 500 Internal Server Error
   - Solución: Verificar que MySQL esté corriendo
   - Revisar los logs de Spring Boot
   - Verificar credenciales de base de datos

6. CORS Error (navegador)
   - La API tiene CORS habilitado, pero desde navegador podría haber restricciones
   - Usar Insomnia, Postman o curl para evitar CORS

7. Document duplicado
   - Error: "Ya existe un funcionario con el documento: X"
   - Solución: Usar un documento único o buscar funcionario existente

8. Correo institucional duplicado
   - Error: "El correo institucional ya está registrado"
   - Solución: Usar un correo institucional único o buscar funcionario existente

EOF

echo ""
echo ""

# ============================================================================
# VARIABLES DE ENTORNO ÚTILES
# ============================================================================
echo "================================================================"
echo "VARIABLES DE ENTORNO ÚTILES"
echo "================================================================"
echo ""

cat << 'EOF'

# Guardar en archivo ~/.bashrc o ~/.zshrc

export API_BASE_URL="http://localhost:8080"
export API_TOKEN=""

# Función para obtener token
get_token() {
  local email=$1
  local password=$2

  curl -s -X POST $API_BASE_URL/auth/login \
    -H "Content-Type: application/json" \
    -d "{\"correoInstitucional\":\"$email\",\"password\":\"$password\"}" \
    | grep -o '"token":"[^"]*"' | cut -d'"' -f4
}

# Uso:
# export API_TOKEN=$(get_token "admin@institucion.edu.co" "admin123")

# Función para listar funcionarios
list_funcionarios() {
  curl -s -X GET $API_BASE_URL/api/funcionarios \
    -H "Authorization: Bearer $API_TOKEN" | json_pp
}

# Función para buscar por ID
find_funcionario() {
  curl -s -X GET $API_BASE_URL/api/funcionarios/$1 \
    -H "Authorization: Bearer $API_TOKEN" | json_pp
}

EOF

echo ""
echo ""
echo "=========================================================================="
echo "Fin de ejemplos"
echo "=========================================================================="

