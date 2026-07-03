# BUILD.md — Cómo compilar y ejecutar el proyecto

## Requisitos previos
- Java 17 JDK instalado (recomendado: Temurin / AdoptOpenJDK)
- Maven (opcional si usas el wrapper incluido)
- MySQL 8.x (o compatible) — o usar Docker
- Internet para descargar dependencias Maven la primera vez

## Comandos (Windows PowerShell)

Compilar (sin tests):
```powershell
.\mvnw.cmd -DskipTests package
```

Ejecutar en modo desarrollo (desde el proyecto):
```powershell
.\mvnw.cmd spring-boot:run
```

Ejecutar jar:
```powershell
java -jar .\target\demo-0.0.1-SNAPSHOT.jar
```

### Docker (opcional) — levantar MySQL rápidamente:
```powershell
docker run --name funcionarios-db -e MYSQL_ROOT_PASSWORD=root -e MYSQL_DATABASE=funcionarios_db -p 3306:3306 -d mysql:8
```

## Endpoints útiles
- REST base: `http://localhost:8080/api/funcionarios`
- Login: `http://localhost:8080/auth/login`
- Swagger UI: `http://localhost:8080/swagger-ui.html`
- OpenAPI JSON: `http://localhost:8080/v3/api-docs`
- GraphQL: `http://localhost:8080/graphql`
- GraphiQL (UI): `http://localhost:8080/graphiql` (según configuración de seguridad puede requerir auth)

## Notas
- La primera ejecución descargará dependencias Maven.
- Si usas otro puerto o credenciales para la base de datos, actualiza `src/main/resources/application.properties`.

