# VERSIONS.md — Versiones usadas y recomendaciones

## Versiones actualmente en el proyecto (según `pom.xml` y archivos):
- Spring Boot: 3.5.10
- Java: 17
- jjwt: 0.11.5
- Lombok: 1.18.32
- SpringDoc OpenAPI: 2.8.9
- MySQL Connector/J: la versión es la que provee Maven (configurable)

## Recomendado para desarrollo y producción:
- Java: 17 (LTS) — ver AdoptOpenJDK / Temurin builds
- Maven: 3.6+ (recomendado 3.8+)
- MySQL: 8.0.x
- Spring Boot: mantener la versión del `pom.xml` salvo actualizaciones planificadas
- Dependencias de seguridad (jjwt, spring-security): mantenerse actualizadas a parches de seguridad

## Notas de compatibilidad:
- Spring Boot 3.x requiere Java 17+ y Jakarta EE 9 namespaces (jakarta.*).
- Verificar compatibilidad de drivers y librerías si se actualiza Spring Boot.

