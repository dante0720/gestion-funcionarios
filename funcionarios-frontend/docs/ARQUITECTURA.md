# Arquitectura del Frontend

## Visión General

El frontend es una aplicación React + TypeScript que implementa un sistema de gestión de funcionarios con autenticación basada en JWT, rutas protegidas y comunicación HTTP con un backend Node.js/Express.

---

## Stack Tecnológico

```
┌─────────────────────────────────────────┐
│         React 19.2 + TypeScript         │  UI Framework
├─────────────────────────────────────────┤
│    React Router 7.14.1 + ProtectedRoute │  Enrutamiento
├─────────────────────────────────────────┤
│   Axios + JWT en localStorage           │  HTTP + Autenticación
├─────────────────────────────────────────┤
│         Vite 7.3 + ESLint 9             │  Build & Dev
└─────────────────────────────────────────┘
```

---

## Flujo de Navegación

```
┌─────────────────────────────────────────────┐
│          Inicio (localhost:5173)            │
└─────────────────┬───────────────────────────┘
                  │
                  ▼
        ┌─────────────────────┐
        │   LoginPage (/)      │
        │  - Input correo      │
        │  - Input contraseña  │
        │  - Botón "Ingresar"  │
        └────────────┬─────────┘
                     │ handleLogin()
                     │ → authService.login()
                     ▼
        ┌──────────────────────────────────┐
        │  POST /auth/login → Backend      │
        │  Recibe JWT Token                │
        └────────────┬─────────────────────┘
                     │ saveToken()
                     │ navigate("/funcionarios")
                     ▼
        ┌──────────────────────────────────┐
        │  ProtectedRoute (wrapper)        │
        │  - Valida token en localStorage  │
        │  - Si no existe: redirect a /    │
        │  - Si expirado: logout + redirect│
        └────────────┬─────────────────────┘
                     │
                     ▼
        ┌──────────────────────────────────┐
        │  FuncionariosPage (/funcionarios)│
        │  - Listado de funcionarios       │
        │  - Búsqueda y paginación         │
        │  - CRUD (create/read/update/del) │
        │  - Sidebar con rol del usuario   │
        │  - Sección "Mi Perfil" (usuario) │
        └────────────┬─────────────────────┘
                     │
          ┌──────────┴──────────┐
          │                     │
          ▼                     ▼
    Cerrar Sesión          Editar Perfil
    logout() +               (pendiente)
    navigate("/")
```

---

## Flujo de Autenticación

```
┌─────────────────────────────────────────────────────────┐
│                    Fase de Login                        │
├─────────────────────────────────────────────────────────┤
│                                                         │
│  1. Usuario ingresa correo + contraseña en LoginPage   │
│     └─> handleLogin(correo, password)                  │
│                                                         │
│  2. Llamada a authService.login(correo, password)      │
│     └─> POST http://localhost:8080/auth/login          │
│                                                         │
│  3. Backend valida credenciales                        │
│     └─> Responde con JWT { token: "eyJ..." }           │
│                                                         │
│  4. Frontend recibe el token                           │
│     └─> saveToken(token):                              │
│         • localStorage.setItem("token", token)         │
│         • localStorage.setItem("expiresAt", now+24h)   │
│         • localStorage.setItem("correo", correo)       │
│                                                         │
│  5. Navegación a /funcionarios                         │
│     └─> ProtectedRoute valida token                    │
│     └─> Muestra FuncionariosPage                       │
│                                                         │
└─────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────┐
│                  Fase de Peticiones HTTP                │
├─────────────────────────────────────────────────────────┤
│                                                         │
│  Cada petición (GET, POST, PUT, DELETE):              │
│                                                         │
│  1. Cliente inicia petición                            │
│     └─> axios.get/post/put/delete(...)                │
│                                                         │
│  2. REQUEST INTERCEPTOR (axiosConfig):                 │
│     • Obtiene token: getToken()                        │
│     • Valida expiración: isTokenExpired()?             │
│       • Si expirado: logout() + navigate("/")          │
│     • Agrega header: Authorization: Bearer <token>     │
│                                                         │
│  3. Backend recibe petición autenticada                │
│     └─> Verifica JWT                                   │
│     └─> Procesa la petición                            │
│                                                         │
│  4. RESPONSE INTERCEPTOR (axiosConfig):                │
│     • Status 200-299: devuelve respuesta               │
│     • Status 401: logout() + redirect a /              │
│     • Status 403: alert("No tienes permisos")          │
│     • Status 500: alert("Error del servidor")          │
│                                                         │
└─────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────┐
│                   Fase de Logout                        │
├─────────────────────────────────────────────────────────┤
│                                                         │
│  1. Usuario hace click en "Cerrar sesión"              │
│     └─> handleLogout()                                 │
│                                                         │
│  2. Llamada a logout()                                 │
│     └─> localStorage.removeItem("token")               │
│     └─> localStorage.removeItem("expiresAt")           │
│     └─> navigate("/")                                  │
│                                                         │
│  3. Regresa a LoginPage                                │
│                                                         │
└─────────────────────────────────────────────────────────┘
```

---

## Manejo de JWT

### Almacenamiento
```typescript
// En localStorage (después de login)
{
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "expiresAt": "1718524800000",  // Timestamp (24h desde login)
  "correo": "usuario@sena.edu.co"
}
```

### Extracción de Rol
```typescript
// En authService.getUserRole()
const payload = JSON.parse(atob(token.split(".")[1]));
// Decodifica la parte 2 del JWT (payload)
// Extrae: { role: "ADMIN" | "USER", ... }
```

### Ciclo de Vida del Token

```
┌─ Login ─────────────────────────────────────────────┐
│                                                    │
│  Login exitoso                                     │
│  └─> saveToken()                                   │
│      ├─ localStorage.token = "..."                 │
│      └─ localStorage.expiresAt = now + 24h         │
│                                                    │
└───────────────┬────────────────────────────────────┘
                │
                ▼
┌─ Activo ─────────────────────────────────────────────┐
│                                                    │
│  Token en localStorage y vigente                  │
│  └─> Cada petición:                                │
│      ├─ REQUEST: Agrega Authorization header      │
│      └─ RESPONSE: Maneja errores 401/403          │
│                                                    │
└───────────────┬────────────────────────────────────┘
                │
                ▼
┌─ Expiración ──────────────────────────────────────────┐
│                                                    │
│  Date.now() > expiresAt                           │
│  └─> REQUEST interceptor:                          │
│      ├─ isTokenExpired() = true                    │
│      ├─ logout()                                   │
│      └─ navigate("/")                              │
│                                                    │
└────────────────────────────────────────────────────┘
```

---

## Comunicación con Backend

### Arquitectura HTTP

```
Frontend (React)          Backend (Node/Express)
────────────────         ──────────────────────

LoginPage ──────────────> POST /auth/login ─────────────> DB
                         ◄──────────────────── { token }
                         
FuncionariosPage
  ├─────────────────────> GET /api/funcionarios ─────> DB
  │                      ◄──────────────────── []
  │
  ├─────────────────────> POST /api/funcionarios ────> DB
  │                      ◄──────────────────── { id }
  │
  ├─────────────────────> PUT /api/funcionarios/{id} ─> DB
  │                      ◄──────────────────── { }
  │
  └─────────────────────> DELETE /api/funcionarios/{id} -> DB
                         ◄──────────────────── 204
```

### Endpoints Consumidos

| Método | Endpoint | Servicio | Propósito |
|--------|----------|----------|----------|
| POST | `/auth/login` | authService | Autenticación |
| GET | `/api/funcionarios` | funcionarioService | Listar funcionarios |
| POST | `/api/funcionarios` | funcionarioService | Crear funcionario |
| PUT | `/api/funcionarios/{id}` | funcionarioService | Actualizar funcionario |
| DELETE | `/api/funcionarios/{id}` | funcionarioService | Eliminar funcionario |

---

## Arquitectura de Capas

```
┌──────────────────────────────────────────┐
│       Presentación (UI Components)       │  React Components
│  LoginPage, FuncionariosPage,            │
│  FuncionarioForm, ProtectedRoute         │
└────────────┬─────────────────────────────┘
             │
             ▼
┌──────────────────────────────────────────┐
│      Lógica de Negocio (Hooks/State)     │  useState, useEffect
│  Gestión de estado local del componente  │
└────────────┬─────────────────────────────┘
             │
             ▼
┌──────────────────────────────────────────┐
│   Capa de Servicios (HTTP + Auth)        │  Services
│  - authService (login, logout, role)     │
│  - funcionarioService (CRUD)             │
│  - axiosConfig (interceptors)            │
└────────────┬─────────────────────────────┘
             │
             ▼
┌──────────────────────────────────────────┐
│     Capa de Datos (localStorage/HTTP)    │
│  - localStorage (token, correo)          │
│  - Backend HTTP API                      │
└──────────────────────────────────────────┘
```

---

## Componentes Principales

```
App.tsx (Router)
├── LoginPage
│   └── Eye/EyeOff Icons (lucide-react)
│
├── ProtectedRoute (wrapper)
│   └── FuncionariosPage
│       ├── FuncionarioForm (create/edit)
│       ├── Search Input
│       ├── Tabla de funcionarios
│       ├── Paginación
│       └── Sidebar
│           ├── Botones de sección
│           ├── Rol del usuario
│           └── Cerrar sesión
```

---

## Estado Global vs Local

| Nivel | Gestión | Herramienta | Datos Típicos |
|-------|---------|-------------|---------------|
| **Global** | localStorage | Native API | JWT Token, Correo, ExpiresAt |
| **Página** | useState | React Hooks | Lista de funcionarios, búsqueda, paginación |
| **Componente** | useState | React Hooks | Formulario, errores, alertas |

---

## Seguridad

```
┌─ Client-Side ──────────────────────────────┐
│                                           │
│  1. JWT almacenado en localStorage        │
│     ⚠️  Vulnerable a XSS si no se         │
│        desinfecta el HTML                 │
│                                           │
│  2. Interceptor valida expiración local   │
│     ⚠️  Puede desincronizarse del servidor│
│                                           │
│  3. Rol extraído del JWT                  │
│     ⚠️  No es verificado en servidor      │
│                                           │
└─────────────────────────────────────────┘

┌─ Server-Side ──────────────────────────────┐
│                                           │
│  1. JWT verificado en cada petición       │
│  2. Firma JWT validada                    │
│  3. Expiración (`exp` claim) verificada   │
│  4. Rol validado para cada recurso        │
│                                           │
│  ✅ SIEMPRE confiar en el servidor        │
│                                           │
└─────────────────────────────────────────┘
```

---

## Recomendaciones Arquitectónicas

### Mejoras Potenciales

1. **Usar `exp` del JWT en lugar de `expiresAt` local**
   ```typescript
   const payload = JSON.parse(atob(token.split(".")[1]));
   const expiresAt = payload.exp * 1000;  // Convertir a ms
   ```

2. **Implementar contexto de autenticación (Context API)**
   ```typescript
   // En lugar de múltiples llamadas a authService
   const AuthContext = createContext();
   ```

3. **Manejar errores con Redux o Zustand**
   ```typescript
   // Centralizar estado de alertas
   const useAlertStore = create((set) => ({
     alert: null,
     setAlert: (alert) => set({ alert })
   }));
   ```

4. **Implementar refresh tokens**
   ```typescript
   // Si el JWT expira, usar refresh token para obtener uno nuevo
   POST /auth/refresh { refreshToken }
   ```

5. **Usar HTTPS en producción**
   ```typescript
   // localStorage es inseguro; considerar cookies httpOnly
   // Ejemplo: backend establece cookie, frontend no necesita handlear JWT
   ```

---

## Diagrama de Sincronización

```
┌─ Sincronización de Estado ──────────────────┐
│                                            │
│  Component State (useState)                │
│       ▲                                    │
│       │                                    │
│   handleChange()  handleSave()  handleDelete()
│       │              │              │      │
│       └──────────────┼──────────────┘      │
│                      │                     │
│                    Services               │
│                   /  |  \                 │
│                  /   |   \                │
│          authService │ funcionarioService │
│                      │                    │
│              axiosConfig                  │
│              (Interceptors)               │
│                      │                    │
│                      ▼                    │
│              Backend HTTP API             │
│                      │                    │
│                      ▼                    │
│                  Database                 │
│                                           │
└──────────────────────────────────────────┘
```

