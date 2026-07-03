# ENVIRONMENT.md — Variables y configuración del entorno

Archivo clave: `src/main/resources/application.properties`

## Valores por defecto importantes:
- `spring.datasource.url=jdbc:mysql://localhost:3306/funcionarios_db?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC`
- `spring.datasource.username=root`
- `spring.datasource.password=root`
- `spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver`
- `spring.jpa.hibernate.ddl-auto=update`
- `spring.jpa.show-sql=true`
- `spring.graphql.graphiql.enabled=true`
- `spring.graphql.graphiql.path=/graphiql`

## Variables de entorno recomendadas (no en properties por seguridad):
- `DB_URL`, `DB_USER`, `DB_PASSWORD` — reemplazar los valores en production.
- `JWT_SECRET` — reemplazar la clave fija (ver `SECURITY.md`).
- `SPRING_PROFILES_ACTIVE=prod|dev` — perfilar config.

### Ejemplo usando variables de entorno con Maven:
```powershell
$env:SPRING_DATASOURCE_URL="jdbc:mysql://host:3306/funcionarios_db"
$env:SPRING_DATASOURCE_USERNAME="user"
$env:SPRING_DATASOURCE_PASSWORD="pass"
.\mvnw.cmd spring-boot:run
```

## Recomendaciones:
- No almacenar secrets en el repositorio.
- Usar vault/secret manager o variables de entorno en CI/CD.

