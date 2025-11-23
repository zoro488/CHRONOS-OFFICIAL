# 🌌 CHRONOS - CI/CD Pipeline Configuration

Este directorio contiene los workflows de GitHub Actions para CI/CD del proyecto CHRONOS.

## 📋 Workflows Disponibles

### 1. **Frontend CI/CD** (`frontend-cicd.yml`)

Pipeline para el frontend (Next.js 16):

- **Lint & Type Check**: ESLint validation
- **Build**: Next.js build verification
- **Deploy Preview**: Despliegue a Vercel (Pull Requests)
- **Deploy Production**: Despliegue a Vercel (main branch)
- **Lighthouse CI**: Performance testing

**Triggers**:
- Push a `main` o `develop`
- Pull requests a `main` o `develop`
- Cambios en carpeta `CHRONOS-OFFICIAL/frontend/**`

### 2. **Backend CI/CD** (`backend-cicd.yml`)

Pipeline para el backend (Node.js + Express):

- **Lint & Type Check**: ESLint + TypeScript compiler
- **Build**: Compilación de TypeScript
- **Test**: Unit tests con Jest + Coverage
- **Deploy Railway**: Despliegue automático a Railway
- **Health Check**: Verificación de API activa

**Triggers**:
- Push a `main` o `develop`
- Pull requests a `main` o `develop`
- Cambios en carpeta `CHRONOS-OFFICIAL/backend/**`

## 🔐 Secrets Requeridos

Configurar en **GitHub Settings → Secrets and variables → Actions**:

### Frontend (Vercel)
```bash
VERCEL_TOKEN=         # Token de Vercel
VERCEL_ORG_ID=        # Organization ID
VERCEL_PROJECT_ID=    # Project ID
```

### Backend (Railway)
```bash
RAILWAY_TOKEN=        # Token de Railway API
```

### Firebase (Ambos)
```bash
FIREBASE_PROJECT_ID=
FIREBASE_CLIENT_EMAIL=
FIREBASE_PRIVATE_KEY=
```

## 🚀 Cómo Usar

### Deployment Automático

1. **Pull Request**:
   ```bash
   git checkout -b feature/nueva-funcionalidad
   git add .
   git commit -m "feat: nueva funcionalidad"
   git push origin feature/nueva-funcionalidad
   ```
   → Crea PR → Deploy preview automático en Vercel

2. **Merge a Main**:
   ```bash
   git checkout main
   git merge feature/nueva-funcionalidad
   git push origin main
   ```
   → Deploy production automático a Vercel + Railway

### Deployment Manual

#### Frontend (Vercel)
```bash
cd CHRONOS-OFFICIAL/frontend
vercel --prod
```

#### Backend (Railway)
```bash
cd CHRONOS-OFFICIAL/backend
railway up
```

## 📊 Monitoring

### Frontend
- **Vercel Dashboard**: https://vercel.com/dashboard
- **Lighthouse Reports**: Ver artifacts en GitHub Actions
- **Analytics**: Vercel Analytics integrado

### Backend
- **Railway Dashboard**: https://railway.app/dashboard
- **Logs**: Railway Logs
- **Metrics**: Railway Metrics

## 🔧 Troubleshooting

### Error: "Vercel token not found"
```bash
# Generar nuevo token en Vercel Dashboard
# Settings → Tokens → Create Token
# Agregar a GitHub Secrets
```

### Error: "Railway deployment failed"
```bash
# Verificar token en Railway Dashboard
# Account → Tokens → Create Token
# Agregar a GitHub Secrets
```

### Error: "Build failed"
```bash
# Correr localmente primero
cd CHRONOS-OFFICIAL/frontend  # o backend
pnpm install
pnpm build
```

## 📝 Logs

Ver logs de deployments:

```bash
# Frontend (Vercel)
vercel logs [deployment-url]

# Backend (Railway)
railway logs
```

## 🎯 Best Practices

1. **Nunca** commitear secrets al código
2. Usar **branches** para features
3. Crear **Pull Requests** para review
4. **Testing local** antes de push
5. Monitorear **deployments** en dashboards

## 📞 Support

- **Vercel Docs**: https://vercel.com/docs
- **Railway Docs**: https://docs.railway.app
- **GitHub Actions**: https://docs.github.com/actions

---

**🌌 CHRONOS CI/CD** - Automated Deployment Pipeline
