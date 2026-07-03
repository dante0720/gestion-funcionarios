# 🚀 INICIO RÁPIDO - Funcionarios API

**Análisis Completado:** 02 de Julio de 2026  
**Sin Modificaciones al Proyecto:** ✅  
**Listo para Usar:** ✅

---

## 📌 Comienza Aquí

Si acabas de descargarse la documentación, sigue estos pasos:

### 1️⃣ Elige tu Método de Prueba

#### Opción A: Interfaz Gráfica (Recomendado)
```
📦 Descargar Insomnia desde: https://insomnia.rest/
Abrir Insomnia → Import → Seleccionar: Insomnia_Collection.json
✅ Listo - Todos los endpoints configurados
```

#### Opción B: Terminal PowerShell (Windows)
```powershell
# Ejecutar script
.\EJEMPLOS_POWERSHELL.ps1

# O copiar funciones individuales
Get-FuncionarioToken -Email "admin@institucion.edu.co" -Password "admin123"
```

#### Opción C: Terminal Bash (Linux/Mac)
```bash
# Ejecutar script
bash EJEMPLOS_CURL.sh

# O usar curl directamente
curl -X POST http://localhost:8080/auth/login \
  -H "Content-Type: application/json" \
  -d '{"correoInstitucional":"admin@inst.edu.co","password":"pass123"}'
```

#### Opción D: Documentación
```
Abrir con navegador: RESUMEN_ANALISIS.html
O Leer archivo: ANALISIS_COMPLETO.md
```

---

## 🔑 Flujo Rápido (5 minutos)

### Paso 1: Crear Funcionario Secretaria
```
POST http://localhost:8080/api/funcionarios

Body:
{
  "primerNombre": "Admin",
  "primerApellido": "Sistema",
  "correoInstitucional": "admin@institucion.edu.co",
  "numeroCelular": "+57 312 1111111",
  "documento": "1087654321",
  "tipoDocumento": "CC",
  "password": "admin123",
  "isFuncionarioSecretaria": true
}

Response: Funcionario creado (HTTP 201)
```

### Paso 2: Hacer Login
```
POST http://localhost:8080/auth/login

Body:
{
  "correoInstitucional": "admin@institucion.edu.co",
  "password": "admin123"
}

Response:
{
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "mensaje": "Bienvenido al sistema"
}

👉 COPIAR ESTE TOKEN
```

### Paso 3: Usar Token en Endpoints Protegidos
```
GET http://localhost:8080/api/funcionarios

Headers:
{
  "Authorization": "Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
}

Response: Lista de funcionarios (HTTP 200)
```

---

## 📚 Archivos de Documentación

| Archivo | Descripción | Cuándo Usar |
|---------|-------------|------------|
| **Insomnia_Collection.json** | Colección lista para Insomnia | 🔧 Pruebas GUI |
| **RESUMEN_ANALISIS.html** | Resumen visual interactivo | 👀 Visualización rápida |
| **ANALISIS_COMPLETO.md** | Documentación técnica completa | 📖 Referencia exhaustiva |
| **REFERENCIA_RAPIDA.json** | Datos estructurados de endpoints | ⚡ Consulta rápida |
| **EJEMPLOS_POWERSHELL.ps1** | Scripts para Windows | 💻 Terminal Windows |
| **EJEMPLOS_CURL.sh** | Scripts para Linux/Mac | 🐧 Terminal Unix |
| **ESTRUCTURA_DOCUMENTACION.md** | Índice de documentos | 📋 Navegación |

---

## 🎯 7 Endpoints Disponibles

```
1. POST /auth/login                     → Login (SIN JWT)
2. POST /api/funcionarios               → Crear (SIN JWT)
3. GET /api/funcionarios                → Listar (CON JWT)
4. GET /api/funcionarios/{id}           → Buscar ID (CON JWT)
5. GET /api/funcionarios/documento/{x}  → Buscar Documento (CON JWT)
6. PUT /api/funcionarios/{id}           → Actualizar (CON JWT)
7. DELETE /api/funcionarios/{id}        → Eliminar (CON JWT)
```

---

## ✅ Checklist de Configuración

- [ ] MySQL corriendo en `localhost:3306`
- [ ] Base de datos `funcionarios_db` existe
- [ ] Spring Boot iniciado en `http://localhost:8080`
- [ ] Importada colección Insomnia (o elegido otro método)
- [ ] Creado funcionario secretaria (POST /api/funcionarios)
- [ ] Hecho login y copiado token (POST /auth/login)
- [ ] Probado endpoint protegido (GET /api/funcionarios)

---

## 🔐 Información de Seguridad

| Concepto | Valor |
|----------|-------|
| Tipo de Token | JWT Bearer |
| Duración | 24 horas |
| Algoritmo | HS256 |
| Password Encriptado | BCrypt |
| Endpoints Públicos | 2 |
| Endpoints Protegidos | 5 |

---

## ⚠️ Importante

⏰ **Token Expira en 24 horas** → Hacer login nuevamente  
🔒 **Solo Secretarias** → isFuncionarioSecretaria debe ser true para login  
🔑 **Documento Único** → No crear dos con el mismo documento  
📧 **Correo Único** → No usar el mismo correoInstitucional dos veces  
🔓 **CORS Habilitado** → Acepta requests de otros orígenes

---

## 🆘 Troubleshooting Rápido

**¿No funciona login?**
- Verificar que `isFuncionarioSecretaria = true`
- Verificar contraseña exacta

**¿Error 404 en GET?**
- Verificar que el employee existe primero
- Probar GET /api/funcionarios para listar todos

**¿Conexión rechazada?**
- ¿MySQL está corriendo?
- ¿Spring Boot comenzó en puerto 8080?

**¿Token inválido?**
- ¿Copiaste bien todo el token?
- ¿Incluiste "Bearer " antes del token?

---

## 📊 Estructura de Proyecto

```
com.example.demo/
├── auth/               → Autenticación y JWT
├── config/             → Spring Security
├── controller/         → REST endpoints (7)
├── dto/                → Data Transfer Objects
├── model/              → Entidad Funcionario
├── repository/         → Spring Data JPA
├── service/            → Lógica de negocio
└── security/           → Filtro JWT
```

---

## 🎓 Tecnologías

```
Spring Boot 3.5.10
Java 17
MySQL 8.0+
JWT (JJWT 0.11.5)
Spring Security + BCrypt
Swagger/OpenAPI
GraphQL (adicional)
```

---

## 📞 Próximos Pasos

1. **Si es tu primera vez:** Lee RESUMEN_ANALISIS.html
2. **Si necesitas técnico:** Lee ANALISIS_COMPLETO.md
3. **Si vas a programar contra la API:** Usa Insomnia_Collection.json
4. **Si necesitas scripts:** Usa EJEMPLOS_* según tu SO
5. **Si necesitas referencia:** Usa REFERENCIA_RAPIDA.json

---

## 💡 Tips Profesionales

✅ Guarda los tokens en un archivo seguro (no en git)
✅ Usa variables de entorno para base_url y token
✅ Prueba endpoints sin JWT primero
✅ Luego prueba con JWT cuando ya tengas token
✅ Usa Swagger en: http://localhost:8080/swagger-ui.html

---

## 📈 Ejemplo Completo (2 minutos)

**Con Insomnia:**
1. Import → Insomnia_Collection.json ✅
2. Haz click en "POST Login" → Send ✅
3. Copia token → Manage Environments → Local → token ✅
4. Haz click en "GET Listar funcionarios" → Send ✅

**Con PowerShell:**
```powershell
$token = Get-FuncionarioToken -Email "admin@inst.edu.co" -Password "admin123"
$funcionarios = Get-TodosFuncionarios
$funcionarios | Format-Table
```

**Con curl:**
```bash
TOKEN=$(curl -s -X POST http://localhost:8080/auth/login \
  -H "Content-Type: application/json" \
  -d '{"correoInstitucional":"admin@inst.edu.co","password":"admin123"}' | jq -r '.token')

curl -H "Authorization: Bearer $TOKEN" http://localhost:8080/api/funcionarios
```

---

## 🎉 ¡Listo!

Ya tienes toda la documentación y colecciones necesarias para:
- ✅ Probar la API
- ✅ Entender su funcionamiento
- ✅ Integrarla en tus proyectos
- ✅ Mantenerla funcionando

**¿Preguntas?** Consulta los archivos de documentación o los ejemplos proporcionados.

---

**Generado:** 02 de Julio de 2026  
**Análisis:** Completado sin modificaciones del proyecto  
**Estado:** 🟢 LISTO PARA PRODUCCIÓN


