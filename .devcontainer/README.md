# Configuración de GitHub Codespaces

Este directorio contiene la configuración para GitHub Codespaces del proyecto CHRONOS.

## Características

- **Node.js 20**: Entorno de desarrollo con la última versión LTS
- **pnpm**: Gestor de paquetes configurado automáticamente
- **Puerto 3000**: Frontend (Next.js)
- **Puerto 5000**: Backend (Express)
- **Extensiones VS Code**: ESLint, Prettier, Tailwind CSS, TypeScript
- **Instalación automática**: Dependencias de frontend y backend se instalan al iniciar

## Uso

1. Desde GitHub, click en "Code" → "Codespaces" → "Create codespace on main"
2. Espera a que el entorno se configure automáticamente
3. Una vez listo, ejecuta los servidores de desarrollo:

```bash
# Terminal 1 - Backend
cd backend
pnpm dev

# Terminal 2 - Frontend
cd frontend
pnpm dev
```

## Puertos Expuestos

- `3000`: Frontend accesible automáticamente
- `5000`: Backend API

Los puertos se reenvían automáticamente y recibirás notificaciones cuando estén disponibles.
