# DEPENDENCIES.md — Dependencias clave y su propósito

Dependencias principales (extraídas de `pom.xml`):
- `spring-boot-starter-web` — Soporte REST y servidor embebido (Tomcat).
- `spring-boot-starter-data-jpa` — Integración con JPA/Hibernate.
- `spring-boot-starter-graphql` — Soporte GraphQL (Spring for GraphQL).
- `spring-boot-starter-security` — Seguridad (filtros, configuración).
- `springdoc-openapi-starter-webmvc-ui` (v2.8.9) — Swagger UI / OpenAPI.
- `io.jsonwebtoken:jjwt-api`, `jjwt-impl`, `jjwt-jackson` (v0.11.5) — Creación y parseo de JWT.
- `mysql-connector-j` — Driver JDBC para MySQL.
- `spring-boot-starter-validation` — Validaciones con Jakarta Validation.
- `lombok` (1.18.32) — Reducción de boilerplate (getters/setters).
- `spring-boot-starter-test` — Testing (JUnit, Mockito, Spring Test).

## Por qué se usan
- Se eligieron librerías estándar de Spring para compatibilidad y mantenimiento.
- JJWT es una librería madura para JWT.
- SpringDoc ofrece generación automática de OpenAPI y una UI usable.

    