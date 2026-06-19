# Guía de Instalación y Setup

## Requisitos Previos

### Sistema Operativo
- Windows 10+
- macOS 10.15+
- Linux (Ubuntu 20.04+, Fedora 33+, Debian 11+)

### Software Requerido

1. **Node.js y npm**
   - Descargar desde: https://nodejs.org/
   - Versión recomendada: **20.x LTS** o **22.x LTS**
   - Verificar instalación:
     ```bash
     node --version
     npm --version
     ```

2. **Git**
   - Descargar desde: https://git-scm.com/
   - Verificar instalación:
     ```bash
     git --version
     ```

3. **Editor de Código** (recomendado)
   - Visual Studio Code: https://code.visualstudio.com/
   - Extensiones recomendadas:
     - ES7+ React/Redux/React-Native snippets
     - Prettier - Code Formatter
     - ESLint
     - TypeScript Vue Plugin

---

## Pasos de Instalación

### 1. Clonar o Descargar el Proyecto

**Con Git:**
```bash
git clone <URL_DEL_REPOSITORIO>
cd funcionarios-frontend
```

**O descargar ZIP:**
- Descargar el archivo ZIP desde GitHub/GitLab
- Extraer la carpeta
- Abrir terminal en la carpeta del proyecto

### 2. Instalar Dependencias

```bash
npm install
```

Esto creará una carpeta `node_modules` y descargará todas las dependencias listadas en `package.json`.

**Alternativas (más rápidas):**
```bash
# Con pnpm
pnpm install

# Con yarn
yarn install
```

### 3. Configurar Variables de Entorno (si aplica)

Crear archivo `.env.local` en la raíz del proyecto:
```env
VITE_API_BASE_URL=http://localhost:8080
```

> **Nota:** Si el backend está en otro servidor, actualizar la URL.

### 4. Verificar la Instalación

```bash
npm run build
```

Si no hay errores, la instalación fue exitosa.

---

## Ejecución del Proyecto

### Desarrollo (con hot reload)
```bash
npm run dev
```

El proyecto se abrirá en: **http://localhost:5173**

### Compilación para Producción
```bash
npm run build
```

Esto genera una carpeta `dist/` con los archivos optimizados listos para deploy.

### Vista Previa de Producción
```bash
npm run preview
```

Permite ver cómo se verá en producción antes de deployar.

### Linting del Código
```bash
npm run lint
```

Verifica errores de estilo y TypeScript.

---

## Estructura de Archivos Post-Instalación

```
funcionarios-frontend/
├── node_modules/              # Dependencias instaladas
├── dist/                       # Archivos compilados (se crea con npm run build)
├── src/
│   ├── components/
│   ├── pages/
│   ├── services/
│   ├── types/
│   ├── assets/
│   ├── App.tsx
│   ├── main.tsx
│   ├── index.css
│   └── App.css
├── public/
│   ├── img/
│   └── vite.svg
├── docs/                       # Documentación
├── package.json
├── package-lock.json
├── tsconfig.json
├── vite.config.ts
├── eslint.config.js
└── README.md
```

---

## Troubleshooting

### Error: "npm: command not found"
**Solución:** Node.js no está instalado correctamente. Descargar e instalar desde https://nodejs.org/

### Error: "port 5173 already in use"
**Solución:** 
```bash
# En Windows
netstat -ano | findstr :5173
taskkill /PID <PID> /F

# En macOS/Linux
lsof -i :5173
kill -9 <PID>
```

### Error: "Module not found"
**Solución:** Reinstalar dependencias:
```bash
rm -rf node_modules package-lock.json
npm install
```

### Error de conexión al Backend
**Verificar:**
1. Que el backend esté corriendo en `http://localhost:8080`
2. Que la URL en `src/services/axiosConfig.ts` sea correcta
3. Si hay CORS: verificar configuración del backend

### Error de tipado TypeScript
**Solución:** Ejecutar linting:
```bash
npm run lint
```

Y revisar los errores reportados en `src/` carpeta.

---

## Variables de Entorno Recomendadas

| Variable | Valor | Descripción |
|----------|-------|-------------|
| `VITE_API_BASE_URL` | `http://localhost:8080` | URL del backend en desarrollo |
| `VITE_AUTH_ENDPOINT` | `/auth/login` | Endpoint de autenticación |
| `VITE_TIMEOUT` | `5000` | Timeout para peticiones HTTP |

> Crear archivo `.env.local` para sobrescribir valores por defecto.

---

## Verificación de Conectividad con Backend

Para verificar que el frontend se conecta correctamente al backend:

1. Asegurarse que el backend está corriendo
2. Abrir el navegador en `http://localhost:5173`
3. Abrir DevTools (F12 → Network)
4. Intentar login
5. Debería verse una petición POST a `http://localhost:8080/auth/login`

---

## Próximos Pasos

1. Leer [ARQUITECTURA.md](./ARQUITECTURA.md) para entender la estructura del código
2. Leer [ESTRUCTURA.md](./ESTRUCTURA.md) para detalles de carpetas
3. Leer [GUIA_DESARROLLO.md](./GUIA_DESARROLLO.md) para convenciones de desarrollo
4. Consultar [DEPENDENCIAS.md](./DEPENDENCIAS.md) para detalles técnicos

