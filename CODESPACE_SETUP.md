# 🚀 Guía Rápida para GitHub Codespaces

## 📋 Pasos para Conectar al Codespace

### 1️⃣ Crear el Repositorio en GitHub

```powershell
# Desde tu máquina local (esto ya está hecho):
cd c:\Users\xpovo\Documents\CHRONOS-OFFICIAL

# Crear el repositorio en GitHub (necesitas tener gh CLI instalado)
gh repo create CHRONOS-OFFICIAL --public --source=. --remote=origin --push
```

**O manualmente:**
1. Ve a https://github.com/new
2. Nombre: `CHRONOS-OFFICIAL`
3. Público o Privado (tu elección)
4. NO inicialices con README (ya lo tienes)
5. Click "Create repository"
6. Ejecuta:

```powershell
git remote add origin https://github.com/TU-USUARIO/CHRONOS-OFFICIAL.git
git branch -M main
git push -u origin main
```

### 2️⃣ Abrir en Codespace

1. **Desde GitHub:**
   - Ve a tu repositorio
   - Click en el botón verde **"Code"**
   - Pestaña **"Codespaces"**
   - Click **"Create codespace on main"**

2. **Desde VS Code:**
   - Presiona `Ctrl+Shift+P`
   - Escribe "Codespaces: Create New Codespace"
   - Selecciona tu repositorio `CHRONOS-OFFICIAL`

### 3️⃣ Configuración Automática

El Codespace se configurará automáticamente con:
- ✅ Node.js 20
- ✅ pnpm habilitado
- ✅ Dependencias instaladas (frontend + backend)
- ✅ Puertos 3000 y 5000 expuestos
- ✅ Extensiones VS Code

### 4️⃣ Iniciar los Servidores

Una vez dentro del Codespace:

```bash
# Terminal 1 - Backend
cd backend
pnpm dev

# Terminal 2 - Frontend (nueva terminal)
cd frontend
pnpm dev
```

Recibirás notificaciones cuando los puertos estén listos. Click en "Open in Browser" para ver la aplicación.

---

## 🔄 Sincronizar Cambios

### Desde el Codespace → Tu máquina local:

```bash
# En el Codespace
git add .
git commit -m "Cambios desde Codespace"
git push
```

```powershell
# En tu máquina local
git pull
```

### Desde tu máquina local → Codespace:

```powershell
# En tu máquina local
git add .
git commit -m "Cambios locales"
git push
```

```bash
# En el Codespace
git pull
```

---

## 📂 Estructura de Frontend

La carpeta `frontend/` contiene todo el sistema Next.js:
- ✅ Componentes UI (shadcn/ui)
- ✅ Paneles Bento
- ✅ Modales
- ✅ Hooks personalizados
- ✅ Firebase configurado
- ✅ Zustand store
- ✅ Tailwind CSS

**NO necesitas eliminar nada**, está todo correctamente estructurado.

---

## ⚡ Comandos Útiles

```bash
# Ver estado del repositorio
git status

# Ver cambios
git diff

# Crear nueva rama
git checkout -b feature/nueva-funcionalidad

# Volver a main
git checkout main

# Actualizar desde remoto
git pull origin main
```

---

## 🛠️ Troubleshooting

### Si pnpm no funciona:
```bash
corepack enable
corepack prepare pnpm@latest --activate
```

### Si los puertos no se reenvían:
- Ve a la pestaña "PORTS" en VS Code
- Click derecho en el puerto → "Forward Port"

### Si las dependencias fallan:
```bash
cd backend && pnpm install --force
cd ../frontend && pnpm install --force
```

---

## 📝 Notas Importantes

- **Todo tu código ya está committeado** ✅
- **La configuración de Codespaces está lista** ✅
- **Solo necesitas crear el repo en GitHub y abrirlo** ✅
- **La carpeta frontend NO necesita eliminarse** ✅

---

**¿Listo para crear el repo en GitHub?**

Ejecuta el comando de `gh repo create` o sigue los pasos manuales arriba.
