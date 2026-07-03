Sistema de Gestión de Funcionarios
Tecnologías:
•	Frontend: React + TypeScript + Vite 
•	Backend: Spring Boot + Java 17 
•	Base de Datos: MySQL 
•	Autenticación: JWT + Spring Security 
•	API: REST + GraphQL 
•	Documentación: Swagger / OpenAPI 
________________________________________
1. INTRODUCCIÓN
Descripción General
El Sistema de Gestión de Funcionarios es una aplicación web desarrollada bajo una arquitectura cliente-servidor compuesta por un frontend en React y un backend en Spring Boot.
El sistema permite:
•	Registro de funcionarios. 
•	Autenticación mediante JWT. 
•	Consulta de funcionarios. 
•	Actualización de información. 
•	Eliminación de registros. 
•	Consumo de información mediante REST y GraphQL. 
•	Documentación interactiva mediante Swagger. 










2. ARQUITECTURA C4
________________________________________
2.1 Diagrama de Contexto (Nivel 1)
________________________________________
Objetivo
Mostrar quién utiliza el sistema y qué sistemas externos intervienen.
	
 
Explicación
Actor Principal
Administrador
Usuario autorizado para:
•	Iniciar sesión. 
•	Consultar funcionarios. 
•	Crear funcionarios. 
•	Editar funcionarios. 
•	Eliminar funcionarios. 
________________________________________
Sistema de Gestión de Funcionarios
Permite:
•	Administración de funcionarios. 
•	Autenticación JWT. 
•	Exposición de APIs REST y GraphQL. 
________________________________________
MySQL
Almacena:
•	Funcionarios. 
•	Credenciales. 
•	Datos administrativos. 
________________________________________
Swagger
Permite:
•	Consultar documentación. 
•	Probar endpoints. 



________________________________________
2.2 Diagrama de Contenedores (Nivel 2)
________________________________________
Objetivo
Mostrar la arquitectura tecnológica completa.
 

Explicación
Frontend
Tecnologías:
•	React 
•	TypeScript 
•	Vite 
•	Axios 
•	React Router 
Funciones:
•	Login 
•	Gestión de funcionarios 
•	Rutas protegidas 
•	Manejo de JWT 
________________________________________
Backend
Tecnologías:
•	Spring Boot 
•	Spring Security 
•	Spring Data JPA 
•	GraphQL 
•	JWT 
Funciones:
•	Reglas de negocio 
•	Validación 
•	Persistencia 
________________________________________
JWT
Gestiona:
•	Login 
•	Generación de token 
•	Validación 
•	Expiración 
________________________________________
REST API
Endpoints:
/auth/login
/api/funcionarios
________________________________________
GraphQL
Endpoint:
/graphql
Consultas:
•	funcionarios 
•	funcionarioPorId 
•	funcionarioPorDocumento 
Mutaciones:
•	crearFuncionario 
•	actualizarFuncionario 
•	eliminarFuncionario 
________________________________________
MySQL
Base de datos principal.
________________________________________
Swagger
Documentación interactiva.


________________________________________
2.3 Diagrama de Componentes Backend (Nivel 3)________________________________________
Objetivo
Mostrar los componentes internos del backend.

 

Explicación
AuthController
Responsable de:
POST /auth/login
Recibe credenciales y delega al servicio.
________________________________________
AuthService
Valida:
•	Usuario 
•	Contraseña 
•	Rol 
Genera JWT.
________________________________________
JwtService
Funciones:
•	Generar token. 
•	Validar token. 
•	Extraer claims. 
•	Verificar expiración. 
________________________________________
JwtAuthenticationFilter
Intercepta solicitudes.
Valida:
Authorization: Bearer <token>
Establece:
SecurityContextHolder
________________________________________
SecurityConfig
Configura:
•	JWT 
•	CORS 
•	CSRF 
•	Swagger 
•	Endpoints públicos 
________________________________________
FuncionarioController
Controlador REST.
Gestiona:
GET
POST
PUT
DELETE
________________________________________
FuncionarioGraphQLController
Gestiona:
Query
Mutation
________________________________________
FuncionarioService
Contiene:
•	Reglas de negocio 
•	Validaciones 
•	Actualizaciones 
________________________________________
FuncionarioRepository
Acceso a datos mediante:
JpaRepository
________________________________________
MySQL
Persistencia final.



2.4 Diagrama de Componentes Frontend
________________________________________
 

Explicación
LoginPage
Pantalla de autenticación.
________________________________________
FuncionariosPage
Pantalla principal del sistema.
Permite:
•	Crear. 
•	Consultar. 
•	Editar. 
•	Eliminar. 
________________________________________
FuncionarioForm
Formulario reutilizable.
________________________________________
ProtectedRoute
Protección de rutas privadas.
________________________________________
AxiosConfig
Configura:
•	URL base. 
•	Interceptores. 
•	JWT. 
________________________________________
2.5 Diagrama de Flujo de Autenticación JWT
Objetivo
Representar el proceso completo de autenticación y autorización implementado en la API de Gestión de Funcionarios, desde el inicio de sesión del usuario hasta el acceso a los recursos protegidos mediante JSON Web Tokens (JWT).
________________________________________
Descripción General
El sistema implementa un mecanismo de autenticación basado en JWT (JSON Web Token), que permite validar usuarios sin mantener sesiones en el servidor.
El flujo consiste en:
1.	El usuario envía sus credenciales. 
2.	El backend valida usuario y contraseña. 
3.	Se genera un token JWT firmado. 
4.	El cliente almacena el token. 
5.	El cliente envía el token en cada solicitud protegida. 
6.	El backend valida el token mediante un filtro de seguridad. 
7.	Si el token es válido, permite el acceso al recurso solicitado. 
________________________________________
 
Explicación Paso a Paso
1. Inicio de Sesión
El usuario ingresa:
•	Correo institucional 
•	Contraseña 
Desde el Frontend React.
Ejemplo:
{
  "correoInstitucional": "admin@institucion.edu",
  "password": "123456"
}
________________________________________
2. Validación de Credenciales
El endpoint:
POST /auth/login
es recibido por:
AuthController
que delega la autenticación a:
AuthService
________________________________________
3. Verificación del Usuario
AuthService realiza:
Búsqueda del usuario
findByCorreoInstitucional()
Validación de contraseña
passwordEncoder.matches()
utilizando BCrypt.
Validación de permisos
isFuncionarioSecretaria == true
Solo los funcionarios de secretaría pueden autenticarse.
________________________________________
4. Generación del JWT
Una vez validado el usuario:
jwtService.generateToken(funcionario)
genera un token con:
Claim	Descripción
sub	Correo institucional
id	Identificador del funcionario
role	ADMIN o USER
iat	Fecha de emisión
exp	Fecha de expiración
________________________________________
5. Almacenamiento del Token
El Frontend recibe:
{
  "token": "eyJhbGc...",
  "mensaje": "Bienvenido al sistema"
}
y lo almacena en:
localStorage
________________________________________
6. Acceso a Recursos Protegidos
Cuando el usuario consulta información:
GET /api/funcionarios
el Frontend envía:
Authorization: Bearer eyJhbGc...
________________________________________
7. Intervención del JwtAuthenticationFilter
El filtro:
JwtAuthenticationFilter
realiza:
Lectura del Header
Authorization
Extracción del Token
Bearer <token>
Validación
•	Firma digital 
•	Expiración 
•	Usuario existente 
________________________________________
8. Creación del SecurityContext
Si el token es válido:
SecurityContextHolder
almacena la autenticación actual.
Esto permite que Spring Security considere la solicitud como autenticada.
________________________________________
9. Autorización
SecurityConfig verifica:
.anyRequest().authenticated()
Si existe autenticación:
✅ Permite acceso
Si no existe:
❌ 403 Forbidden
________________________________________
10. Respuesta Final
El controlador correspondiente ejecuta la operación solicitada y devuelve:
200 OK
junto con los datos requeridos.
________________________________________
Componentes Involucrados
Componente	Responsabilidad
Frontend React	Captura credenciales y almacena JWT
AuthController	Punto de entrada del login
AuthService	Valida usuario y contraseña
JwtService	Genera y valida JWT
JwtAuthenticationFilter	Intercepta solicitudes protegidas
SecurityConfig	Define reglas de acceso
FuncionarioController	Ejecuta la lógica de negocio
MySQL	Almacena usuarios y funcionarios
________________________________________
Beneficios de la Implementación
Seguridad
•	Contraseñas protegidas mediante BCrypt. 
•	Tokens firmados con HS256. 
•	Verificación de integridad mediante firma digital. 
Escalabilidad
•	Arquitectura Stateless. 
•	No requiere sesiones en servidor. 
Rendimiento
•	Menor consumo de memoria. 
•	Fácil integración con aplicaciones web y móviles. 
Compatibilidad
•	Compatible con React. 
•	Compatible con aplicaciones móviles. 
•	Compatible con microservicios. 
________________________________________
Conclusión
La autenticación implementada utiliza un modelo moderno basado en JWT y Spring Security, garantizando una comunicación segura entre el Frontend React y el Backend Spring Boot. El uso de tokens firmados, validación mediante filtros y almacenamiento Stateless proporciona una solución escalable, segura y adecuada para aplicaciones empresariales modernas.
2.6 Diagrama Frontend + Backend Completo
Objetivo
Mostrar toda la arquitectura del proyecto.
 
3. ESTRUCTURA DEL PROYECTO
________________________________________
3.1 Backend
src/main/java/com/example/demo
│
├── auth
├── config
├── controller
├── exception
├── model
├── repository
├── security
├── service
│
└── DemoApplication.java
________________________________________
auth
Contiene:
•	AuthController 
•	AuthService 
•	JwtService 
•	LoginRequest 
•	LoginResponse 
Responsable de la autenticación.
________________________________________
config
Configuraciones globales:
•	SecurityConfig 
•	CorsConfig 
•	OpenApiConfig 
________________________________________
controller
Controladores REST y GraphQL.
•	FuncionarioController 
•	FuncionarioGraphQLController 
________________________________________
exception
Manejo centralizado de excepciones.
•	GlobalExceptionHandler 
________________________________________
model
Entidades JPA.
•	Funcionario 
________________________________________
repository
Acceso a datos.
•	FuncionarioRepository 
________________________________________
security
Filtros de seguridad.
•	JwtAuthenticationFilter 
________________________________________
service
Lógica de negocio.
•	FuncionarioService 
________________________________________
3.2 Recursos Backend
src/main/resources
│
├── application.properties
└── graphql
    └── funcionarios.graphqls
________________________________________
application.properties
Configuraciones:
•	Base de datos. 
•	JPA. 
•	GraphQL. 
•	Swagger. 
________________________________________
funcionarios.graphqls
Define:
•	Queries. 
•	Mutations. 
•	Types. 
________________________________________
3.3 Frontend
src
│
├── assets
├── components
├── pages
├── services
├── types
│
├── App.tsx
└── main.tsx
________________________________________
assets
Imágenes e íconos.
________________________________________
components
Componentes reutilizables.
•	FuncionarioForm 
•	ProtectedRoute 
________________________________________
pages
Pantallas principales.
•	LoginPage 
•	FuncionariosPage 
________________________________________
services
Comunicación con backend.
•	authService 
•	funcionarioService 
•	axiosConfig 
________________________________________
types
Interfaces TypeScript.






4. INSTALACIÓN Y EJECUCIÓN
________________________________________
4.1 Requisitos
Backend:
•	Java 17 
•	Maven 
•	MySQL 
Frontend:
•	Node.js 
•	npm 
________________________________________
4.2 Configuración Base de Datos
Crear:
CREATE DATABASE funcionarios_db;
________________________________________
Configurar:
spring.datasource.url=jdbc:mysql://localhost:3306/funcionarios_db
spring.datasource.username=root
spring.datasource.password=root

spring.jpa.hibernate.ddl-auto=update
________________________________________
4.3 Ejecutar Backend
Compilar:
./mvnw.cmd -DskipTests package
Ejecutar:
./mvnw.cmd spring-boot:run
O:
java -jar target/demo-0.0.1-SNAPSHOT.jar
Backend:
http://localhost:8080
________________________________________
4.4 Ejecutar Frontend
Instalar dependencias:
npm install
Ejecutar:
npm run dev
Frontend:
http://localhost:5173
________________________________________
5. AUTENTICACIÓN Y SEGURIDAD
________________________________________
Tecnologías
•	Spring Security 
•	JWT 
•	BCrypt 
________________________________________
Flujo
1.	Usuario inicia sesión. 
2.	Backend valida credenciales. 
3.	Se genera JWT. 
4.	Frontend almacena token. 
5.	Todas las solicitudes protegidas incluyen: 
Authorization: Bearer <token>
________________________________________
Roles
ADMIN
isFuncionarioSecretaria = true
Puede iniciar sesión.
________________________________________
USER
isFuncionarioSecretaria = false
No puede iniciar sesión.
________________________________________
6. API REST
Método	Endpoint	JWT
POST	/auth/login	❌
POST	/api/funcionarios	❌
GET	/api/funcionarios	✅
GET	/api/funcionarios/{id}	✅
GET	/api/funcionarios/documento/{documento}	✅
PUT	/api/funcionarios/{id}	✅
DELETE	/api/funcionarios/{id}	✅
________________________________________
7. GRAPHQL
________________________________________
Queries
query {
  funcionarios {
    id
    primerNombre
  }
}
________________________________________
query {
  funcionarioPorId(id: 1) {
    id
    primerNombre
  }
}
________________________________________
Mutations
mutation {
  crearFuncionario(
    primerNombre: "Luis"
    primerApellido: "Martinez"
    correoInstitucional: "luis@institucion.edu"
    numeroCelular: "3001234567"
    documento: "123456"
    tipoDocumento: "CC"
  ) {
    id
  }
}
________________________________________
8. DOCUMENTACIÓN SWAGGER
________________________________________
Swagger UI
Acceso:
http://localhost:8080/swagger-ui.html
________________________________________
OpenAPI JSON
http://localhost:8080/v3/api-docs
________________________________________
Uso
1.	Iniciar backend. 
2.	Abrir Swagger UI. 
3.	Explorar endpoints. 
4.	Realizar pruebas directamente desde la interfaz. 
5.	Utilizar el botón Authorize para ingresar el JWT. 
________________________________________
9. OBSERVACIONES Y MEJORAS FUTURAS
Seguridad
•	Mover SECRET_KEY a variables de entorno. 
•	Implementar Refresh Token. 
•	Implementar RBAC real con hasRole(). 
GraphQL
•	Agregar soporte para password. 
•	Aplicar validaciones equivalentes a REST. 
Calidad
•	Añadir pruebas unitarias. 
•	Añadir pruebas de integración. 
•	Homogeneizar respuestas HTTP. 
________________________________________
10. CONCLUSIÓN
El sistema implementa una arquitectura moderna basada en React, Spring Boot, JWT, REST y GraphQL, proporcionando una solución segura y escalable para la gestión de funcionarios. La autenticación basada en JWT, el uso de Swagger para documentación y la integración de GraphQL permiten una plataforma preparada para futuras ampliaciones y despliegues en entornos productivos.

