# Funcionarios API — Backend (Spring Boot)

## Resumen
Proyecto backend en Spring Boot que gestiona recursos "Funcionario" con soporte REST y GraphQL. Soporta autenticación basada en JWT, encriptación de contraseñas con BCrypt, persistencia con Spring Data JPA (MySQL), y documentación con OpenAPI/Swagger.

### Estructura principal (paquetes relevantes)
- `com.example.demo.controller` — controladores REST y GraphQL (`FuncionarioController`, `FuncionarioGraphQLController`)
- `com.example.demo.auth` — login y JWT (`AuthController`, `AuthService`, `JwtService`, DTOs de login)
- `com.example.demo.service` — lógica de negocio (`FuncionarioService`)
- `com.example.demo.repository` — JPA repositories (`FuncionarioRepository`)
- `com.example.demo.model` — entidades JPA (`Funcionario`)
- `com.example.demo.config` — configuración (`SecurityConfig`, `CorsConfig`, `OpenApiConfig`)
- `com.example.demo.security` — filtro JWT (`JwtAuthenticationFilter`)
- `src/main/resources/graphql/funcionarios.graphqls` — esquema GraphQL

## Dónde empezar
- Ver `QUICK_START.md` para pasos rápidos de arranque.
- Ver `BUILD.md` para instrucciones de build y ejecución.
- Ver `ENVIRONMENT.md` para variables y configuración de base de datos.

