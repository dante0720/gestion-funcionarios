# QUICK_START.md — Pasos rápidos

1. Levanta una base de datos MySQL (puede ser local o Docker).
2. Ajusta `application.properties` o exporta variables.
3. Ejecuta:
```powershell
.\mvnw.cmd -DskipTests package
.\mvnw.cmd spring-boot:run
```
4. Crear un usuario (registro público):
```powershell
Invoke-RestMethod -Method Post -Uri http://localhost:8080/api/funcionarios -Body (ConvertTo-Json @{
  primerNombre='Admin'
  primerApellido='Admin'
  correoInstitucional='admin@institucion.edu'
  numeroCelular='3000000000'
  documento='0001'
  tipoDocumento='CC'
  password='adminPass'
}) -ContentType 'application/json'
```
5. Hacer login:
```powershell
$response = Invoke-RestMethod -Method Post -Uri http://localhost:8080/auth/login -Body (ConvertTo-Json @{
  correoInstitucional='admin@institucion.edu'
  password='adminPass'
}) -ContentType 'application/json'
$token = $response.token
```
6. Consumir recurso protegido:
```powershell
Invoke-RestMethod -Method Get -Uri http://localhost:8080/api/funcionarios -Headers @{ Authorization = "Bearer $token" }
```

