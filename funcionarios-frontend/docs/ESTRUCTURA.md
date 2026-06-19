# Estructura del Proyecto

## Árbol Completo

```
funcionarios-frontend/
│
├── docs/                           # 📚 DOCUMENTACIÓN
│   ├── DEPENDENCIAS.md             # Versiones y dependencias
│   ├── INSTALACION.md              # Guía de instalación
│   ├── ARQUITECTURA.md             # Arquitectura del sistema
│   ├── ESTRUCTURA.md               # Este archivo
│   └── GUIA_DESARROLLO.md          # Guía para desarrolladores
│
├── src/                            # 💻 CÓDIGO FUENTE
│   ├── pages/                      # 📄 Páginas (rutas)
│   │   ├── LoginPage.tsx           # Pantalla de login
│   │   └── FuncionariosPage.tsx    # Gestión de funcionarios
│   │
│   ├── components/                 # 🧩 Componentes reutilizables
│   │   ├── FuncionarioForm.tsx     # Formulario crear/editar
│   │   └── ProtectedRoute.tsx      # Wrapper de rutas protegidas
│   │
│   ├── services/                   # 🔗 Servicios HTTP y lógica
│   │   ├── authService.ts          # Autenticación y JWT
│   │   ├── axiosConfig.ts          # Configuración HTTP + interceptores
│   │   └── funcionarioService.ts   # CRUD de funcionarios
│   │
│   ├── types/                      # 📋 Tipos y interfaces TypeScript
│   │   ├── Funcionario.ts          # Tipo del modelo Funcionario
│   │   └── FuncionarioFormData.ts  # Tipo del formulario
│   │
│   ├── assets/                     # 🖼️ Recursos estáticos
│   │   └── react.svg               # Logo React
│   │
│   ├── App.tsx                     # 🎯 Router principal (rutas)
│   ├── main.tsx                    # 🚀 Punto de entrada (montaje)
│   ├── index.css                   # 🎨 Estilos globales
│   └── App.css                     # 🎨 Estilos de App
│
├── public/                         # 📁 Recursos estáticos del servidor
│   ├── img/                        # Imágenes (logo SENA, etc.)
│   └── vite.svg                    # Logo Vite
│
├── .gitignore                      # 🚫 Archivos a ignorar en Git
├── package.json                    # 📦 Dependencias y scripts
├── package-lock.json               # 📌 Versiones exactas (auto-generado)
├── tsconfig.json                   # ⚙️ Configuración de TypeScript
├── tsconfig.app.json               # ⚙️ Config TypeScript para app
├── tsconfig.node.json              # ⚙️ Config TypeScript para build
├── vite.config.ts                  # ⚙️ Configuración de Vite (build)
├── eslint.config.js                # ✅ Configuración de ESLint
├── index.html                      # 📄 HTML principal
└── README.md                       # 📖 Documentación principal
```

---

## Descripción Detallada de Carpetas

### 📚 `/docs` — Documentación
Contiene toda la documentación del proyecto:
- **DEPENDENCIAS.md** — Versiones usadas y recomendadas
- **INSTALACION.md** — Pasos para instalar y configurar
- **ARQUITECTURA.md** — Flujos de autenticación, navegación, HTTP
- **ESTRUCTURA.md** — Este archivo (organización del proyecto)
- **GUIA_DESARROLLO.md** — Convenciones y mejores prácticas

---

### 💻 `/src` — Código Fuente Principal

#### 📄 `/src/pages` — Páginas/Vistas (Componentes de Ruta)
Componentes que representan páginas completas (rutas):

| Archivo | Propósito | Responsabilidad |
|---------|----------|-----------------|
| `LoginPage.tsx` | Pantalla de autenticación | Capturar credenciales, llamar login, redirigir a /funcionarios |
| `FuncionariosPage.tsx` | Panel principal | Listar, buscar, paginar, crear, editar, eliminar funcionarios; mostrar perfil |

**Relación con rutas:**
```typescript
// En App.tsx
<Route path="/" element={<LoginPage />} />
<Route path="/funcionarios" element={<ProtectedRoute><FuncionariosPage /></ProtectedRoute>} />
```

---

#### 🧩 `/src/components` — Componentes Reutilizables
Componentes que se usan en múltiples lugares o encapsulan lógica específica:

| Archivo | Propósito | Props |
|---------|----------|-------|
| `FuncionarioForm.tsx` | Formulario de crear/editar | `onSave`, `funcionarioSeleccionado`, `onCancel` |
| `ProtectedRoute.tsx` | Guard de rutas autenticadas | `children` |

**Patrón:**
- Componentes reutilizables (**pequeños**, **independientes**)
- Pages son composiciones de componentes (**grandes**, **específicas de ruta**)

---

#### 🔗 `/src/services` — Servicios (Lógica de Integración)
Módulos que manejan:
- Comunicación HTTP
- Autenticación
- Manejo de tokens

| Archivo | Propósito |
|---------|----------|
| `authService.ts` | Login, logout, manejo de JWT, extracción de rol |
| `axiosConfig.ts` | Instancia Axios con interceptores (autorización, errores) |
| `funcionarioService.ts` | CRUD de funcionarios (GET, POST, PUT, DELETE) |

**Patrón:** 
- Services son funciones puras o con efectos secundarios controlados
- No renderizan UI
- Retornan Promises o valores

---

#### 📋 `/src/types` — Tipos y Interfaces TypeScript
Define la estructura de datos (modelos):

| Archivo | Contenido |
|---------|----------|
| `Funcionario.ts` | Interface `Funcionario` (id, nombre, documento, correo, etc.) |
| `FuncionarioFormData.ts` | Interface `FuncionarioFormData` (formulario con campos editables) |

**Ventaja:** Tipado estático en toda la app → menos errores en runtime.

---

#### 🖼️ `/src/assets` — Recursos Estáticos
Imágenes, iconos, fuentes usadas en la aplicación:
- `react.svg` — Logo de React (ejemplo)

---

#### 🎯 `App.tsx` — Router Principal
Define las rutas de la aplicación:
```typescript
<BrowserRouter>
  <Routes>
    <Route path="/" element={<LoginPage />} />
    <Route path="/funcionarios" element={<ProtectedRoute><FuncionariosPage /></ProtectedRoute>} />
  </Routes>
</BrowserRouter>
```

---

#### 🚀 `main.tsx` — Punto de Entrada
Monta la app en el DOM:
```typescript
createRoot(document.getElementById('root')!).render(
  <StrictMode>
    <App />
  </StrictMode>
)
```

---

#### 🎨 `index.css` y `App.css` — Estilos
- **index.css** — Estilos globales (tipografía, colores, resets)
- **App.css** — Estilos específicos de componentes

---

### 📁 `/public` — Recursos Estáticos del Servidor
Archivos que se copian como-están a `dist/` en producción:
- Logo SENA, favicon, imágenes
- Accesibles en la URL `/img/logo.png` → ruta relativa a `/`

---

### ⚙️ Archivos de Configuración en Raíz

| Archivo | Propósito |
|---------|----------|
| `package.json` | Dependencias, versiones, scripts (dev, build, lint, preview) |
| `package-lock.json` | Versiones exactas instaladas (auto-generado, debe commitearse) |
| `tsconfig.json` | Configuración base de TypeScript |
| `tsconfig.app.json` | Config específica para el código de app |
| `tsconfig.node.json` | Config específica para archivos de build (Vite) |
| `vite.config.ts` | Configuración de build (bundler, dev server, plugins) |
| `eslint.config.js` | Reglas de linting (estilo de código) |
| `index.html` | HTML principal (template) |
| `.gitignore` | Archivos a ignorar en Git (node_modules, dist, .env, etc.) |

---

## Flujo de Datos

```
┌─ Login ────────────────────────────────┐
│                                       │
│  LoginPage (state + UI)                │
│    ├─ correo (input)                  │
│    ├─ password (input)                │
│    └─ onClick: handleLogin()          │
│           ▼                            │
│    authService.login()                │
│           ▼                            │
│    axiosConfig.post(/auth/login)      │
│           ▼                            │
│    localStorage: token + expiresAt    │
│           ▼                            │
│    navigate(/funcionarios)            │
│                                       │
└───────────────────────────────────────┘

┌─ Listar Funcionarios ──────────────────┐
│                                       │
│  FuncionariosPage (state)             │
│    ├─ funcionarios[] (state)          │
│    └─ useEffect: cargarFuncionarios() │
│           ▼                            │
│    funcionarioService.getFuncionarios()
│           ▼                            │
│    axiosConfig.get(/api/funcionarios) │
│      + Authorization Bearer token    │
│           ▼                            │
│    setFuncionarios(data)              │
│           ▼                            │
│    Render tabla con data              │
│                                       │
└───────────────────────────────────────┘
```

---

## Dependencias Entre Módulos

```
pages/LoginPage.tsx
  └─> services/authService.ts
      └─> localStorage (nativo)

pages/FuncionariosPage.tsx
  ├─> components/FuncionarioForm.tsx
  │   └─> types/FuncionarioFormData.ts
  ├─> types/Funcionario.ts
  ├─> services/funcionarioService.ts
  │   └─> services/axiosConfig.ts
  │       └─> services/authService.ts
  └─> lucide-react (iconos)

components/ProtectedRoute.tsx
  └─> services/authService.ts

App.tsx
  ├─> pages/LoginPage.tsx
  ├─> pages/FuncionariosPage.tsx
  └─> components/ProtectedRoute.tsx

main.tsx
  └─> App.tsx
```

---

## Ciclo de Vida de una Petición CRUD

### Crear Funcionario (POST)

```
1. FuncionariosPage: click "Guardar"
2. handleSave(funcionario) llamado
3. funcionarioService.createFuncionario(data)
4. axiosConfig interceptor:
   - Obtiene token
   - Valida expiración
   - Agrega Authorization header
5. Petición HTTP: POST /api/funcionarios
6. Backend valida y crea
7. Respuesta 201 + { id, ... }
8. setFuncionarios([...prev, nuevo])
9. setAlerta({ tipo: "success", mensaje: "..." })
10. Render actualiza tabla
```

### Actualizar Funcionario (PUT)

```
Similar a POST pero:
- Endpoint: PUT /api/funcionarios/{id}
- Condición: if (funcionarioSeleccionado)
- Actualiza fila existente en tabla
```

### Eliminar Funcionario (DELETE)

```
1. Click botón Eliminar
2. window.confirm("¿Seguro?")
3. Si confirma:
   funcionarioService.deleteFuncionario(id)
4. axiosConfig interceptor (igual)
5. Petición: DELETE /api/funcionarios/{id}
6. Backend elimina
7. Respuesta 204 (sin contenido)
8. setFuncionarios(prev => prev.filter(f => f.id !== id))
9. Tabla se actualiza
```

---

## Patrones de Desarrollo

### 1. **Componentes Controlados (Controlled Components)**
```typescript
// Input controlado por estado
<input value={form.nombre} onChange={handleChange} />
```

### 2. **Hooks Personalizados** (No implementados, pero recomendados)
```typescript
// Extractar lógica reutilizable
const useAuth = () => { ... }
const useFuncionarios = () => { ... }
```

### 3. **Servicio de Errores Centralizado** (Interceptores)
```typescript
// axiosConfig maneja todos los errores en un solo lugar
// Evita duplicación en cada componente
```

### 4. **Rutas Protegidas (ProtectedRoute)**
```typescript
// Guard de autenticación
// Redirige a / si no hay token
```

---

## Escalabilidad Futura

Para escalar este proyecto:

1. **Estado Global:**
   - Migrar a Redux o Zustand para estado compartido
   - Alternativa: Context API + custom hooks

2. **Componentes:**
   - Separar en carpetas por feature: `src/features/auth/`, `src/features/funcionarios/`

3. **Testing:**
   - Agregar Jest + React Testing Library
   - Tests unitarios, integración, E2E

4. **Build Optimization:**
   - Code splitting por rutas
   - Lazy loading de componentes

5. **Deployment:**
   - CI/CD (GitHub Actions, GitLab CI)
   - Deploy a vercel/netlify/AWS S3

