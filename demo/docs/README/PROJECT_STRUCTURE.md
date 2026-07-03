# PROJECT_STRUCTURE.md — Estructura relevante del proyecto

## Estructura principal (paths relevantes):

/src/main/java/com/example/demo
- DemoApplication.java
- auth/
  - AuthController.java
  - AuthService.java
  - JwtService.java
  - LoginRequest.java
  - LoginResponse.java
- controller/
  - FuncionarioController.java   ← REST controller
  - FuncionarioGraphQLController.java ← GraphQL controller
- config/
  - SecurityConfig.java
  - CorsConfig.java
  - OpenApiConfig.java
- dto/
  - FuncionarioDTO.java
- exception/
  - GlobalExceptionHandler.java
- model/
  - Funcionario.java
- repository/
  - FuncionarioRepository.java
- security/
  - JwtAuthenticationFilter.java
- service/
  - FuncionarioService.java

/src/main/resources
- application.properties
- graphql/funcionarios.graphqls

/pom.xml
/target/ (artefactos build)

