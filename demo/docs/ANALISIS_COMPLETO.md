# 📊 ANÁLISIS COMPLETO: Funcionarios API - Spring Boot

**Fecha de Análisis:** 02 de Julio de 2026  
**Proyecto:** Demo Spring Boot + JWT  
**Versión:** 0.0.1-SNAPSHOT

---

## 📋 RESUMEN EJECUTIVO

Este proyecto es una API REST desarrollada en **Spring Boot 3.5.10** con autenticación mediante **JWT (JSON Web Tokens)**. Gestiona funcionarios de una institución educativa con endpoints protegidos por autenticación.

### Tecnologías Utilizadas
- **Framework:** Spring Boot 3.5.10
- **Lenguaje:** Java 17
- **Base de Datos:** MySQL
- **Autenticación:** JWT (JJWT 0.11.5)
- **Seguridad:** Spring Security + BCrypt
- **API Documentation:** Swagger/OpenAPI 2.8.9
- **GraphQL:** Soportado (spring-boot-starter-graphql)
- **Validación:** Jakarta Validation

---

## 🏗️ ESTRUCTURA DEL PROYECTO

```
com.example.demo
├── auth/
│   ├── AuthController.java          # Controlador de autenticación
│   ├── AuthService.java             # Lógica de login
│   ├── JwtService.java              # Generación y validación de JWT
│   ├── LoginRequest.java            # DTO de entrada
│   └── LoginResponse.java           # DTO de respuesta
├── config/
│   ├── CorsConfig.java              # Configuración CORS
│   ├── OpenApiConfig.java           # Configuración Swagger
│   └── SecurityConfig.java          # Configuración de seguridad
├── controller/
│   ├── FuncionarioController.java   # Controlador REST de funcionarios
│   └── FuncionarioGraphQLController.java # Controlador GraphQL
├── dto/
│   └── FuncionarioDTO.java          # DTO para transferencia de datos
├── model/
│   └── Funcionario.java             # Entidad JPA
├── repository/
│   └── FuncionarioRepository.java   # Acceso a datos
├── service/
│   └── FuncionarioService.java      # Lógica de negocio
├── security/
│   └── JwtAuthenticationFilter.java # Filtro de autenticación JWT
├── exception/
│   └── GlobalExceptionHandler.java  # Manejo de excepciones
└── DemoApplication.java             # Clase principal
```

---

## 🔐 CONFIGURACIÓN DE SEGURIDAD

### Rutas Permitidas sin JWT
- ✅ `POST /auth/login`
- ✅ `POST /api/funcionarios`
- ✅ `/swagger-ui/**`
- ✅ `/v3/api-docs/**`
- ✅ `/swagger-ui.html`

### Rutas Protegidas (Requieren JWT)
- 🔒 `GET /api/funcionarios`
- 🔒 `GET /api/funcionarios/{id}`
- 🔒 `GET /api/funcionarios/documento/{documento}`
- 🔒 `PUT /api/funcionarios/{id}`
- 🔒 `DELETE /api/funcionarios/{id}`

### Configuración JWT
- **Clave Secreta:** `mi_clave_secreta_super_segura_para_jwt_2026_demo_proyecto`
- **Algoritmo:** HS256
- **Expiración:** 24 horas (86,400,000 ms)
- **Token Claims:**
  - `sub`: Correo institucional del funcionario
  - `id`: ID del funcionario
  - `role`: ADMIN (si isFuncionarioSecretaria=true) o USER
  - `iat`: Issued At (momento de creación)
  - `exp`: Expiration (expiración)

---

## 📌 ENDPOINTS DETALLADOS

### 1️⃣ AUTENTICACIÓN

#### POST /auth/login
**Identificador:** Endpoint de acceso al sistema  
**Servicio:** AuthService → login()  
**Autenticación:** ❌ NO REQUIERE  
**HTTP Status:** 200 OK

**Request Body:**
```json
{
  "correoInstitucional": "admin@institucion.edu.co",
  "password": "password123"
}
```

**Response (200 OK):**
```json
{
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "mensaje": "Bienvenido al sistema"
}
```

**Validaciones:**
- El correo institucional debe existir en la base de datos
- La contraseña debe coincidir (verificada con BCrypt)
- El funcionario DEBE tener `isFuncionarioSecretaria = true`
- Si alguna validación falla: `RuntimeException: "Credenciales inválidas"` o `"Usuario no autorizado"`

**Controlador:**
- Clase: `AuthController`
- Método: `login(LoginRequest request)`
- Ubicación: `com.example.demo.auth`

---

### 2️⃣ FUNCIONARIOS - LISTAR

#### GET /api/funcionarios
**Descripción:** Obtiene la lista completa de todos los funcionarios  
**Servicio:** FuncionarioService → listar()  
**Autenticación:** ✅ REQUIERE JWT  
**HTTP Status:** 200 OK

**Headers Requeridos:**
```
Authorization: Bearer <token>
Accept: application/json
```

**URL:** `http://localhost:8080/api/funcionarios`

**Response (200 OK):**
```json
[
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
    "isFuncionarioSecretaria": true
  },
  {
    "id": 2,
    ...
  }
]
```

**Controlador:**
- Clase: `FuncionarioController`
- Método: `listar()`
- Ubicación: `com.example.demo.controller`

---

### 3️⃣ FUNCIONARIOS - BUSCAR POR ID

#### GET /api/funcionarios/{id}
**Descripción:** Obtiene un funcionario específico por su ID  
**Servicio:** FuncionarioService → buscarPorId(Long id)  
**Autenticación:** ✅ REQUIERE JWT  
**HTTP Status:** 200 OK | 404 Not Found

**URL Parameter:**
| Parámetro | Tipo | Descripción |
|-----------|------|-------------|
| `id` | Long | Identificador único del funcionario |

**Ejemplos de URL:**
- `http://localhost:8080/api/funcionarios/1`
- `http://localhost:8080/api/funcionarios/5`

**Headers Requeridos:**
```
Authorization: Bearer <token>
Accept: application/json
```

**Response (200 OK):**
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
  "isFuncionarioSecretaria": true
}
```

**Response (404 Not Found):**
```
(sin cuerpo)
```

**Controlador:**
- Clase: `FuncionarioController`
- Método: `obtenerPorId(Long id)`
- Ubicación: `com.example.demo.controller`

---

### 4️⃣ FUNCIONARIOS - BUSCAR POR DOCUMENTO

#### GET /api/funcionarios/documento/{documento}
**Descripción:** Obtiene un funcionario por su número de documento  
**Servicio:** FuncionarioService → buscarPorDocumento(String documento)  
**Autenticación:** ✅ REQUIERE JWT  
**HTTP Status:** 200 OK | 404 Not Found

**URL Parameter:**
| Parámetro | Tipo | Descripción |
|-----------|------|-------------|
| `documento` | String | Número único de documento |

**Ejemplos de URL:**
- `http://localhost:8080/api/funcionarios/documento/1234567890`
- `http://localhost:8080/api/funcionarios/documento/CC1087654321`

**Headers Requeridos:**
```
Authorization: Bearer <token>
Accept: application/json
```

**Response (200 OK):**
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
  "isFuncionarioSecretaria": true
}
```

**Response (404 Not Found):**
```
(sin cuerpo)
```

**Controlador:**
- Clase: `FuncionarioController`
- Método: `obtenerPorDocumento(String documento)`
- Ubicación: `com.example.demo.controller`

---

### 5️⃣ FUNCIONARIOS - CREAR

#### POST /api/funcionarios
**Descripción:** Crea un nuevo funcionario en el sistema  
**Servicio:** FuncionarioService → guardar(Funcionario)  
**Autenticación:** ❌ NO REQUIERE  
**HTTP Status:** 201 Created | 400 Bad Request | 500 Internal Server Error

**URL:** `http://localhost:8080/api/funcionarios`

**Headers Requeridos:**
```
Content-Type: application/json
Accept: application/json
```

**Request Body:**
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
  "isFuncionarioSecretaria": true
}
```

**Validaciones del DTO (FuncionarioDTO):**

| Campo | Tipo | Obligatorio | Validaciones |
|-------|------|-------------|--------------|
| primerNombre | String | ✅ SÍ | Min: 2, Max: 50 caracteres |
| segundoNombre | String | ❌ NO | - |
| primerApellido | String | ✅ SÍ | Min: 2, Max: 50 caracteres |
| segundoApellido | String | ❌ NO | - |
| correoInstitucional | String | ✅ SÍ | Formato email válido, ÚNICO |
| correoPersonal | String | ❌ NO | Formato email válido |
| numeroCelular | String | ✅ SÍ | - |
| documento | String | ✅ SÍ | ÚNICO (llave única en DB) |
| tipoDocumento | String | ✅ SÍ | Ej: "CC", "TI", "CE", etc. |
| password | String | ✅ SÍ | Se encripta con BCrypt |
| isFuncionarioSecretaria | Boolean | ❌ NO | Default: false |

**Validaciones de Negocio:**
- El documento no debe existir previamente (error: "Ya existe un funcionario con el documento: X")
- El correo institucional no debe estar registrado (error: "El correo institucional ya está registrado")
- El password se encripta automáticamente con BCryptPasswordEncoder

**Response (201 Created):**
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
  "isFuncionarioSecretaria": true
}
```

**Response (400 Bad Request):**
```json
{
  "mensaje": "Validación fallida",
  "detalles": [
    "el primer nombre es obligatorio",
    "correo institucional inválido"
  ]
}
```

**Controlador:**
- Clase: `FuncionarioController`
- Método: `crear(FuncionarioDTO dto)`
- Ubicación: `com.example.demo.controller`

---

### 6️⃣ FUNCIONARIOS - ACTUALIZAR

#### PUT /api/funcionarios/{id}
**Descripción:** Actualiza los datos de un funcionario existente  
**Servicio:** FuncionarioService → actualizar(Long id, Funcionario)  
**Autenticación:** ✅ REQUIERE JWT  
**HTTP Status:** 200 OK | 404 Not Found

**URL Parameter:**
| Parámetro | Tipo | Descripción |
|-----------|------|-------------|
| `id` | Long | Identificador del funcionario a actualizar |

**Ejemplos de URL:**
- `http://localhost:8080/api/funcionarios/1`
- `http://localhost:8080/api/funcionarios/5`

**Headers Requeridos:**
```
Authorization: Bearer <token>
Content-Type: application/json
Accept: application/json
```

**Request Body (se actualizan solo los campos no-null):**
```json
{
  "primerNombre": "Juan Carlos",
  "segundoNombre": "Miguel",
  "primerApellido": "Rodríguez",
  "segundoApellido": "López",
  "correoInstitucional": "juancarlos.rodriguez@institucion.edu.co",
  "correoPersonal": "juancarlos@gmail.com",
  "numeroCelular": "+57 312 9876543",
  "documento": "1234567890",
  "tipoDocumento": "CC",
  "password": "newpassword456"
}
```

**Lógica de Actualización:**
- Solo se actualizan los campos que se envían con valor no-null
- Si password se proporciona y no está vacío, se encripta con BCrypt
- Si password es null o vacío, se ignora

**Campos Actualizables:**
- primerNombre
- segundoNombre
- primerApellido
- segundoApellido
- correoInstitucional
- correoPersonal
- numeroCelular
- documento
- tipoDocumento
- password

**Response (200 OK):**
```json
{
  "id": 1,
  "primerNombre": "Juan Carlos",
  "segundoNombre": "Miguel",
  "primerApellido": "Rodríguez",
  "segundoApellido": "López",
  "correoInstitucional": "juancarlos.rodriguez@institucion.edu.co",
  "correoPersonal": "juancarlos@gmail.com",
  "numeroCelular": "+57 312 9876543",
  "documento": "1234567890",
  "tipoDocumento": "CC",
  "isFuncionarioSecretaria": true
}
```

**Response (404 Not Found):**
```
(sin cuerpo)
```

**Controlador:**
- Clase: `FuncionarioController`
- Método: `actualizar(Long id, FuncionarioDTO dto)`
- Ubicación: `com.example.demo.controller`

---

### 7️⃣ FUNCIONARIOS - ELIMINAR

#### DELETE /api/funcionarios/{id}
**Descripción:** Elimina un funcionario del sistema  
**Servicio:** FuncionarioService → eliminar(Long id)  
**Autenticación:** ✅ REQUIERE JWT  
**HTTP Status:** 204 No Content | 500 Internal Server Error

**URL Parameter:**
| Parámetro | Tipo | Descripción |
|-----------|------|-------------|
| `id` | Long | Identificador del funcionario a eliminar |

**Ejemplos de URL:**
- `http://localhost:8080/api/funcionarios/1`
- `http://localhost:8080/api/funcionarios/5`

**Headers Requeridos:**
```
Authorization: Bearer <token>
```

**Response (204 No Content):**
```
(sin cuerpo - eliminación exitosa)
```

**Response (500 Internal Server Error):**
```json
{
  "error": "Funcionario no encontrado con id 9999"
}
```

**Controlador:**
- Clase: `FuncionarioController`
- Método: `eliminar(Long id)`
- Ubicación: `com.example.demo.controller`

---

## 🗄️ MODELO DE DATOS

### Entidad: Funcionario
```java
@Entity
@Table(name = "funcionario")
public class Funcionario {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;                           // Identificador único auto-generado
    
    @NotBlank
    private String primerNombre;               // Obligatorio
    
    private String segundoNombre;              // Opcional
    
    @NotBlank
    private String primerApellido;             // Obligatorio
    
    private String segundoApellido;            // Opcional
    
    @Email
    @NotBlank
    private String correoInstitucional;        // Obligatorio, email válido, ÚNICO
    
    @Email
    private String correoPersonal;             // Opcional, email válido
    
    @NotBlank
    private String numeroCelular;              // Obligatorio
    
    @NotBlank
    @Column(unique = true)
    private String documento;                  // Obligatorio, ÚNICO
    
    @NotBlank
    private String tipoDocumento;              // Obligatorio (CC, TI, CE, etc.)
    
    @JsonIgnore
    private String password;                   // No se devuelve en JSON
    
    private Boolean isFuncionarioSecretaria;   // Default: false, determina acceso admin
}
```

**Restricciones en Base de Datos:**
- `id`: PRIMARY KEY, AUTO_INCREMENT
- `documento`: UNIQUE NOT NULL
- `correoInstitucional`: UNIQUE NOT NULL
- Todos los campos @NotBlank: NOT NULL

---

## 🔑 DTO: Transferencia de Datos

### FuncionarioDTO (Request)
Utilizado en POST y PUT para recibir datos del cliente.

```java
public class FuncionarioDTO {
    @NotBlank(message = "El primer nombre es obligatorio")
    @Size(min = 2, max = 50)
    private String primerNombre;
    
    private String segundoNombre;
    
    @NotBlank(message = "El primer apellido es obligatorio")
    @Size(min = 2, max = 50)
    private String primerApellido;
    
    private String segundoApellido;
    
    @Email(message = "Correo institucional inválido")
    @NotBlank(message = "El correo institucional es obligatorio")
    private String correoInstitucional;
    
    @Email(message = "Correo personal inválido")
    private String correoPersonal;
    
    @NotBlank(message = "El número celular es obligatorio")
    private String numeroCelular;
    
    @NotBlank(message = "El documento es obligatorio")
    private String documento;
    
    @NotBlank(message = "El tipo de documento es obligatorio")
    private String tipoDocumento;
    
    private String password;
    
    private Boolean isFuncionarioSecretaria;
}
```

### LoginRequest (Auth)
```java
public class LoginRequest {
    private String correoInstitucional;
    private String password;
}
```

### LoginResponse (Auth)
```java
public record LoginResponse(
    String token,
    String mensaje
) {}
```

---

## 🔐 Matriz de Seguridad

| Endpoint | Método | Autenticación | Restricción | Rol Requerido |
|----------|--------|---------------|-------------|---------------|
| /auth/login | POST | ❌ | Función secretaria | ADMIN |
| /api/funcionarios | POST | ❌ | - | - |
| /api/funcionarios | GET | ✅ JWT | - | USER/ADMIN |
| /api/funcionarios/{id} | GET | ✅ JWT | - | USER/ADMIN |
| /api/funcionarios/documento/{doc} | GET | ✅ JWT | - | USER/ADMIN |
| /api/funcionarios/{id} | PUT | ✅ JWT | - | USER/ADMIN |
| /api/funcionarios/{id} | DELETE | ✅ JWT | - | USER/ADMIN |

---

## 🛠️ SERVICIOS UTILIZADOS

### AuthService
**Ubicación:** `com.example.demo.auth.AuthService`

**Método:** `login(LoginRequest request): LoginResponse`
- Busca funcionario por correoInstitucional
- Valida contraseña con BCryptPasswordEncoder
- Verifica que isFuncionarioSecretaria sea true
- Genera JWT mediante JwtService
- Devuelve LoginResponse con token y mensaje

**Dependencias:**
- FuncionarioRepository
- PasswordEncoder (BCryptPasswordEncoder)
- JwtService

---

### FuncionarioService
**Ubicación:** `com.example.demo.service.FuncionarioService`

**Métodos:**

| Método | Parámetros | Retorno | Descripción |
|--------|-----------|---------|-------------|
| guardar() | Funcionario | Funcionario | Guarda nuevo funcionario, valida documento y correo únicos |
| listar() | - | List<Funcionario> | Obtiene todos los funcionarios |
| buscarPorId() | Long id | Optional<Funcionario> | Busca funcionario por ID |
| buscarPorDocumento() | String documento | Optional<Funcionario> | Busca por documento |
| actualizar() | Long id, Funcionario | Optional<Funcionario> | Actualiza funcionario existente |
| existePorId() | Long id | boolean | Verifica existencia por ID |
| eliminar() | Long id | void | Elimina funcionario |

**Dependencias:**
- FuncionarioRepository
- PasswordEncoder (BCryptPasswordEncoder)

---

### JwtService
**Ubicación:** `com.example.demo.auth.JwtService`

**Métodos:**

| Método | Descripción |
|--------|-------------|
| generateToken(Funcionario) | Genera JWT con duración 24 horas |
| extractCorreo(String token) | Extrae correo del token |
| extractClaim() | Extrae any claim del token |
| isTokenValid() | Valida token y expiration |
| isTokenExpired() | Verifica si token expiró |

**Claims del Token:**
- `sub`: correoInstitucional
- `id`: Funcionario ID
- `role`: "ADMIN" o "USER"
- `iat`: Issued at timestamp
- `exp`: Expiration timestamp

---

## 🔌 FILTROS DE SEGURIDAD

### JwtAuthenticationFilter
**Ubicación:** `com.example.demo.security.JwtAuthenticationFilter`

Filtro que se ejecuta antes de `UsernamePasswordAuthenticationFilter`.

**Funcionalidad:**
1. Intercepta cada request HTTP
2. Extrae el token del header `Authorization: Bearer <token>`
3. Valida el token con JwtService
4. Establece la autenticación en el contexto de Spring Security
5. Si el token es inválido, permite que el request continúe (será rechazado por el SecurityConfig)

**Configuración en SecurityConfig:**
```java
.addFilterBefore(jwtFilter, UsernamePasswordAuthenticationFilter.class)
```

---

## 📦 DEPENDENCIAS PRINCIPALES

```xml
<!-- Spring Boot Web -->
org.springframework.boot:spring-boot-starter-web:3.5.10

<!-- Spring Security -->
org.springframework.boot:spring-boot-starter-security:3.5.10

<!-- Spring Data JPA -->
org.springframework.boot:spring-boot-starter-data-jpa:3.5.10

<!-- JWT -->
io.jsonwebtoken:jjwt-api:0.11.5
io.jsonwebtoken:jjwt-impl:0.11.5
io.jsonwebtoken:jjwt-jackson:0.11.5

<!-- Swagger/OpenAPI -->
org.springdoc:springdoc-openapi-starter-webmvc-ui:2.8.9

<!-- MySQL -->
com.mysql:mysql-connector-j

<!-- Lombok -->
org.projectlombok:lombok:1.18.32

<!-- Validation -->
org.springframework.boot:spring-boot-starter-validation

<!-- GraphQL -->
org.springframework.boot:spring-boot-starter-graphql
```

---

## 📊 FLUJO DE AUTENTICACIÓN

```
┌─────────────────────────────────────────────────────┐
│ 1. POST /auth/login                                 │
│    Body: { correoInstitucional, password }          │
└──────────────────┬──────────────────────────────────┘
                   │
                   ▼
┌─────────────────────────────────────────────────────┐
│ 2. AuthService.login()                              │
│    - Busca funcionario por correoInstitucional      │
│    - Valida password con BCrypt                     │
│    - Verifica isFuncionarioSecretaria               │
└──────────────────┬──────────────────────────────────┘
                   │
                   ▼
┌─────────────────────────────────────────────────────┐
│ 3. JwtService.generateToken()                       │
│    - Crea JWT firmado con HS256                     │
│    - Claims: sub, id, role, iat, exp                │
│    - Validez: 24 horas                              │
└──────────────────┬──────────────────────────────────┘
                   │
                   ▼
┌─────────────────────────────────────────────────────┐
│ 4. Respuesta 200 OK                                 │
│    { token: "eyJ...", mensaje: "Bienvenido" }       │
└─────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────┐
│ 5. Usar token en requests protegidos                │
│    Header: Authorization: Bearer <token>            │
└──────────────────┬──────────────────────────────────┘
                   │
                   ▼
┌─────────────────────────────────────────────────────┐
│ 6. JwtAuthenticationFilter                          │
│    - Extrae token del header                        │
│    - Valida token y expiration                      │
│    - Establece autenticación en contexto            │
└──────────────────┬──────────────────────────────────┘
                   │
                   ▼
┌─────────────────────────────────────────────────────┐
│ 7. Request procesado por controlador                │
└─────────────────────────────────────────────────────┘
```

---

## 🚀 PASOS PARA USAR LA COLECCIÓN INSOMNIA

### 1. Importar Colección
1. Abre Insomnia
2. Click en "+ Create" → "Import from File"
3. Selecciona `Insomnia_Collection.json`
4. La colección se importará con todas las peticiones

### 2. Configurar Ambiente Local
1. En Insomnia, ve a "Manage Environments"
2. Selecciona "Local"
3. Configura las variables:
   - `base_url`: `http://localhost:8080`
   - `token`: Dejar vacío inicialmente

### 3. Flujo de Pruebas Recomendado

**Paso 1: Crear un funcionario (sin JWT)**
```
POST /api/funcionarios
Body: (ver ejemplos en colección)
Response: 201 Created
```

**Paso 2: Login (sin JWT)**
```
POST /auth/login
Body: {
  "correoInstitucional": "admin@institucion.edu.co",
  "password": "password123"
}
Response: { "token": "...", "mensaje": "Bienvenido" }
```

**Paso 3: Copiar token a ambiente**
```
1. Copia el token de la respuesta
2. Ve a Manage Environments → Local
3. Pega el token en la variable "token"
4. Haz clic en "Done"
```

**Paso 4: Ejecutar peticiones protegidas**
```
GET /api/funcionarios
GET /api/funcionarios/1
GET /api/funcionarios/documento/1234567890
PUT /api/funcionarios/1
DELETE /api/funcionarios/1
```

---

## ⚠️ NOTAS IMPORTANTES

1. **Token Expiration:** El token expira en 24 horas. Después debe hacer login nuevamente.

2. **Password Campo Sensible:** El campo `password` es ignorado en respuestas JSON (@JsonIgnore).

3. **Documento Único:** El documento es único en la base de datos. No se puede crear dos funcionarios con el mismo documento.

4. **Correo Único:** El correoInstitucional es único. No se puede usar dos veces.

5. **Secretaria Requirement:** Solo funcionarios con `isFuncionarioSecretaria=true` pueden hacer login.

6. **CORS Habilitado:** La API está configurada para aceptar requests desde otros orígenes.

7. **Database:** Por defecto usa MySQL en `localhost:3306/funcionarios_db` con usuario `root` y password `root`.

8. **GraphQL:** La API también ofrece GraphQL en `/graphql` y GraphiQL en `/graphiql`.

---

## 📄 PROPIEDADES DE CONFIGURACIÓN

Archivo: `application.properties`

```properties
# Aplicación
spring.application.name=funcionarios-api

# MySQL
spring.datasource.url=jdbc:mysql://localhost:3306/funcionarios_db?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC
spring.datasource.username=root
spring.datasource.password=root
spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver

# JPA/Hibernate
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
spring.jpa.properties.hibernate.format_sql=true

# GraphQL
spring.graphql.graphiql.enabled=true
spring.graphql.graphiql.path=/graphiql
```

---

## 🔍 EJEMPLOS DE CURL

### Login
```bash
curl -X POST http://localhost:8080/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "correoInstitucional": "admin@institucion.edu.co",
    "password": "password123"
  }'
```

### Listar Funcionarios
```bash
curl -X GET http://localhost:8080/api/funcionarios \
  -H "Authorization: Bearer eyJ..."
```

### Crear Funcionario
```bash
curl -X POST http://localhost:8080/api/funcionarios \
  -H "Content-Type: application/json" \
  -d '{
    "primerNombre": "Juan",
    "primerApellido": "Pérez",
    "correoInstitucional": "juan.perez@institucion.edu.co",
    "numeroCelular": "+57 312 1234567",
    "documento": "1234567890",
    "tipoDocumento": "CC",
    "password": "password123"
  }'
```

### Buscar por ID
```bash
curl -X GET http://localhost:8080/api/funcionarios/1 \
  -H "Authorization: Bearer eyJ..."
```

### Actualizar
```bash
curl -X PUT http://localhost:8080/api/funcionarios/1 \
  -H "Authorization: Bearer eyJ..." \
  -H "Content-Type: application/json" \
  -d '{
    "primerNombre": "Juan Carlos",
    "primerApellido": "Rodríguez"
  }'
```

### Eliminar
```bash
curl -X DELETE http://localhost:8080/api/funcionarios/1 \
  -H "Authorization: Bearer eyJ..."
```

---

## 📝 CONCLUSIÓN

Este proyecto implementa una API RESTful segura con:
- ✅ Autenticación JWT
- ✅ Validación de datos con Jakarta Validation
- ✅ Encriptación de contraseñas con BCrypt
- ✅ Control de acceso basado en roles (ADMIN/USER)
- ✅ Documentación automática con Swagger
- ✅ CORS habilitado
- ✅ GraphQL support

La colección de Insomnia proporcionada facilita las pruebas de todos los endpoints sin necesidad de configuración manual adicional.

---

**Análisis generado el:** 02 de Julio de 2026  
**Proyecto:** Demo Spring Boot  
**Versión:** 0.0.1-SNAPSHOT

