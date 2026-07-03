# SECURITY.md — Consideraciones de seguridad

## JWT
- Clave secreta actual en `JwtService` (constante `SECRET_KEY`) debe moverse a una variable de entorno (`JWT_SECRET`) o a un vault.
- Algoritmo: HS256 (HMAC SHA-256).
- Expiración: 24 horas (configurable).

## Contraseñas
- BCrypt (definido en `SecurityConfig`) para encriptar passwords.
- Nunca almacenar passwords planos.

## Autorización / Roles
- El sistema define conceptualmente dos roles:
  - `ADMIN` (cuando `isFuncionarioSecretaria == true`)
  - `USER` (cuando `isFuncionarioSecretaria == false`)
- Actualmente las rutas protegidas permiten "cualquier usuario autenticado". Se recomienda:
  - Añadir `GrantedAuthority` en el `AuthenticationToken`.
  - Configurar `SecurityConfig` con `.hasRole("ADMIN")` para los endpoints que requieran permisos administrativos.

## Hardening y producción
- Habilitar HTTPS en front/proxy.
- Rotar `JWT_SECRET` periódicamente.
- Habilitar logging de seguridad y alertas sobre tokens expirados o uso anómalo.
- Evitar `spring.jpa.hibernate.ddl-auto=update` en producción; usar migraciones (Flyway/Liquibase).

## Recomendaciones inmediatas
- Mover `SECRET_KEY` fuera del código.
- Añadir refresh tokens si se necesita sesionamiento largo.
- Controlar creación de usuarios: si no se desea registro público, proteger `POST /api/funcionarios`.

