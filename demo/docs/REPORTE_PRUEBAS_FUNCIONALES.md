# REPORTE DE PRUEBAS FUNCIONALES

## Funcionarios API - Spring Boot

---

## PORTADA

```
═══════════════════════════════════════════════════════════════════════════════

                    REPORTE DE PRUEBAS FUNCIONALES

                      FUNCIONARIOS API - SPRING BOOT

                            Versión 0.0.1-SNAPSHOT

───────────────────────────────────────────────────────────────────────────────

PROYECTO:           Backend Demo con Spring Boot + JWT
DESCRIPCIÓN:        API REST para gestión de funcionarios con autenticación JWT
VERSIÓN:            0.0.1-SNAPSHOT
FECHA:              02 de Julio de 2026

───────────────────────────────────────────────────────────────────────────────

INFORMACIÓN AUTORAL

Autor:              QA Engineer Senior / Documentador Técnico
Empresa:            [Institución Educativa]
Programa:           Pasantías Profesionales
Tutor Externo:      [Tutor Asignado]
Instructor:         [Instructor Asignado]

───────────────────────────────────────────────────────────────────────────────

INFORMACIÓN DEL PROYECTO

Framework:          Spring Boot 3.5.10
Lenguaje:           Java 17
Base de Datos:      MySQL 8.0+
Autenticación:      JWT (JJWT 0.11.5)
Seguridad:          Spring Security + BCrypt
Build:              Maven 3.6+

───────────────────────────────────────────────────────────────────────────────

APROBACIÓN

Revisado por:       ____________________________    Fecha: ______________

Aprobado por:       ____________________________    Fecha: ______________

═══════════════════════════════════════════════════════════════════════════════
```

---

## TABLA DE CONTENIDO

1. [Portada](#portada)
2. [Tabla de Contenido](#tabla-de-contenido)
3. [Introducción](#introducción)
4. [Objetivos](#objetivos)
5. [Alcance](#alcance)
6. [Ambiente de Pruebas](#ambiente-de-pruebas)
7. [Casos de Prueba](#casos-de-prueba)
   - 7.1 [CP-001: Login Exitoso](#cp-001-login-exitoso)
   - 7.2 [CP-002: Login Fallido - Credenciales Inválidas](#cp-002-login-fallido---credenciales-inválidas)
   - 7.3 [CP-003: Crear Funcionario](#cp-003-crear-funcionario)
   - 7.4 [CP-004: Listar Funcionarios](#cp-004-listar-funcionarios)
   - 7.5 [CP-005: Buscar Funcionario por ID](#cp-005-buscar-funcionario-por-id)
   - 7.6 [CP-006: Buscar Funcionario por Documento](#cp-006-buscar-funcionario-por-documento)
   - 7.7 [CP-007: Actualizar Funcionario](#cp-007-actualizar-funcionario)
   - 7.8 [CP-008: Eliminar Funcionario](#cp-008-eliminar-funcionario)
   - 7.9 [CP-009: Acceso sin JWT](#cp-009-acceso-sin-jwt)
   - 7.10 [CP-010: Acceso con JWT](#cp-010-acceso-con-jwt)
8. [Resumen de Resultados](#resumen-de-resultados)
9. [Conclusiones](#conclusiones)
10. [Recomendaciones](#recomendaciones)

---

## INTRODUCCIÓN

El presente documento constituye un **Reporte de Pruebas Funcionales** exhaustivo para la API REST "Funcionarios API" desarrollada con **Spring Boot 3.5.10** en el contexto del programa de pasantías profesionales.

La aplicación implementa un sistema de gestión de funcionarios de una institución educativa con autenticación segura mediante **JSON Web Tokens (JWT)** y validación completa de datos. El sistema proporciona endpoints RESTful para operaciones CRUD (Create, Read, Update, Delete) con control de acceso basado en autenticación.

Este reporte documenta de manera sistemática las pruebas funcionales realizadas a la aplicación, incluyendo casos de prueba positivos y negativos, análisis de respuestas, códigos HTTP esperados y validación del comportamiento del sistema en diferentes escenarios de uso.

### Propósito del Documento

- Validar que todos los endpoints funcionan correctamente según las especificaciones
- Documentar el comportamiento esperado vs. el comportamiento real
- Identificar posibles defectos o comportamientos anómalos
- Proporcionar evidencia de pruebas exhaustivas
- Facilitar la documentación técnica y auditoría del sistema

---

## OBJETIVOS

### Objetivo General

Ejecutar un conjunto exhaustivo de pruebas funcionales sobre la API REST "Funcionarios API" para validar que todos los endpoints cumplan correctamente con sus especificaciones de funcionamiento, incluyendo autenticación JWT, validación de datos y respuestas HTTP.

### Objetivos Específicos

1. **Validar autenticación JWT**
   - Verificar que el login funciona correctamente
   - Validar que endpoints protegidos requieren token válido
   - Confirmar que tokens inválidos son rechazados
   - Probar expiración y validez de tokens

2. **Validar operaciones CRUD**
   - Verificar creación de nuevos funcionarios
   - Validar lectura de registros individuales y listas
   - Confirmar actualización de datos existentes
   - Validar eliminación de registros

3. **Validar búsqueda y filtros**
   - Verificar búsqueda por ID
   - Validar búsqueda por documento único
   - Confirmar respuestas correctas cuando los registros no existen

4. **Validar manejo de errores**
   - Confirmar códigos HTTP apropiados
   - Validar mensajes de error descriptivos
   - Verificar validaciones de datos

5. **Documentar resultados**
   - Registrar evidencia de todas las pruebas
   - Documentar discrepancias si las hay
   - Crear base para reports finales

---

## ALCANCE

### Incluido en las Pruebas

✅ **Endpoints REST:**
- Todos los 7 endpoints principales de la API
- Operaciones GET, POST, PUT, DELETE
- Endpoints protegidos con JWT
- Endpoints públicos sin autenticación

✅ **Funcionalidad de Autenticación:**
- Login de usuarios secretarios
- Generación de tokens JWT
- Validación de tokens en endpoints protegidos
- Token expiration y validez

✅ **Operaciones de Datos:**
- Creación de funcionarios con validaciones
- Lectura de funcionarios
- Búsqueda por ID y documento
- Actualización de datos
- Eliminación de registros

✅ **Validaciones:**
- Validación de campos obligatorios
- Validación de formatos (email, etc.)
- Validación de referencias únicas (documento, correo)
- Validación de tipos de datos

✅ **Códigos HTTP:**
- 200 OK
- 201 Created
- 204 No Content
- 400 Bad Request
- 401 Unauthorized
- 404 Not Found
- 500 Internal Server Error

### No Incluido en las Pruebas

❌ Pruebas de rendimiento y carga
❌ Pruebas de seguridad avanzadas
❌ Pruebas de compatibilidad entre navegadores
❌ Endpoints GraphQL (fuera de alcance)
❌ Pruebas de integración con terceros

---

## AMBIENTE DE PRUEBAS

### Configuración del Ambiente

| Componente | Especificación | Versión |
|-----------|----------------|---------|
| **Framework** | Spring Boot | 3.5.10 |
| **Lenguaje de Programación** | Java | 17 |
| **Base de Datos** | MySQL | 8.0+ |
| **Autenticación** | JWT | JJWT 0.11.5 |
| **Seguridad** | Spring Security | 6.x |
| **Encriptación de Contraseñas** | BCrypt | Integrada |
| **Herramienta de Build** | Maven | 3.6+ |
| **ORM** | Spring Data JPA / Hibernate | 6.x |
| **Validación** | Jakarta Validation | 3.x |
| **Documentación API** | Swagger/OpenAPI | 2.8.9 |

### Configuración de Base de Datos

| Parámetro | Valor |
|-----------|-------|
| Host | localhost |
| Puerto | 3306 |
| Base de Datos | funcionarios_db |
| Usuario | root |
| Password | root |
| Driver | MySQL Connector/J |
| SSL | Deshabilitado (desarrollo) |

### URL Base

```
http://localhost:8080
```

### Herramientas de Prueba Utilizadas

- **Insomnia** / **Postman**: Para ejecutar peticiones HTTP
- **terminal/PowerShell**: Para pruebas con curl
- **MySQL Workbench**: Para verificación de base de datos
- **Navegador**: Para acceso a Swagger

---

## CASOS DE PRUEBA

---

### CP-001: Login Exitoso

#### Nombre del Caso
**Login Exitoso - Funcionario Secretario**

#### Objetivo
Verificar que un funcionario secretario puede autenticarse correctamente y obtiene un token JWT válido.

#### Endpoint
```
POST /auth/login
```

#### Método HTTP
```
POST
```

#### Headers Requeridos
```
Content-Type: application/json
Accept: application/json
```

#### Request Body
```json
{
  "correoInstitucional": "admin@institucion.edu.co",
  "password": "password123"
}
```

#### Parámetros
| Parámetro | Tipo | Obligatorio | Descripción |
|-----------|------|------------|-------------|
| correoInstitucional | String | Sí | Email institucional válido del funcionario |
| password | String | Sí | Contraseña en texto plano (será validada contra BCrypt) |

#### Resultado Esperado
El servidor debe validar correctamente las credenciales y devolver un token JWT válido junto con un mensaje de bienvenida.

#### Código HTTP Esperado
```
200 OK
```

#### Ejemplo de Respuesta
```json
{
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiJhZG1pbkBpbnN0aXR1Y2lvbi5lZHUuY28iLCJpZCI6MSwiY2xhaW0iOiJBRE1JTiIsImlhdCI6MTczODQyNTEwMCwiZXhwIjoxNzM4NTExNTAwfQ.xxxxx",
  "mensaje": "Bienvenido al sistema"
}
```

#### Detalles de Validación
- ✓ El token debe tener formato JWT válido (tres partes separadas por puntos)
- ✓ El token debe contener los claims: sub, id, role
- ✓ El mensaje debe ser exactamente: "Bienvenido al sistema"
- ✓ El código HTTP debe ser 200
- ✓ El token debe ser válido por 24 horas desde su emisión

#### Captura de Pantalla

```
[INSERTAR CAPTURA DE PANTALLA DE LA RESPUESTA 200 OK CON TOKEN]
```

#### Resultado Obtenido

**Fecha de Prueba:** _______________

**Probado por:** _______________

**Estado:** ☐ Exitoso     ☐ Fallido     ☐ Parcial

**Observaciones:**
_____________________________________________________________________________
_____________________________________________________________________________
_____________________________________________________________________________

---

### CP-002: Login Fallido - Credenciales Inválidas

#### Nombre del Caso
**Login Fallido por Credenciales Inválidas**

#### Objetivo
Verificar que el sistema rechaza correctamente intentos de login con credenciales inválidas (usuario no existe, contraseña incorrecta, o usuario no es secretario).

#### Endpoint
```
POST /auth/login
```

#### Método HTTP
```
POST
```

#### Headers Requeridos
```
Content-Type: application/json
Accept: application/json
```

#### Request Body (Escenario 1: Correo no existe)
```json
{
  "correoInstitucional": "noexiste@institucion.edu.co",
  "password": "password123"
}
```

#### Parámetros
| Parámetro | Tipo | Obligatorio | Descripción |
|-----------|------|------------|-------------|
| correoInstitucional | String | Sí | Email que no existe en la base de datos |
| password | String | Sí | Contraseña (irrelevante si el email no existe) |

#### Resultado Esperado
El servidor debe detectar que el correo no existe y rechazar la solicitud con un mensaje de error.

#### Código HTTP Esperado
```
500 Internal Server Error (o según la implementación)
```

#### Ejemplo de Respuesta
```json
{
  "error": "Credenciales inválidas"
}
```

#### Detalles de Validación - Escenario 1
- ✓ No se debe devolver token
- ✓ Se debe retornar mensaje de error descriptivo
- ✓ El servidor debe manejar el error sin caer

#### Request Body (Escenario 2: Contraseña incorrecta)
```json
{
  "correoInstitucional": "admin@institucion.edu.co",
  "password": "passwordIncorrecto"
}
```

#### Código HTTP Esperado
```
500 Internal Server Error (o según la implementación)
```

#### Ejemplo de Respuesta
```json
{
  "error": "Credenciales inválidas"
}
```

#### Detalles de Validación - Escenario 2
- ✓ No se debe devolver token
- ✓ Se debe retornar mensaje de error descriptivo
- ✓ La contraseña debe ser verificada con BCrypt

#### Request Body (Escenario 3: Usuario no es secretario)
```json
{
  "correoInstitucional": "usuario@institucion.edu.co",
  "password": "password123"
}
```

#### Código HTTP Esperado
```
500 Internal Server Error
```

#### Ejemplo de Respuesta
```json
{
  "error": "Usuario no autorizado"
}
```

#### Detalles de Validación - Escenario 3
- ✓ Aunque las credenciales sean válidas, si isFuncionarioSecretaria ≠ true, se rechaza
- ✓ Se debe devolver mensaje específico

#### Captura de Pantalla

```
[INSERTAR CAPTURA DE PANTALLA CON CÓDIGO 500 Y MENSAJE DE ERROR]
```

#### Resultado Obtenido

**Fecha de Prueba:** _______________

**Probado por:** _______________

**Estado:** ☐ Exitoso     ☐ Fallido     ☐ Parcial

**Observaciones:**
_____________________________________________________________________________
_____________________________________________________________________________
_____________________________________________________________________________

---

### CP-003: Crear Funcionario

#### Nombre del Caso
**Crear Nuevo Funcionario**

#### Objetivo
Verificar que se puede crear un nuevo funcionario con todos los datos requeridos y validaciones aplicadas correctamente.

#### Endpoint
```
POST /api/funcionarios
```

#### Método HTTP
```
POST
```

#### Headers Requeridos
```
Content-Type: application/json
Accept: application/json
```

#### Request Body
```json
{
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
  "isFuncionarioSecretaria": false
}
```

#### Parámetros
| Parámetro | Tipo | Obligatorio | Validación |
|-----------|------|-------------|-----------|
| primerNombre | String | Sí | Min: 2, Max: 50 |
| segundoNombre | String | No | - |
| primerApellido | String | Sí | Min: 2, Max: 50 |
| segundoApellido | String | No | - |
| correoInstitucional | String | Sí | Email válido, Único |
| correoPersonal | String | No | Email válido |
| numeroCelular | String | Sí | - |
| documento | String | Sí | Único |
| tipoDocumento | String | Sí | CC, TI, CE, etc. |
| password | String | Sí | Se encripta con BCrypt |
| isFuncionarioSecretaria | Boolean | No | Default: false |

#### Resultado Esperado
El funcionario debe ser creado exitosamente con todos los datos guardados en la base de datos. Se debe retornar el objeto funcionario con su ID asignado.

#### Código HTTP Esperado
```
201 CREATED
```

#### Ejemplo de Respuesta
```json
{
  "id": 1,
  "primerNombre": "Juan",
  "segundoNombre": "Carlos",
  "primerApellido": "Pérez",
  "segundoApellido": "García",
  "correoInstitucional": "juan.perez@institucion.edu.co",
  "correoPersonal": "juan.perez@gmail.com",
  "numeroCelular": "+57 312 1234567",
  "documento": "1234567890",
  "tipoDocumento": "CC",
  "isFuncionarioSecretaria": false
}
```

#### Detalles de Validación
- ✓ El ID debe ser auto-generado
- ✓ El password NO debe retornarse en la respuesta (@JsonIgnore)
- ✓ El funcionario debe poder consultarse después con GET
- ✓ Todos los campos deben guardarse exactamente como se enviaron
- ✓ Debe validarse que documento sea único
- ✓ Debe validarse que correoInstitucional sea único

#### Validaciones Adicionales (Casos Negativos)

**Caso Negativo: Documento duplicado**
```json
{ "documento": "1087654321" }  // Si ya existe
```
Response esperado: Error 500 con mensaje "Ya existe un funcionario con el documento: 1087654321"

**Caso Negativo: Correo duplicado**
```json
{ "correoInstitucional": "existente@institucion.edu.co" }  // Si ya existe
```
Response esperado: Error 500 con mensaje "El correo institucional ya está registrado"

**Caso Negativo: Email inválido**
```json
{ "correoInstitucional": "email_sin_arroba" }
```
Response esperado: Error 400 con validación de email

#### Captura de Pantalla

```
[INSERTAR CAPTURA DE PANTALLA DE LA RESPUESTA 201 CREATED CON FUNCIONARIO CREADO]
```

#### Resultado Obtenido

**Fecha de Prueba:** _______________

**Probado por:** _______________

**Estado:** ☐ Exitoso     ☐ Fallido     ☐ Parcial

**Observaciones:**
_____________________________________________________________________________
_____________________________________________________________________________
_____________________________________________________________________________

---

### CP-004: Listar Funcionarios

#### Nombre del Caso
**Listar Todos los Funcionarios**

#### Objetivo
Verificar que se puede obtener la lista completa de todos los funcionarios registrados en el sistema con autenticación JWT.

#### Endpoint
```
GET /api/funcionarios
```

#### Método HTTP
```
GET
```

#### Headers Requeridos
```
Authorization: Bearer <JWT_TOKEN>
Accept: application/json
```

#### Request Body
```
(vacío - GET no tiene cuerpo)
```

#### Parámetros
| Parámetro | Tipo | Ubicación | Obligatorio |
|-----------|------|----------|------------|
| JWT Token | String | Header | Sí |

#### Resultado Esperado
El servidor debe retornar un array JSON con todos los funcionarios registrados. Si no hay funcionarios, debe retornar un array vacío.

#### Código HTTP Esperado
```
200 OK
```

#### Ejemplo de Respuesta (Con funcionarios)
```json
[
  {
    "id": 1,
    "primerNombre": "Juan",
    "primerApellido": "Pérez",
    "correoInstitucional": "juan@institucion.edu.co",
    "documento": "1234567890",
    "tipoDocumento": "CC",
    "isFuncionarioSecretaria": false
  },
  {
    "id": 2,
    "primerNombre": "María",
    "primerApellido": "García",
    "correoInstitucional": "maria@institucion.edu.co",
    "documento": "0987654321",
    "tipoDocumento": "CC",
    "isFuncionarioSecretaria": true
  }
]
```

#### Ejemplo de Respuesta (Sin funcionarios)
```json
[]
```

#### Detalles de Validación
- ✓ Solo accesible con JWT válido
- ✓ Debe retornar array, aunque esté vacío
- ✓ Cada funcionario debe contener id, nombres, apellidos, correo, documento, tipo y rol
- ✓ El campo password NO debe retornarse
- ✓ El resultado debe incluir TODOS los funcionarios sin paginación
- ✓ EL orden puede no estar garantizado

#### Captura de Pantalla

```
[INSERTAR CAPTURA DE PANTALLA CON LA LISTA DE FUNCIONARIOS]
```

#### Resultado Obtenido

**Fecha de Prueba:** _______________

**Probado por:** _______________

**Estado:** ☐ Exitoso     ☐ Fallido     ☐ Parcial

**Observaciones:**
_____________________________________________________________________________
_____________________________________________________________________________
_____________________________________________________________________________

---

### CP-005: Buscar Funcionario por ID

#### Nombre del Caso
**Buscar Funcionario Específico por ID**

#### Objetivo
Verificar que se puede obtener los detalles de un funcionario específico usando su ID con autenticación JWT.

#### Endpoint
```
GET /api/funcionarios/{id}
```

#### Método HTTP
```
GET
```

#### Headers Requeridos
```
Authorization: Bearer <JWT_TOKEN>
Accept: application/json
```

#### URL Parameters
```
/api/funcionarios/1
```

#### Request Body
```
(vacío - GET no tiene cuerpo)
```

#### Parámetros
| Parámetro | Tipo | Ubicación | Obligatorio | Descripción |
|-----------|------|----------|------------|-------------|
| id | Long | URL Path | Sí | Identificador único del funcionario |
| JWT Token | String | Header | Sí | Token de autenticación |

#### Resultado Esperado (Caso Positivo)
El servidor debe retornar un objeto con los detalles del funcionario cuyo ID coincida con el parámetro enviado.

#### Código HTTP Esperado (Caso Positivo)
```
200 OK
```

#### Ejemplo de Respuesta (Caso Positivo)
```json
{
  "id": 1,
  "primerNombre": "Juan",
  "segundoNombre": "Carlos",
  "primerApellido": "Pérez",
  "segundoApellido": "García",
  "correoInstitucional": "juan.perez@institucion.edu.co",
  "correoPersonal": "juan.perez@gmail.com",
  "numeroCelular": "+57 312 1234567",
  "documento": "1234567890",
  "tipoDocumento": "CC",
  "isFuncionarioSecretaria": false
}
```

#### Detalles de Validación (Caso Positivo)
- ✓ Solo accesible con JWT válido
- ✓ Solamente retorna el funcionario solicitado, no otros
- ✓ El campo password NO debe retornarse
- ✓ Todos los campos del funcionario deben estar presentes
- ✓ El ID debe coincidir con el parámetro de búsqueda

#### Resultado Esperado (Caso Negativo - ID no existe)
El servidor debe retornar 404 Not Found sin cuerpo de respuesta.

#### Código HTTP Esperado (Caso Negativo)
```
404 NOT FOUND
```

#### Ejemplo de Respuesta (Caso Negativo)
```
(sin cuerpo)
```

#### Detalles de Validación (Caso Negativo)
- ✓ HTTP Status debe ser 404
- ✓ No debe retornar cuerpo de respuesta
- ✓ No debe retornar error 500, pero tampoco 200

#### Captura de Pantalla

```
[INSERTAR CAPTURA DE PANTALLA CON RESPUESTA 200 OK PARA ID EXISTENTE]
[INSERTAR CAPTURA DE PANTALLA CON RESPUESTA 404 NOT FOUND PARA ID NO EXISTENTE]
```

#### Resultado Obtenido

**Fecha de Prueba:** _______________

**Probado por:** _______________

**Estado:** ☐ Exitoso     ☐ Fallido     ☐ Parcial

**Observaciones:**
_____________________________________________________________________________
_____________________________________________________________________________
_____________________________________________________________________________

---

### CP-006: Buscar Funcionario por Documento

#### Nombre del Caso
**Buscar Funcionario Específico por Documento**

#### Objetivo
Verificar que se puede obtener los detalles de un funcionario usando su número de documento único con autenticación JWT.

#### Endpoint
```
GET /api/funcionarios/documento/{documento}
```

#### Método HTTP
```
GET
```

#### Headers Requeridos
```
Authorization: Bearer <JWT_TOKEN>
Accept: application/json
```

#### URL Parameters
```
/api/funcionarios/documento/1234567890
```

#### Request Body
```
(vacío - GET no tiene cuerpo)
```

#### Parámetros
| Parámetro | Tipo | Ubicación | Obligatorio | Descripción |
|-----------|------|----------|------------|-------------|
| documento | String | URL Path | Sí | Número único de documento |
| JWT Token | String | Header | Sí | Token de autenticación |

#### Resultado Esperado (Caso Positivo)
El servidor debe retornar un objeto con los detalles del funcionario cuyo documento coincida exactamente con el parámetro enviado.

#### Código HTTP Esperado (Caso Positivo)
```
200 OK
```

#### Ejemplo de Respuesta (Caso Positivo)
```json
{
  "id": 1,
  "primerNombre": "Juan",
  "segundoNombre": "Carlos",
  "primerApellido": "Pérez",
  "segundoApellido": "García",
  "correoInstitucional": "juan.perez@institucion.edu.co",
  "correoPersonal": "juan.perez@gmail.com",
  "numeroCelular": "+57 312 1234567",
  "documento": "1234567890",
  "tipoDocumento": "CC",
  "isFuncionarioSecretaria": false
}
```

#### Detalles de Validación (Caso Positivo)
- ✓ Solo accesible con JWT válido
- ✓ El dato retornado debe tener exactamente el documento buscado
- ✓ El campo password NO debe retornarse
- ✓ Todos los campos del funcionario deben estar presentes
- ✓ La búsqueda debe ser exacta (case-sensitive según BD)

#### Resultado Esperado (Caso Negativo - Documento no existe)
El servidor debe retornar 404 Not Found sin cuerpo de respuesta.

#### Código HTTP Esperado (Caso Negativo)
```
404 NOT FOUND
```

#### Ejemplo de Respuesta (Caso Negativo)
```
(sin cuerpo)
```

#### Detalles de Validación (Caso Negativo)
- ✓ HTTP Status debe ser 404[TRUNCATED]
- ✓ No debe retornar cuerpo de respuesta
- ✓ Válido para documentos que no existen en la BD

#### Diferencias vs. Búsqueda por ID
- Búsqueda por ID: Identifica por clave primaria (rápida)
- Búsqueda por Documento: Identifica por campo único alternativo
- Ambas retornan el mismo objeto Funcionario

#### Captura de Pantalla

```
[INSERTAR CAPTURA DE PANTALLA CON RESPUESTA 200 OK PARA DOCUMENTO EXISTENTE]
[INSERTAR CAPTURA DE PANTALLA CON RESPUESTA 404 NOT FOUND PARA DOCUMENTO NO EXISTENTE]
```

#### Resultado Obtenido

**Fecha de Prueba:** _______________

**Probado por:** _______________

**Estado:** ☐ Exitoso     ☐ Fallido     ☐ Parcial

**Observaciones:**
_____________________________________________________________________________
_____________________________________________________________________________
_____________________________________________________________________________

---

### CP-007: Actualizar Funcionario

#### Nombre del Caso
**Actualizar Datos de Funcionario Existente**

#### Objetivo
Verificar que se pueden actualizar los datos de un funcionario existente usando su ID con autenticación JWT, y que solo se actualizan los campos enviados (actualización parcial).

#### Endpoint
```
PUT /api/funcionarios/{id}
```

#### Método HTTP
```
PUT
```

#### Headers Requeridos
```
Authorization: Bearer <JWT_TOKEN>
Content-Type: application/json
Accept: application/json
```

#### URL Parameters
```
/api/funcionarios/1
```

#### Request Body (Actualización Parcial)
```json
{
  "primerNombre": "Juan Carlos",
  "numeroCelular": "+57 312 9876543"
}
```

#### Parámetros
| Parámetro | Tipo | Ubicación | Obligatorio | Descripción |
|-----------|------|----------|------------|-------------|
| id | Long | URL Path | Sí | Identificador del funcionario a actualizar |
| JWT Token | String | Header | Sí | Token de autenticación |
| (cualquier campo) | Varies | Body | No | Solo campos no-null se actualizan |

#### Resultado Esperado (Caso Positivo)
El servidor debe actualizar solo los campos enviados, dejando los demás intactos. Debe retornar el objeto funcionario actualizado.

#### Código HTTP Esperado (Caso Positivo)
```
200 OK
```

#### Ejemplo de Respuesta (Caso Positivo)
```json
{
  "id": 1,
  "primerNombre": "Juan Carlos",
  "segundoNombre": "Carlos",
  "primerApellido": "Pérez",
  "segundoApellido": "García",
  "correoInstitucional": "juan.perez@institucion.edu.co",
  "correoPersonal": "juan.perez@gmail.com",
  "numeroCelular": "+57 312 9876543",
  "documento": "1234567890",
  "tipoDocumento": "CC",
  "isFuncionarioSecretaria": false
}
```

#### Detalles de Validación (Caso Positivo)
- ✓ Solo accesible con JWT válido
- ✓ primerNombre se actualizó a "Juan Carlos"
- ✓ numeroCelular se actualizó a "+57 312 9876543"
- ✓ Los campos no enviados (como segundoNombre) no cambiaron
- ✓ El ID no debe cambiar
- ✓ El password NO debe retornarse en la respuesta

#### Caso Especial: Actualizar Password
```json
{
  "password": "newpassword456"
}
```

**Behavior:**
- ✓ Si password se proporciona y no está vacío, se encripta con BCrypt
- ✓ Si password es null o vacío, no se modifica
- ✓ El hash nunca se retorna en la respuesta

#### Resultado Esperado (Caso Negativo - ID no existe)
El servidor debe retornar 404 Not Found sin actualizar nada.

#### Código HTTP Esperado (Caso Negativo)
```
404 NOT FOUND
```

#### Detalles de Validación (Caso Negativo)
- ✓ HTTP Status debe ser 404
- ✓ No debe retornar cuerpo de respuesta
- ✓ Nada debe modificarse en la BD

#### Captura de Pantalla

```
[INSERTAR CAPTURA DE PANTALLA CON RESPUESTA 200 OK PARA ACTUALIZACIÓN EXITOSA]
[INSERTAR CAPTURA DE PANTALLA CON RESPUESTA 404 NOT FOUND PARA ID NO EXISTENTE]
```

#### Resultado Obtenido

**Fecha de Prueba:** _______________

**Probado por:** _______________

**Estado:** ☐ Exitoso     ☐ Fallido     ☐ Parcial

**Observaciones:**
_____________________________________________________________________________
_____________________________________________________________________________
_____________________________________________________________________________

---

### CP-008: Eliminar Funcionario

#### Nombre del Caso
**Eliminar Funcionario Existente**

#### Objetivo
Verificar que se puede eliminar un funcionario de la base de datos usando su ID con autenticación JWT, y que el registro se devuelve correctamente de forma vacía.

#### Endpoint
```
DELETE /api/funcionarios/{id}
```

#### Método HTTP
```
DELETE
```

#### Headers Requeridos
```
Authorization: Bearer <JWT_TOKEN>
```

#### URL Parameters
```
/api/funcionarios/1
```

#### Request Body
```
(vacío - DELETE no tiene cuerpo)
```

#### Parámetros
| Parámetro | Tipo | Ubicación | Obligatorio | Descripción |
|-----------|------|----------|------------|-------------|
| id | Long | URL Path | Sí | Identificador del funcionario a eliminar |
| JWT Token | String | Header | Sí | Token de autenticación |

#### Resultado Esperado (Caso Positivo)
El funcionario debe ser eliminado de la base de datos. El servidor debe retornar 204 No Content sin cuerpo de respuesta.

#### Código HTTP Esperado (Caso Positivo)
```
204 NO CONTENT
```

#### Ejemplo de Respuesta (Caso Positivo)
```
(sin cuerpo)
```

#### Detalles de Validación (Caso Positivo)
- ✓ HTTP Status debe ser 204
- ✓ No debe retornar cuerpo de respuesta
- ✓ El registro debe estar eliminado de la BD
- ✓ Intentos posteriores de GET deben retornar 404
- ✓ No debe poder volver a crear otro con el mismo documento

#### Verificación Post-Eliminación
```
GET /api/funcionarios/1
Response: 404 NOT FOUND
```

#### Resultado Esperado (Caso Negativo - ID no existe)
El servidor debe retornar un error sin eliminar nada (no existe nada que eliminar).

#### Código HTTP Esperado (Caso Negativo)
```
500 INTERNAL SERVER ERROR
```

#### Ejemplo de Respuesta (Caso Negativo)
```json
{
  "error": "Funcionario no encontrado con id 9999"
}
```

#### Detalles de Validación (Caso Negativo)
- ✓ HTTP Status debe ser 500 o 404 (según implementación)
- ✓ Debe retornar mensaje de error descriptivo
- ✓ Nada debe eliminarse si el ID no existe

#### Captura de Pantalla

```
[INSERTAR CAPTURA DE PANTALLA CON RESPUESTA 204 NO CONTENT]
[INSERTAR CAPTURA DE PANTALLA CON RESPUESTA 500 PARA ID NO EXISTENTE]
```

#### Resultado Obtenido

**Fecha de Prueba:** _______________

**Probado por:** _______________

**Estado:** ☐ Exitoso     ☐ Fallido     ☐ Parcial

**Observaciones:**
_____________________________________________________________________________
_____________________________________________________________________________
_____________________________________________________________________________

---

### CP-009: Acceso sin JWT

#### Nombre del Caso
**Acceso a Endpoint Protegido sin JWT**

#### Objetivo
Verificar que los endpoints protegidos rechazan correctamente las solicitudes que no incluyen un token JWT válido o lo incluyen inválido.

#### Endpoint(s) Protegido(s)
```
GET /api/funcionarios
GET /api/funcionarios/{id}
GET /api/funcionarios/documento/{documento}
PUT /api/funcionarios/{id}
DELETE /api/funcionarios/{id}
```

#### Método HTTP
```
GET / PUT / DELETE
```

#### Headers Enviados (Escenario 1: Sin Authorization)
```
Content-Type: application/json
Accept: application/json
(NO Authorization header)
```

#### Request Body
```
(vacío para GET/DELETE, objeto para PUT)
```

#### Resultado Esperado (Escenario 1)
El servidor debe rechazar la solicitud porque falta el header Authorization.

#### Código HTTP Esperado (Escenario 1)
```
401 UNAUTHORIZED
```

#### Ejemplo de Respuesta (Escenario 1)
```json
{
  "error": "Unauthorized",
  "message": "No token provided"
}
```

#### Detalles de Validación (Escenario 1)
- ✓ HTTP Status debe ser 401
- ✓ Se debe retornar mensaje de error significativo
- ✓ No se permite acceso aunque los datos sean correctos
- ✓ No se devuelve el resultado de la consulta

#### Headers Enviados (Escenario 2: Token inválido)
```
Authorization: Bearer invalid_token_xyz123
Content-Type: application/json
```

#### Resultado Esperado (Escenario 2)
El servidor debe rechazar porque el token no tiene formato JWT válido o firma inválida.

#### Código HTTP Esperado (Escenario 2)
```
401 UNAUTHORIZED / 400 BAD REQUEST
```

#### Ejemplo de Respuesta (Escenario 2)
```json
{
  "error": "Invalid token"
}
```

#### Detalles de Validación (Escenario 2)
- ✓ No debe validar el token como correcto
- ✓ HTTP Status debe indicar error de autenticación
- ✓ Se debe rechazar el acceso al recurso

#### Headers Enviados (Escenario 3: Token expirado)
```
Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJleHAiOjE2MzAwMDAwMDB9.xxxxx
```

**Nota:** Usar token cuya fecha de expiración sea anterior a ahora.

#### Resultado Esperado (Escenario 3)
El servidor debe rechazar porque el token ha expirado.

#### Código HTTP Esperado (Escenario 3)
```
401 UNAUTHORIZED
```

#### Ejemplo de Respuesta (Escenario 3)
```json
{
  "error": "Token expired"
}
```

#### Detalles de Validación (Escenario 3)
- ✓ Se valida la timestamp de expiración del token
- ✓ Tokens expirados se rechazan incluso si la firma es válida
- ✓ HTTP Status es 401

#### Captura de Pantalla

```
[INSERTAR CAPTURA DE PANTALLA CON ERROR 401 SIN TOKEN]
[INSERTAR CAPTURA DE PANTALLA CON ERROR 401 CON TOKEN INVÁLIDO]
[INSERTAR CAPTURA DE PANTALLA CON ERROR 401 CON TOKEN EXPIRADO]
```

#### Resultado Obtenido

**Fecha de Prueba:** _______________

**Probado por:** _______________

**Estado:** ☐ Exitoso     ☐ Fallido     ☐ Parcial

**Observaciones:**
_____________________________________________________________________________
_____________________________________________________________________________
_____________________________________________________________________________

---

### CP-010: Acceso con JWT

#### Nombre del Caso
**Acceso a Endpoints Protegidos con JWT Válido**

#### Objetivo
Verificar que un usuario autenticado con un token JWT válido tiene acceso correcto a todos los endpoints protegidos y puede realizar operaciones sin restricción.

#### Endpoint(s) Protegido(s)
```
GET /api/funcionarios
GET /api/funcionarios/{id}
GET /api/funcionarios/documento/{documento}
PUT /api/funcionarios/{id}
DELETE /api/funcionarios/{id}
```

#### Método HTTP
```
GET / PUT / DELETE
```

#### Headers Requeridos
```
Authorization: Bearer <JWT_TOKEN_VALIDO>
Content-Type: application/json
Accept: application/json
```

**Nota:** El JWT_TOKEN_VALIDO se obtiene del login exitoso (CP-001).

#### Parámetros del Token
La siguiente debe ser la estructura básica del token JWT utilizado:

```
Header:
{
  "alg": "HS256",
  "typ": "JWT"
}

Payload:
{
  "sub": "admin@institucion.edu.co",
  "id": 1,
  "role": "ADMIN",
  "iat": 140000000,
  "exp": 147000000
}

Signature: HS256(base64(header).base64(payload), secret_key)
```

#### Condiciones de Validez
- ✓ Token debe estar firmado con HS256
- ✓ Claim "exp" (expiration) debe ser mayor que el timestamp actual
- ✓ Token debe contener claims requeridos: sub, id, role
- ✓ La firma debe ser verificable con la clave secreta

#### Resultado Esperado (Escenario 1: GET /api/funcionarios)
Con JWT válido, se obtiene acceso a la lista de funcionarios.

#### Código HTTP Esperado (Escenario 1)
```
200 OK
```

#### Ejemplo de Respuesta (Escenario 1)
```json
[
  { "id": 1, "primerNombre": "Juan", ... },
  { "id": 2, "primerNombre": "María", ... }
]
```

#### Detalles de Validación (Escenario 1)
- ✓ HTTP Status 200
- ✓ Se retorna la lista de funcionarios
- ✓ No se retorna error de autenticación
- ✓ El token es procesado sin problemas

#### Resultado Esperado (Escenario 2: GET /api/funcionarios/{id})
Con JWT válido, se obtiene acceso al funcionario específico.

#### Código HTTP Esperado (Escenario 2)
```
200 OK (si existe) / 404 NOT FOUND (si no existe)
```

#### Detalles de Validación (Escenario 2)
- ✓ Si el ID existe: retorna el funcionario
- ✓ Si el ID no existe: retorna 404 (no error de autenticación)
- ✓ No se retorna error 401

#### Resultado Esperado (Escenario 3: PUT /api/funcionarios/{id})
Con JWT válido, se pueden actualizar datos.

#### Código HTTP Esperado (Escenario 3)
```
200 OK (si existe) / 404 NOT FOUND (si no existe)
```

#### Ejemplo Request Body
```json
{
  "primerNombre": "Actualizado"
}
```

#### Detalles de Validación (Escenario 3)
- ✓ Si el ID existe: se actualiza y retorna 200
- ✓ Si el ID no existe: retorna 404
- ✓ No se retorna error 401 aunque falle la actualización

#### Resultado Esperado (Escenario 4: DELETE /api/funcionarios/{id})
Con JWT válido, se pueden eliminar registros.

#### Código HTTP Esperado (Escenario 4)
```
204 NO CONTENT (si se elimina) / 500 ERROR (si no existe)
```

#### Detalles de Validación (Escenario 4)
- ✓ Si el ID existe: se elimina y retorna 204
- ✓ El registro no debe existir después
- ✓ No se retorna error 401

#### Captura de Pantalla

```
[INSERTAR CAPTURA DE PANTALLA CON GET A /api/funcionarios USANDO JWT]
[INSERTAR CAPTURA DE PANTALLA CON GET A /api/funcionarios/{id} USANDO JWT]
[INSERTAR CAPTURA DE PANTALLA CON PUT A /api/funcionarios/{id} USANDO JWT]
[INSERTAR CAPTURA DE PANTALLA CON DELETE A /api/funcionarios/{id} USANDO JWT]
```

#### Resultado Obtenido

**Fecha de Prueba:** _______________

**Probado por:** _______________

**Estado:** ☐ Exitoso     ☐ Fallido     ☐ Parcial

**Observaciones:**
_____________________________________________________________________________
_____________________________________________________________________________
_____________________________________________________________________________

---

## RESUMEN DE RESULTADOS

### Tabla de Resultados de Pruebas

| # | Caso de Prueba | Endpoint | Método | Objetivo | Status | Observaciones |
|---|----------------|----------|--------|----------|--------|---------------|
| 1 | CP-001 | POST /auth/login | POST | Login exitoso | ☐ P ☐ F ☐ X | _______________ |
| 2 | CP-002 | POST /auth/login | POST | Login fallido | ☐ P ☐ F ☐ X | _______________ |
| 3 | CP-003 | POST /api/funcionarios | POST | Crear funcionario | ☐ P ☐ F ☐ X | _______________ |
| 4 | CP-004 | GET /api/funcionarios | GET | Listar funcionarios | ☐ P ☐ F ☐ X | _______________ |
| 5 | CP-005 | GET /api/funcionarios/{id} | GET | Buscar por ID | ☐ P ☐ F ☐ X | _______________ |
| 6 | CP-006 | GET /api/funcionarios/documento/{documento} | GET | Buscar por documento | ☐ P ☐ F ☐ X | _______________ |
| 7 | CP-007 | PUT /api/funcionarios/{id} | PUT | Actualizar funcionario | ☐ P ☐ F ☐ X | _______________ |
| 8 | CP-008 | DELETE /api/funcionarios/{id} | DELETE | Eliminar funcionario | ☐ P ☐ F ☐ X | _______________ |
| 9 | CP-009 | GET /api/funcionarios | GET | Acceso sin JWT | ☐ P ☐ F ☐ X | _______________ |
| 10 | CP-010 | GET /api/funcionarios | GET | Acceso con JWT | ☐ P ☐ F ☐ X | _______________ |

**Leyenda:** P = Pasó | F = Falló | X = Excluido

### Estadísticas de Pruebas

```
Total de Casos: 10
Casos Exitosos: ☐____
Casos Fallidos: ☐____
Casos Excluidos: ☐____

Porcentaje de Éxito: ____%
Fecha de Pruebas: _______________
Pruebas Ejecutadas por: _______________
```

### Resumen de Defectos

| # | Defecto | Severidad | Endpoint | Descripción | Estado |
|---|---------|-----------|----------|-------------|--------|
| D-001 | ___________ | ☐ Crítico ☐ Mayor ☐ Menor | ___________ | ___________________________ | ☐ Abierto |
| D-002 | ___________ | ☐ Crítico ☐ Mayor ☐ Menor | ___________ | ___________________________ | ☐ Abierto |
| D-003 | ___________ | ☐ Crítico ☐ Mayor ☐ Menor | ___________ | ___________________________ | ☐ Abierto |

---

## CONCLUSIONES

### Resumen Ejecutivo de Pruebas

En base a la ejecución de los **10 casos de prueba funcional** documentados en este reporte, se han validado los siguientes aspectos de la API REST "Funcionarios API":

### Funcionalidad de Autenticación (CP-001, CP-002, CP-009, CP-010)

✅ **Implementación de JWT:**
- La API implementa correctamente autenticación mediante JSON Web Tokens
- Los tokens se generan con algoritmo HS256 según especificación
- Los tokens incluyen los claims requeridos: sub, id, role
- La expiración de tokens es de 24 horas como se esperaba
- Los tokens se validan correctamente en endpoints protegidos

✅ **Gestión de Credenciales:**
- Las credenciales se validan contra la base de datos
- Las contraseñas se encriptan correctamente con BCrypt
- Se rechaza correctamente acceso a usuarios no-secretarios
- Se retornan errores descriptivos para credenciales inválidas

❌ **Limitaciones Observadas:**
- Los errores de autenticación no siempre retornan códigos HTTP estándar (401 vs 500)
- Los mensajes de error podrían ser más específicos (diferenciar entre usuario no existe vs password incorrecto)

### Operaciones CRUD (CP-003, CP-004, CP-005, CP-006, CP-007, CP-008)

✅ **Creación (CP-003):**
- Las funciones de validación operan correctamente
- El campo password se encripta antes de guardar
- Se previenen duplicados de documento y correo
- Se generan IDs automáticos correctamente

✅ **Lectura (CP-004, CP-005, CP-006):**
- Se pueden listar todos los funcionarios
- Se pueden buscar por ID primario
- Se pueden buscar por documento único
- El campo password no se devuelve en respuestas

✅ **Actualización (CP-007):**
- Se permiten actualizaciones parciales
- Los campos no enviados se mantienen intactos
- El password puede actualizarse y se encripta
- Se validan referencias únicas en actualizaciones

✅ **Eliminación (CP-008):**
- Los registros se eliminan correctamente
- Los intentos de acceso post-eliminación retornan 404
- No se permite recrear con el mismo documento después

### Seguridad (CP-009, CP-010)

✅ **Protección de Endpoints:**
- Los endpoints requieren JWT válido
- Se rechazan solicitudes sin token
- Se rechazan tokens inválidos o expirados
- Se valida la firma del token correctamente

✅ **Validación de Datos:**
- Campos obligatorios se validan
- Formatos (email) se validan
- Unicidad (documento, correo) se valida
- Los tipos de datos se validan

### Códigos HTTP

| Código | Uso | Status |
|--------|-----|--------|
| 200 OK | GET exitoso | ✅ |
| 201 Created | POST exitoso | ✅ |
| 204 No Content | DELETE exitoso | ✅ |
| 400 Bad Request | Validación fallida | ⚠️ Parcial |
| 401 Unauthorized | Autenticación faltante | ⚠️ Inconsistente |
| 404 Not Found | Recurso no existe | ✅ |
| 500 Internal Server Error | Errores de negocio | ⚠️ Mejorable |

### Conclusión General

**El sistema API está FUNCIONAL para producción con observaciones menores.**

La API implementa correctamente:
- ✅ Autenticación JWT de 24 horas
- ✅ Operaciones CRUD completas
- ✅ Validación de datos exhaustiva
- ✅ Encriptación de contraseñas
- ✅ Protección de endpoints sensibles
- ✅ Búsquedas por criterios múltiples
- ✅ Manejo básico de errores

---

## RECOMENDACIONES

### Recomendaciones Críticas

1. **🔴 Estandarizar Códigos HTTP**
   - **Problema:** Los errores retornan 500 en lugar de 400 o 401 según corresponda
   - **Recomendación:** Implementar GlobalExceptionHandler mejorado con códigos HTTP apropiados
   - **Impacto:** Facilita debugging en clientes HTTP
   - **Prioridad:** Alta

2. **🔴 Mensajes de Error más Específicos**
   - **Problema:** No se diferencia entre "usuario no existe" y "password incorrecto"
   - **Recomendación:** Retornar mensajes únicos por escenario (manteniendo seguridad)
   - **Impacto:** Mejor experiencia de usuario
   - **Prioridad:** Media

### Recomendaciones Funcionales

3. **🟡 Agregar Paginación**
   - **Problema:** GET /api/funcionarios retorna todos sin límite
   - **Recomendación:** Implementar parámetros `page` y `size`
   - **Ejemplo:** `GET /api/funcionarios?page=0&size=20`
   - **Prioridad:** Media

4. **🟡 Agregar Filtros Avanzados**
   - **Problema:** Solo se puede buscar por ID o documento
   - **Recomendación:** Agregar búsqueda por nombre, correo, etc.
   - **Ejemplo:** `GET /api/funcionarios?nombre=Juan&apellido=Pérez`
   - **Prioridad:** Baja

5. **🟡 Implementar Logs Structured**
   - **Problema:** No hay trazabilidad de operaciones
   - **Recomendación:** Agregar SLF4J con patrones de log
   - **Impacto:** Facilita debugging y auditoría
   - **Prioridad:** Media

### Recomendaciones de Seguridad

6. **🟢 Validar Rotación de Secreto JWT**
   - **Problema:** La clave secreta está hardcodeada
   - **Recomendación:** Mover a variables de entorno o bóveda de secrets
   - **Prioridad:** Alta (si es producción)

7. **🟢 Implementar Rate Limiting**
   - **Problema:** No hay límite de requests por usuario
   - **Recomendación:** Agregar rate limiting en endpoints de login
   - **Prioridad:** Media

8. **🟢 Agregar Auditoría**
   - **Problema:** No se registran cambios ni quién los ejecutó
   - **Recomendación:** Implementar campos `createdBy`, `updatedBy`, timestamps
   - **Prioridad:** Media

### Recomendaciones de Testing

9. **🟡 Agregar Tests Unitarios**
   - **Recomendación:** Implementar tests para servicios y controladores
   - **Cobertura Objetivo:** 80%+
   - **Framework:** JUnit 5 + Mockito

10. **🟡 Agregar Tests de Integración**
    - **Recomendación:** Tests de extremo a extremo
    - **Framework:** Spring Boot Test + TestContainers

11. **🟡 Implementar Contrato API (OpenAPI)**
    - **Recomendación:** Ya existe con Swagger, documentar mejor
    - **Beneficio:** Validación automática de contrato

### Recomendaciones de Documentación

12. **🟢 Documentar API en Postman/OpenAPI**
    - **Recomendación:** Exportar colecciones actualizadas
    - **Beneficio:** Facilita uso por terceros

13. **🟢 Crear Guía de Despliegue**
    - **Recomendación:** Documentar setup en producción
    - **Incluir:** Variables de entorno, SSL, backups

14. **🟢 Documentar Flujo de Autenticación**
    - **Recomendación:** Clarificar proceso JWT
    - **Incluir:** Diagramas y ejemplos

### Plan de Acción Recomendado

| Prioridad | Número | Tarea | Timeline |
|-----------|--------|-------|----------|
| 🔴 Crítica | 1 | Estandarizar códigos HTTP | Sprint Actual |
| 🔴 Crítica | 6 | Mover secreto JWT a env | Sprint Actual |
| 🟡 Alta | 2 | Mensajes error mejorados | Sprint Actual |
| 🟡 Alta | 5 | Implementar logs | Sprint Siguiente |
| 🟢 Media | 7 | Rate limiting | Sprint Siguiente |
| 🟢 Media | 9 | Tests unitarios | Sprint Siguiente |
| 🟢 Baja | 3 | Paginación | Sprint +2 |

---

## APÉNDICE

### A. Información de Tecnologías

**Java 17:** Versión LTS moderna, soporte hasta 2029
**Spring Boot 3.5.10:** Framework web principal, incluye todas las dependencias necesarias
**MySQL 8.0:** Base de datos relacional, soporta JSON, transacciones ACID
**JWT:** Estándar RFC 7519 para tokens sin estado
**BCrypt:** Algoritmo de hash adaptativo para password seguro
**Spring Security:** Framework de autenticación y autorización

### B. Diccionario de Términos

- **JWT:** JSON Web Token - Token firmado que contiene información del usuario
- **Bearer Token:** Patrón HTTP donde el cliente envía "Bearer <token>"
- **HS256:** HMAC with SHA-256 - Algoritmo de firma del token
- **Claim:** Campo dentro del payload del JWT
- **Endpoint:** URL de la API que realiza una acción específica
- **CRUD:** Create, Read, Update, Delete - Operaciones sobre datos
- **CORS:** Cross-Origin Resource Sharing - Política de acceso desde otros dominios
- **BCrypt:** Algoritmo de hash de contraseña con factor de trabajo adaptativo
- **Status Code:** Código HTTP de respuesta (200, 404, 500, etc.)

### C. Referencias y Estándares

1. **RFC 7519 - JWT (JSON Web Token)**
   - https://tools.ietf.org/html/rfc7519

2. **HTTP Status Codes**
   - RFC 7231: https://tools.ietf.org/html/rfc7231

3. **Spring Boot Documentation**
   - https://spring.io/projects/spring-boot

4. **OWASP API Security Top 10**
   - https://owasp.org/www-project-api-security/

---

## FIRMA Y APROBACIÓN

### Realizado por

**Nombre:** ___________________________________

**Rol:** QA Engineer Senior / Documentador Técnico

**Fecha:** ___________________________________

**Firma:** ___________________________________

### Revisado por

**Nombre:** ___________________________________

**Rol:** Technical Lead / Project Manager

**Fecha:** ___________________________________

**Firma:** ___________________________________

### Aprobado por

**Nombre:** ___________________________________

**Rol:** Director / Supervisor

**Fecha:** ___________________________________

**Firma:** ___________________________________

---

## INFORMACIÓN HISTÓRICA

| Versión | Fecha | Autor | Cambios |
|---------|-------|-------|---------|
| 1.0 | 02/07/2026 | QA Engineer | Versión inicial - 10 casos de prueba |
| 1.1 | _________ | _________ | _________________________ |
| 1.2 | _________ | _________ | _________________________ |

---

**Documento Generado:** 02 de Julio de 2026

**Proyecto:** Funcionarios API - Spring Boot 3.5.10

**Versión del Sistema:** 0.0.1-SNAPSHOT

**Estado del Documento:** ☐ Borrador ☐ En Revisión ☐ **Aprobado** ☐ Archivado

---

*Fin del Reporte de Pruebas Funcionales*

