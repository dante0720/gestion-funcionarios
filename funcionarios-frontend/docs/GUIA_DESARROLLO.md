# Guía de Desarrollo

## Convenciones de Código

### Nomenclatura

#### Componentes
```typescript
// ✅ CORRECTO: PascalCase para componentes
function LoginPage() { ... }
export default LoginPage;

// ❌ INCORRECTO: camelCase
function loginPage() { ... }
```

#### Funciones Regulares
```typescript
// ✅ CORRECTO: camelCase
const handleLogin = () => { ... }
const getUserRole = () => { ... }

// ❌ INCORRECTO: PascalCase
const HandleLogin = () => { ... }
```

#### Constantes
```typescript
// ✅ CORRECTO: UPPER_SNAKE_CASE
const API_URL = "http://localhost:8080";
const ITEMS_POR_PAGINA = 5;

// ❌ INCORRECTO: camelCase
const apiUrl = "http://localhost:8080";
```

#### Variables
```typescript
// ✅ CORRECTO: camelCase
const funcionarios = [];
const isAuthenticated = true;

// ❌ INCORRECTO: snake_case
const funcionarios_list = [];
```

---

### Estructura de Componentes React

```typescript
import { useState, useEffect } from "react";
import type { Funcionario } from "../types/Funcionario";  // Tipos arriba
import { getFuncionarios } from "../services/funcionarioService";  // Servicios después

// Interface de Props
interface Props {
  title: string;
  onSave?: (data: Funcionario) => void;
}

// Componente
const MyComponent = ({ title, onSave }: Props) => {
  // 1. Estado (useState)
  const [loading, setLoading] = useState(false);
  
  // 2. Efectos (useEffect)
  useEffect(() => {
    loadData();
  }, []);
  
  // 3. Funciones/manejadores
  const loadData = async () => {
    setLoading(true);
    try {
      const data = await getFuncionarios();
      // procesar data
    } catch (error) {
      console.error(error);
    } finally {
      setLoading(false);
    }
  };
  
  // 4. Render
  return (
    <div>
      <h1>{title}</h1>
      {loading && <p>Cargando...</p>}
    </div>
  );
};

export default MyComponent;
```

---

### Manejo de Tipos TypeScript

#### Interfaces vs Types
```typescript
// ✅ USAR: Interface para propiedades de objetos
interface Funcionario {
  id: number;
  nombre: string;
}

// ✅ USAR: Type para uniones o tipos complejos
type Role = "ADMIN" | "USER";
type AlertType = "success" | "error";

// ❌ EVITAR: Mezclar sin razón
type Funcionario = {
  id: number;
};
```

#### Tipos en Props
```typescript
// ✅ CORRECTO
interface ButtonProps {
  onClick: () => void;
  disabled?: boolean;  // Opcional
  className?: string;
}

function Button({ onClick, disabled, className }: ButtonProps) {
  return <button onClick={onClick} disabled={disabled} className={className} />;
}

// ❌ INCORRECTO
function Button({ onClick, disabled = false }: any) {
  return <button onClick={onClick} disabled={disabled} />;
}
```

---

## Mejores Prácticas

### 1. Manejo de Errores

```typescript
// ✅ CORRECTO: Manejo explícito
try {
  const data = await login(correo, password);
  saveToken(data.token);
  navigate("/funcionarios");
} catch (error: any) {
  const mensaje = error.response?.data?.message || "Error desconocido";
  setError(mensaje);
}

// ❌ INCORRECTO: Sin manejo
const data = await login(correo, password);  // ¿Y si falla?
```

### 2. Peticiones HTTP

```typescript
// ✅ CORRECTO: Usar servicios centralizados
import { getFuncionarios } from "../services/funcionarioService";

useEffect(() => {
  getFuncionarios().then(setData).catch(handleError);
}, []);

// ❌ INCORRECTO: Peticiones directas en componentes
useEffect(() => {
  axios.get("http://localhost:8080/api/funcionarios").then(...);
}, []);
```

### 3. Dependencias de useEffect

```typescript
// ✅ CORRECTO: Array de dependencias
useEffect(() => {
  loadFuncionarios();
}, [id]);  // Se ejecuta cuando 'id' cambia

// ⚠️ ADVERTENCIA: Array vacío (solo al montar)
useEffect(() => {
  loadData();
}, []);

// ❌ INCORRECTO: Sin dependencias (se ejecuta siempre)
useEffect(() => {
  loadData();  // ⚠️ Infinito loop si se llama desde otro effect
});
```

### 4. Claves en Listas (Keys)

```typescript
// ✅ CORRECTO: Usar ID único
{funcionarios.map(f => (
  <tr key={f.id}>
    <td>{f.nombre}</td>
  </tr>
))}

// ❌ INCORRECTO: Usar índice
{funcionarios.map((f, i) => (
  <tr key={i}>  // ¡Problema con reorden!
    <td>{f.nombre}</td>
  </tr>
))}
```

### 5. Condiciones de Renderizado

```typescript
// ✅ CORRECTO
{loading ? <Spinner /> : <Content />}

// ✅ CORRECTO (si solo un camino)
{error && <ErrorMessage error={error} />}

// ❌ INCORRECTO
{loading === true ? <Spinner /> : null}  // Redundante
```

---

## Pasos de Desarrollo Típicos

### Crear una Nueva Página

1. Crear archivo en `src/pages/NuevaPage.tsx`
```typescript
const NuevaPage = () => {
  return <div>Nueva Página</div>;
};

export default NuevaPage;
```

2. Agregar ruta en `src/App.tsx`
```typescript
<Route path="/nueva" element={<NuevaPage />} />
```

3. Importar en App si es necesario

### Crear un Nuevo Componente

1. Crear archivo en `src/components/NuevoComponente.tsx`
2. Definir Props interface
3. Implementar componente
4. Exportar

### Crear un Nuevo Servicio

1. Crear archivo en `src/services/nuevoService.ts`
2. Importar `axiosInstance`
3. Definir funciones que retornen Promises
4. Exportar funciones

```typescript
import axiosInstance from "./axiosConfig";

export const getNuevoData = async () => {
  const response = await axiosInstance.get("/api/nuevo");
  return response.data;
};
```

### Agregar un Nuevo Tipo

1. Crear archivo en `src/types/NuevoTipo.ts`
2. Definir interface o type
3. Exportar

```typescript
export interface NuevoTipo {
  id: number;
  nombre: string;
}
```

---

## Testing (Recomendado)

### Tests Unitarios con Jest

```typescript
// src/__tests__/services/authService.test.ts
import { getUserRole } from "../../services/authService";

describe("authService", () => {
  it("should extract role from JWT", () => {
    const token = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJyb2xlIjoiQURNSU4ifQ.xxx";
    localStorage.setItem("token", token);
    
    const role = getUserRole();
    expect(role).toBe("ADMIN");
  });
});
```

### Tests de Componentes con React Testing Library

```typescript
// src/__tests__/components/LoginPage.test.tsx
import { render, screen } from "@testing-library/react";
import LoginPage from "../../pages/LoginPage";

describe("LoginPage", () => {
  it("should render login form", () => {
    render(<LoginPage />);
    
    expect(screen.getByPlaceholderText("Correo institucional")).toBeInTheDocument();
  });
});
```

---

## Debugging

### Chrome DevTools

1. Abrir DevTools: `F12` o `Ctrl+Shift+I`
2. **Network tab:** Ver peticiones HTTP
3. **Console tab:** Ver logs y errores
4. **Application tab:** Ver localStorage

### React Developer Tools

1. Instalar extensión Chrome: "React Developer Tools"
2. Inspeccionar componentes y su estado
3. Ver props y hooks en tiempo real

### Debugging de Peticiones

```typescript
// En cualquier componente/servicio
console.log("Petición a:", `${API_URL}/login`);
console.log("Headers:", { Authorization: `Bearer ${token}` });
console.log("Respuesta:", response.data);
```

---

## Rendimiento

### Code Splitting (Lazy Loading)

```typescript
import { lazy, Suspense } from "react";

const FuncionariosPage = lazy(() => import("./pages/FuncionariosPage"));

// En App.tsx
<Suspense fallback={<Spinner />}>
  <Route path="/funcionarios" element={<FuncionariosPage />} />
</Suspense>
```

### Memoización de Componentes

```typescript
import { memo } from "react";

const FuncionarioRow = memo(({ funcionario, onEdit }) => (
  <tr>
    <td>{funcionario.nombre}</td>
    <td><button onClick={() => onEdit(funcionario)}>Editar</button></td>
  </tr>
));

export default FuncionarioRow;
```

---

## Git Workflow

### Commits

```bash
# ✅ Commits descriptivos
git commit -m "feat: agregar formulario de login"
git commit -m "fix: arreglar validación de correo"
git commit -m "refactor: extraer componente de tabla"

# ❌ Commits genéricos
git commit -m "cambios"
git commit -m "actualizado"
```

### Branches

```bash
# Crear rama para feature
git checkout -b feature/nueva-pagina

# Cambios...
git add .
git commit -m "feat: crear nueva página"

# Mergear a main
git checkout main
git merge feature/nueva-pagina
```

---

## Variables de Entorno

### Crear `.env.local`

```env
# Backend
VITE_API_BASE_URL=http://localhost:8080

# Timeout (ms)
VITE_HTTP_TIMEOUT=5000

# Debug
VITE_DEBUG=true
```

### Usar en código

```typescript
const API_URL = import.meta.env.VITE_API_BASE_URL;
const DEBUG = import.meta.env.VITE_DEBUG === "true";

if (DEBUG) {
  console.log("Debug activo");
}
```

---

## Comandos Útiles

```bash
# Desarrollo
npm run dev

# Build
npm run build

# Linting
npm run lint

# Preview de producción
npm run preview

# Ver vulnerabilidades
npm audit

# Actualizar dependencias
npm update

# Instalar nueva dependencia
npm install nombre-paquete
npm install -D nombre-paquete-dev  # Dev dependency
```

---

## Troubleshooting Común

| Problema | Causa | Solución |
|----------|-------|----------|
| Componente no re-renderiza | setState con objeto no mutado | `setState({...prev, field: value})` |
| Error "Cannot find module" | Path incorrecto | Verificar import con ruta correcta |
| Token expirado constantemente | expiresAt local desincronizado | Usar `exp` del JWT |
| Petición GET falla | No hay token o expirado | Revisar localStorage y login |
| CORS error | Backend no permite peticiones | Configurar CORS en backend |
| Vite servidor no inicia | Puerto 5173 ocupado | Matar proceso en puerto 5173 |

---

## Recursos Recomendados

- [React Docs](https://react.dev)
- [TypeScript Handbook](https://www.typescriptlang.org/docs/)
- [React Router Docs](https://reactrouter.com/)
- [Axios Docs](https://axios-http.com/)
- [Vite Guide](https://vitejs.dev/guide/)
- [ESLint Rules](https://eslint.org/docs/latest/rules/)

