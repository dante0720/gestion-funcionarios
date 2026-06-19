# Dependencias del Proyecto

## Resumen
Este documento detalla todas las dependencias del frontend, sus versiones usadas, recomendadas y propósitos.

---

## Dependencias de Producción

### Runtime

| Paquete | Versión Usada | Versión Recomendada | Propósito |
|---------|---------------|-------------------|----------|
| `react` | ^19.2.0 | ^19.2.0+ | Framework principal de UI |
| `react-dom` | ^19.2.0 | ^19.2.0+ | Renderizado en el DOM |
| `react-router-dom` | ^7.14.1 | ^7.14.1+ | Enrutamiento de páginas y rutas protegidas |
| `axios` | ^1.13.6 | ^1.13.6+ | Cliente HTTP para consumir APIs |
| `lucide-react` | ^1.8.0 | ^1.8.0+ | Librería de iconos (Eye, EyeOff, Search) |

**Total**: 5 dependencias de producción

---

## Dependencias de Desarrollo

### Herramientas de Build y Ejecución

| Paquete | Versión Usada | Propósito |
|---------|---------------|----------|
| `vite` | ^7.3.1 | Bundler y dev server (reemplaza Webpack) |
| `@vitejs/plugin-react` | ^5.1.1 | Plugin de React para Vite |

### Lenguaje y Tipado

| Paquete | Versión Usada | Propósito |
|---------|---------------|----------|
| `typescript` | ~5.9.3 | Tipado estático y compilación a JavaScript |
| `@types/react` | ^19.2.7 | Type definitions para React |
| `@types/react-dom` | ^19.2.3 | Type definitions para React DOM |
| `@types/node` | ^24.10.1 | Type definitions para Node.js |

### Linting y Análisis de Código

| Paquete | Versión Usada | Propósito |
|---------|---------------|----------|
| `eslint` | ^9.39.1 | Linter de JavaScript/TypeScript |
| `@eslint/js` | ^9.39.1 | Configuración recomendada de ESLint |
| `typescript-eslint` | ^8.48.0 | Parser y plugins de ESLint para TypeScript |
| `eslint-plugin-react-hooks` | ^7.0.1 | Valida el uso correcto de React Hooks |
| `eslint-plugin-react-refresh` | ^0.4.24 | Valida Fast Refresh en Vite/React |

### Utilitarios

| Paquete | Versión Usada | Propósito |
|---------|---------------|----------|
| `globals` | ^16.5.0 | Variables globales para ESLint |

**Total**: 12 dependencias de desarrollo

---

## Requisitos del Sistema

| Componente | Versión Mínima | Versión Recomendada |
|-----------|-----------------|-------------------|
| **Node.js** | 18.x | 20.x LTS o 22.x LTS |
| **npm** | 9.x | 10.x+ |
| **pnpm** (opcional) | 8.x | 9.x+ |
| **yarn** (opcional) | 4.x | 4.1.0+ |

---

## Instalación de Dependencias

### Con npm
```bash
npm install
```

### Con pnpm (más rápido)
```bash
pnpm install
```

### Con yarn
```bash
yarn install
```

---

## Versiones Específicas Recomendadas

### Por Categoría

**Frontend Framework**
- React: 19.2.0+
- React DOM: 19.2.0+

**Enrutamiento**
- React Router DOM: 7.14.1+

**HTTP Client**
- Axios: 1.13.6+

**UI Icons**
- Lucide React: 1.8.0+

**Tooling**
- Vite: 7.3.1+
- TypeScript: 5.9.3+
- ESLint: 9.39.1+

---

## Notas Importantes

- El proyecto utiliza **Node 18+** para soporte de ES Modules (`"type": "module"` en package.json).
- **Vite** se usa como bundler moderno y dev server (más rápido que Webpack).
- **TypeScript 5.9.3** proporciona tipos más precisos y mejor rendimiento.
- **React 19.2.0** incluye mejoras en performance y nuevas features (experimental).
- El archivo `package-lock.json` debe commitearse para garantizar versiones exactas en diferentes máquinas.

---

## Actualización de Dependencias

Para revisar si hay actualizaciones disponibles:
```bash
npm outdated
```

Para actualizar dependencias (con cuidado):
```bash
npm update
```

Para actualizar a versión mayor (breaking changes posibles):
```bash
npm install <paquete>@latest
```

---

## Vulnerabilidades de Seguridad

Revisar periódicamente:
```bash
npm audit
```

Reparar automáticamente vulnerabilidades:
```bash
npm audit fix
```

---

## Conflictos Conocidos

No hay conflictos de dependencias conocidos en esta versión del stack. Las versiones seleccionadas son compatibles entre sí.

