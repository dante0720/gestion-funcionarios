# TROUBLESHOOTING.md — Problemas comunes y soluciones

1. Error de conexión a BD:
   - Verifica `spring.datasource.url`, usuario y contraseña.
   - Si usas Docker, asegúrate que el contenedor exponga el puerto y esté listo.
   - Revisa logs de arranque para mensajes JDBC.

2. Dependencias Maven tardan en descargar:
   - Comprueba conexión a Internet.
   - Ejecuta `.\mvnw.cmd -U clean package` para forzar actualización de repositorios.

3. Error al obtener token en login:
   - Verifica que el usuario exista y que la contraseña esté encriptada con BCrypt.
   - Recuerda que `AuthService` solo permite login si `isFuncionarioSecretaria == true`.

4. GraphiQL no abre o devuelve 401/403:
   - `SecurityConfig` no permite `/graphiql` explicitamente; necesitarás token para acceder si está protegido.
   - Para debug en local, considera temporalmente permitir `/graphiql` en `SecurityConfig` (solo dev).

5. Token inválido / firma inválida:
   - Verifica que el token se envíe con el prefijo `Bearer `.
   - Si cambias `SECRET_KEY`, todos los tokens previos dejarán de ser válidos.

6. Validaciones no aplicadas en GraphQL:
   - Mutations GraphQL no usan `@Valid`. Valida en `FuncionarioService` o adapta resolvers.

## Logs y diagnóstico
- Revisa la consola donde corre Spring Boot (maven/IDE) para stack traces.
- Habilita `spring.jpa.show-sql=true` para ver consultas SQL.

