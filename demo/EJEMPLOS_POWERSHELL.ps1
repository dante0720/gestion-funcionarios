# ============================================================================
# FUNCIONARIOS API - EJEMPLOS DE POWERSHELL
# ============================================================================
# Archivo de referencia con ejemplos de PowerShell para pruebas desde terminal
# Fecha: 02 de Julio de 2026
# SO: Windows PowerShell
# ============================================================================

Write-Host "==========================================================================" -ForegroundColor Cyan
Write-Host "FUNCIONARIOS API - EJEMPLOS DE POWERSHELL" -ForegroundColor Cyan
Write-Host "==========================================================================" -ForegroundColor Cyan
Write-Host ""

# Variables globales
$BaseUrl = "http://localhost:8080"
$Token = "" # Se completa después del login

# ============================================================================
# 1. CREAR FUNCIONARIO (POST /api/funcionarios)
# ============================================================================
Write-Host "================================================================" -ForegroundColor Yellow
Write-Host "1. CREAR FUNCIONARIO (Sin JWT)" -ForegroundColor Yellow
Write-Host "================================================================" -ForegroundColor Yellow
Write-Host ""

$CrearFuncionarioScript = @'
$baseUrl = "http://localhost:8080"

$body = @{
    primerNombre = "Juan"
    segundoNombre = "Carlos"
    primerApellido = "Pérez"
    segundoApellido = "García"
    correoInstitucional = "juan.perez@institucion.edu.co"
    correoPersonal = "juan.perez@gmail.com"
    numeroCelular = "+57 312 1234567"
    documento = "1234567890"
    tipoDocumento = "CC"
    password = "password123"
    isFuncionarioSecretaria = $true
} | ConvertTo-Json

$response = Invoke-RestMethod -Uri "$baseUrl/api/funcionarios" `
    -Method POST `
    -Headers @{
        "Content-Type" = "application/json"
        "Accept" = "application/json"
    } `
    -Body $body

Write-Host "Response (201 Created):" -ForegroundColor Green
$response | ConvertTo-Json | Write-Host
'@

Write-Host $CrearFuncionarioScript

Write-Host ""
Write-Host ""

# ============================================================================
# 2. LOGIN (POST /auth/login)
# ============================================================================
Write-Host "================================================================" -ForegroundColor Yellow
Write-Host "2. LOGIN (Sin JWT)" -ForegroundColor Yellow
Write-Host "================================================================" -ForegroundColor Yellow
Write-Host ""

$LoginScript = @'
$baseUrl = "http://localhost:8080"

$body = @{
    correoInstitucional = "juan.perez@institucion.edu.co"
    password = "password123"
} | ConvertTo-Json

$response = Invoke-RestMethod -Uri "$baseUrl/auth/login" `
    -Method POST `
    -Headers @{
        "Content-Type" = "application/json"
        "Accept" = "application/json"
    } `
    -Body $body

Write-Host "Response (200 OK):" -ForegroundColor Green
$response | ConvertTo-Json | Write-Host

# Guardar token en variable
$script:Token = $response.token
Write-Host "Token guardado: $($script:Token.Substring(0, 20))..." -ForegroundColor Cyan
'@

Write-Host $LoginScript

Write-Host ""
Write-Host ""

# ============================================================================
# 3. LISTAR FUNCIONARIOS (GET /api/funcionarios)
# ============================================================================
Write-Host "================================================================" -ForegroundColor Yellow
Write-Host "3. LISTAR FUNCIONARIOS (Requiere JWT)" -ForegroundColor Yellow
Write-Host "================================================================" -ForegroundColor Yellow
Write-Host ""

$ListarScript = @'
$baseUrl = "http://localhost:8080"
$token = "TOKEN_AQUI" # Reemplazar con token real

$response = Invoke-RestMethod -Uri "$baseUrl/api/funcionarios" `
    -Method GET `
    -Headers @{
        "Authorization" = "Bearer $token"
        "Accept" = "application/json"
    }

Write-Host "Response (200 OK):" -ForegroundColor Green
$response | ConvertTo-Json | Write-Host
'@

Write-Host $ListarScript

Write-Host ""
Write-Host ""

# ============================================================================
# 4. BUSCAR FUNCIONARIO POR ID (GET /api/funcionarios/{id})
# ============================================================================
Write-Host "================================================================" -ForegroundColor Yellow
Write-Host "4. BUSCAR FUNCIONARIO POR ID (Requiere JWT)" -ForegroundColor Yellow
Write-Host "================================================================" -ForegroundColor Yellow
Write-Host ""

$BuscarIdScript = @'
$baseUrl = "http://localhost:8080"
$id = 1
$token = "TOKEN_AQUI" # Reemplazar con token real

$response = Invoke-RestMethod -Uri "$baseUrl/api/funcionarios/$id" `
    -Method GET `
    -Headers @{
        "Authorization" = "Bearer $token"
        "Accept" = "application/json"
    }

Write-Host "Response (200 OK):" -ForegroundColor Green
$response | ConvertTo-Json | Write-Host

# Si no existe: 404 Not Found (sin cuerpo)
'@

Write-Host $BuscarIdScript

Write-Host ""
Write-Host ""

# ============================================================================
# 5. BUSCAR FUNCIONARIO POR DOCUMENTO (GET /api/funcionarios/documento/{documento})
# ============================================================================
Write-Host "================================================================" -ForegroundColor Yellow
Write-Host "5. BUSCAR FUNCIONARIO POR DOCUMENTO (Requiere JWT)" -ForegroundColor Yellow
Write-Host "================================================================" -ForegroundColor Yellow
Write-Host ""

$BuscarDocScript = @'
$baseUrl = "http://localhost:8080"
$documento = "1234567890"
$token = "TOKEN_AQUI" # Reemplazar con token real

$response = Invoke-RestMethod -Uri "$baseUrl/api/funcionarios/documento/$documento" `
    -Method GET `
    -Headers @{
        "Authorization" = "Bearer $token"
        "Accept" = "application/json"
    }

Write-Host "Response (200 OK):" -ForegroundColor Green
$response | ConvertTo-Json | Write-Host
'@

Write-Host $BuscarDocScript

Write-Host ""
Write-Host ""

# ============================================================================
# 6. ACTUALIZAR FUNCIONARIO (PUT /api/funcionarios/{id})
# ============================================================================
Write-Host "================================================================" -ForegroundColor Yellow
Write-Host "6. ACTUALIZAR FUNCIONARIO (Requiere JWT)" -ForegroundColor Yellow
Write-Host "================================================================" -ForegroundColor Yellow
Write-Host ""

$ActualizarScript = @'
$baseUrl = "http://localhost:8080"
$id = 1
$token = "TOKEN_AQUI" # Reemplazar con token real

$body = @{
    primerNombre = "Juan Carlos"
    segundoNombre = "Miguel"
    primerApellido = "Rodríguez"
    segundoApellido = "López"
    correoInstitucional = "juancarlos.rodriguez@institucion.edu.co"
    correoPersonal = "juancarlos@gmail.com"
    numeroCelular = "+57 312 9876543"
} | ConvertTo-Json

$response = Invoke-RestMethod -Uri "$baseUrl/api/funcionarios/$id" `
    -Method PUT `
    -Headers @{
        "Authorization" = "Bearer $token"
        "Content-Type" = "application/json"
    } `
    -Body $body

Write-Host "Response (200 OK):" -ForegroundColor Green
$response | ConvertTo-Json | Write-Host
'@

Write-Host $ActualizarScript

Write-Host ""
Write-Host ""

# ============================================================================
# 7. CAMBIAR PASSWORD (PUT /api/funcionarios/{id})
# ============================================================================
Write-Host "================================================================" -ForegroundColor Yellow
Write-Host "7. CAMBIAR PASSWORD (PUT - Requiere JWT)" -ForegroundColor Yellow
Write-Host "================================================================" -ForegroundColor Yellow
Write-Host ""

$PasswordScript = @'
$baseUrl = "http://localhost:8080"
$id = 1
$token = "TOKEN_AQUI" # Reemplazar con token real

# Solo cambiar password
$body = @{
    password = "newpassword456"
} | ConvertTo-Json

$response = Invoke-RestMethod -Uri "$baseUrl/api/funcionarios/$id" `
    -Method PUT `
    -Headers @{
        "Authorization" = "Bearer $token"
        "Content-Type" = "application/json"
    } `
    -Body $body

Write-Host "Password actualizado correctamente" -ForegroundColor Green
Write-Host "Response (200 OK):" -ForegroundColor Green
$response | ConvertTo-Json | Write-Host
'@

Write-Host $PasswordScript

Write-Host ""
Write-Host ""

# ============================================================================
# 8. ELIMINAR FUNCIONARIO (DELETE /api/funcionarios/{id})
# ============================================================================
Write-Host "================================================================" -ForegroundColor Yellow
Write-Host "8. ELIMINAR FUNCIONARIO (Requiere JWT)" -ForegroundColor Yellow
Write-Host "================================================================" -ForegroundColor Yellow
Write-Host ""

$EliminarScript = @'
$baseUrl = "http://localhost:8080"
$id = 1
$token = "TOKEN_AQUI" # Reemplazar con token real

$response = Invoke-RestMethod -Uri "$baseUrl/api/funcionarios/$id" `
    -Method DELETE `
    -Headers @{
        "Authorization" = "Bearer $token"
    }

Write-Host "Funcionario eliminado correctamente" -ForegroundColor Green
Write-Host "Response (204 No Content - sin cuerpo)" -ForegroundColor Green
'@

Write-Host $EliminarScript

Write-Host ""
Write-Host ""

# ============================================================================
# FUNCIONES REUTILIZABLES
# ============================================================================
Write-Host "================================================================" -ForegroundColor Yellow
Write-Host "FUNCIONES REUTILIZABLES" -ForegroundColor Yellow
Write-Host "================================================================" -ForegroundColor Yellow
Write-Host ""

$FuncionesScript = @'
# Guardar en archivo ~/.profile o importar en PowerShell

$ApiBaseUrl = "http://localhost:8080"
$ApiToken = ""

function Get-FuncionarioToken {
    param(
        [string]$Email,
        [string]$Password
    )

    $body = @{
        correoInstitucional = $Email
        password = $Password
    } | ConvertTo-Json

    try {
        $response = Invoke-RestMethod -Uri "$ApiBaseUrl/auth/login" `
            -Method POST `
            -Headers @{
                "Content-Type" = "application/json"
            } `
            -Body $body

        $script:ApiToken = $response.token
        Write-Host "Token obtenido: $($response.mensaje)" -ForegroundColor Green
        Write-Host "Token: $($ApiToken.Substring(0, 30))..." -ForegroundColor Cyan
        return $response.token
    }
    catch {
        Write-Host "Error al obtener token: $($_.Exception.Message)" -ForegroundColor Red
    }
}

function Get-TodosFuncionarios {
    if (-not $script:ApiToken) {
        Write-Host "Token no establecido. Use Get-FuncionarioToken primero" -ForegroundColor Red
        return
    }

    try {
        $response = Invoke-RestMethod -Uri "$ApiBaseUrl/api/funcionarios" `
            -Method GET `
            -Headers @{
                "Authorization" = "Bearer $($script:ApiToken)"
            }

        return $response
    }
    catch {
        Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
    }
}

function Get-FuncionarioPorId {
    param([int]$Id)

    if (-not $script:ApiToken) {
        Write-Host "Token no establecido. Use Get-FuncionarioToken primero" -ForegroundColor Red
        return
    }

    try {
        $response = Invoke-RestMethod -Uri "$ApiBaseUrl/api/funcionarios/$Id" `
            -Method GET `
            -Headers @{
                "Authorization" = "Bearer $($script:ApiToken)"
            }

        return $response
    }
    catch {
        Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
    }
}

function Get-FuncionarioPorDocumento {
    param([string]$Documento)

    if (-not $script:ApiToken) {
        Write-Host "Token no establecido. Use Get-FuncionarioToken primero" -ForegroundColor Red
        return
    }

    try {
        $response = Invoke-RestMethod -Uri "$ApiBaseUrl/api/funcionarios/documento/$Documento" `
            -Method GET `
            -Headers @{
                "Authorization" = "Bearer $($script:ApiToken)"
            }

        return $response
    }
    catch {
        Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
    }
}

function New-Funcionario {
    param(
        [string]$PrimerNombre,
        [string]$PrimerApellido,
        [string]$CorreoInstitucional,
        [string]$NumeroCelular,
        [string]$Documento,
        [string]$TipoDocumento,
        [string]$Password,
        [switch]$EsSecretaria
    )

    $body = @{
        primerNombre = $PrimerNombre
        primerApellido = $PrimerApellido
        correoInstitucional = $CorreoInstitucional
        numeroCelular = $NumeroCelular
        documento = $Documento
        tipoDocumento = $TipoDocumento
        password = $Password
        isFuncionarioSecretaria = $EsSecretaria
    } | ConvertTo-Json

    try {
        $response = Invoke-RestMethod -Uri "$ApiBaseUrl/api/funcionarios" `
            -Method POST `
            -Headers @{
                "Content-Type" = "application/json"
            } `
            -Body $body

        Write-Host "Funcionario creado exitosamente" -ForegroundColor Green
        return $response
    }
    catch {
        Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
    }
}

# EJEMPLOS DE USO:
# $token = Get-FuncionarioToken -Email "admin@institucion.edu.co" -Password "admin123"
# $funcionarios = Get-TodosFuncionarios
# $func = Get-FuncionarioPorId -Id 1
# $func = Get-FuncionarioPorDocumento -Documento "1234567890"
# $nuevo = New-Funcionario -PrimerNombre "Juan" -PrimerApellido "Pérez" -CorreoInstitucional "juan@inst.edu.co" -NumeroCelular "3001234567" -Documento "9876543210" -TipoDocumento "CC" -Password "pass123" -EsSecretaria
'@

Write-Host $FuncionesScript

Write-Host ""
Write-Host ""

# ============================================================================
# FLUJO COMPLETO PASO A PASO
# ============================================================================
Write-Host "================================================================" -ForegroundColor Yellow
Write-Host "FLUJO COMPLETO PASO A PASO" -ForegroundColor Yellow
Write-Host "================================================================" -ForegroundColor Yellow
Write-Host ""

$FlujoScript = @'
# Paso 1: Crear funcionario secretaria
Write-Host "Paso 1: Creando funcionario secretaria..." -ForegroundColor Cyan

$body = @{
    primerNombre = "Admin"
    primerApellido = "Sistema"
    correoInstitucional = "admin@institucion.edu.co"
    numeroCelular = "+57 312 1111111"
    documento = "1087654321"
    tipoDocumento = "CC"
    password = "admin123"
    isFuncionarioSecretaria = $true
} | ConvertTo-Json

$response = Invoke-RestMethod -Uri "http://localhost:8080/api/funcionarios" `
    -Method POST `
    -Headers @{ "Content-Type" = "application/json" } `
    -Body $body

Write-Host "Funcionario creado: $($response.id)" -ForegroundColor Green
Write-Host ""

# Paso 2: Hacer login
Write-Host "Paso 2: Haciendo login..." -ForegroundColor Cyan

$body = @{
    correoInstitucional = "admin@institucion.edu.co"
    password = "admin123"
} | ConvertTo-Json

$loginResponse = Invoke-RestMethod -Uri "http://localhost:8080/auth/login" `
    -Method POST `
    -Headers @{ "Content-Type" = "application/json" } `
    -Body $body

$token = $loginResponse.token
Write-Host "Login exitoso: $($loginResponse.mensaje)" -ForegroundColor Green
Write-Host ""

# Paso 3: Listar funcionarios
Write-Host "Paso 3: Listando funcionarios..." -ForegroundColor Cyan

$funcionarios = Invoke-RestMethod -Uri "http://localhost:8080/api/funcionarios" `
    -Method GET `
    -Headers @{ "Authorization" = "Bearer $token" }

Write-Host "Total de funcionarios: $($funcionarios.Count)" -ForegroundColor Green
$funcionarios | Format-Table id, primerNombre, primerApellido, correoInstitucional
Write-Host ""

# Paso 4: Buscar por ID
Write-Host "Paso 4: Buscando funcionario por ID..." -ForegroundColor Cyan

$funcionario = Invoke-RestMethod -Uri "http://localhost:8080/api/funcionarios/1" `
    -Method GET `
    -Headers @{ "Authorization" = "Bearer $token" }

Write-Host "Funcionario encontrado:" -ForegroundColor Green
$funcionario | ConvertTo-Json | Write-Host
Write-Host ""

# Paso 5: Actualizar
Write-Host "Paso 5: Actualizando funcionario..." -ForegroundColor Cyan

$body = @{
    primerNombre = "Administrador"
    numeroCelular = "+57 312 2222222"
} | ConvertTo-Json

$actualizado = Invoke-RestMethod -Uri "http://localhost:8080/api/funcionarios/1" `
    -Method PUT `
    -Headers @{
        "Authorization" = "Bearer $token"
        "Content-Type" = "application/json"
    } `
    -Body $body

Write-Host "Funcionario actualizado:" -ForegroundColor Green
$actualizado | ConvertTo-Json | Write-Host
Write-Host ""

# Paso 6: Eliminar
Write-Host "Paso 6: Eliminando funcionario..." -ForegroundColor Cyan

Invoke-RestMethod -Uri "http://localhost:8080/api/funcionarios/1" `
    -Method DELETE `
    -Headers @{ "Authorization" = "Bearer $token" }

Write-Host "Funcionario eliminado correctamente" -ForegroundColor Green
'@

Write-Host $FlujoScript

Write-Host ""
Write-Host ""

# ============================================================================
# ERRORES COMUNES Y SOLUCIONES
# ============================================================================
Write-Host "================================================================" -ForegroundColor Yellow
Write-Host "ERRORES COMUNES Y SOLUCIONES" -ForegroundColor Yellow
Write-Host "================================================================" -ForegroundColor Yellow
Write-Host ""

Write-Host "1. 401 Unauthorized / Token inválido" -ForegroundColor Red
Write-Host "   Solución: Verificar que el token sea válido" -ForegroundColor Green
Write-Host "   - Asegurarse de incluir 'Bearer ' antes del token" -ForegroundColor Green
Write-Host "   - El token expira en 24 horas" -ForegroundColor Green
Write-Host ""

Write-Host "2. 403 Forbidden / Token expirado" -ForegroundColor Red
Write-Host "   Solución: Hacer login nuevamente para obtener un nuevo token" -ForegroundColor Green
Write-Host ""

Write-Host "3. 404 Not Found" -ForegroundColor Red
Write-Host "   Solución: Verificar que el ID o documento exista en la BD" -ForegroundColor Green
Write-Host ""

Write-Host "4. 400 Bad Request / Validación fallida" -ForegroundColor Red
Write-Host "   Solución: Verificar campos obligatorios" -ForegroundColor Green
Write-Host "   - Documento: debe ser único" -ForegroundColor Green
Write-Host "   - Correo institucional: debe ser único" -ForegroundColor Green
Write-Host ""

Write-Host "5. 500 Internal Server Error" -ForegroundColor Red
Write-Host "   Solución: Verificar que MySQL esté corriendo" -ForegroundColor Green
Write-Host ""

Write-Host ""
Write-Host "==========================================================================" -ForegroundColor Cyan
Write-Host "Fin de ejemplos" -ForegroundColor Cyan
Write-Host "==========================================================================" -ForegroundColor Cyan

