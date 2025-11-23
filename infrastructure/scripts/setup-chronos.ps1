#!/usr/bin/env pwsh

<#
.SYNOPSIS
    Setup completo de CHRONOS con Vercel, GitHub y Firebase

.DESCRIPTION
    Este script automatiza la configuración de:
    - Vercel CLI y proyecto
    - GitHub repositorio y secrets
    - Firebase proyecto
    - VS Code workspace

.EXAMPLE
    .\setup-chronos.ps1
#>

param(
    [switch]$SkipVercel,
    [switch]$SkipGitHub,
    [switch]$SkipFirebase,
    [switch]$Verbose
)

$ErrorActionPreference = "Stop"

# ============================================================================
# FUNCIONES AUXILIARES
# ============================================================================

function Write-Step {
    param([string]$Message)
    Write-Host "`n🚀 $Message" -ForegroundColor Cyan
}

function Write-Success {
    param([string]$Message)
    Write-Host "✅ $Message" -ForegroundColor Green
}

function Write-Error-Custom {
    param([string]$Message)
    Write-Host "❌ $Message" -ForegroundColor Red
}

function Write-Info {
    param([string]$Message)
    Write-Host "ℹ️  $Message" -ForegroundColor Yellow
}

# ============================================================================
# VERIFICAR REQUISITOS
# ============================================================================

Write-Step "Verificando requisitos previos..."

# Verificar Node.js
try {
    $nodeVersion = node --version
    Write-Success "Node.js instalado: $nodeVersion"
} catch {
    Write-Error-Custom "Node.js no está instalado. Instalar desde https://nodejs.org"
    exit 1
}

# Verificar pnpm
try {
    $pnpmVersion = pnpm --version
    Write-Success "pnpm instalado: $pnpmVersion"
} catch {
    Write-Info "pnpm no encontrado. Instalando..."
    npm install -g pnpm
}

# Verificar Vercel CLI
if (-not $SkipVercel) {
    try {
        $vercelVersion = vercel --version
        Write-Success "Vercel CLI instalado: $vercelVersion"
    } catch {
        Write-Info "Vercel CLI no encontrado. Instalando..."
        npm install -g vercel
    }
}

# Verificar GitHub CLI
if (-not $SkipGitHub) {
    try {
        $ghVersion = gh --version
        Write-Success "GitHub CLI instalado"
    } catch {
        Write-Error-Custom "GitHub CLI no está instalado. Instalar desde https://cli.github.com"
        exit 1
    }
}

# ============================================================================
# CONFIGURAR FRONTEND
# ============================================================================

Write-Step "Configurando Frontend..."

Set-Location frontend

# Instalar dependencias
Write-Info "Instalando dependencias del frontend..."
pnpm install

# Crear .env.local si no existe
if (-not (Test-Path ".env.local")) {
    Write-Info "Creando .env.local..."
    @"
# Firebase Configuration
NEXT_PUBLIC_FIREBASE_API_KEY=your-api-key
NEXT_PUBLIC_FIREBASE_AUTH_DOMAIN=your-project.firebaseapp.com
NEXT_PUBLIC_FIREBASE_PROJECT_ID=your-project-id
NEXT_PUBLIC_FIREBASE_STORAGE_BUCKET=your-project.appspot.com
NEXT_PUBLIC_FIREBASE_MESSAGING_SENDER_ID=123456789
NEXT_PUBLIC_FIREBASE_APP_ID=1:123456789:web:abc123
NEXT_PUBLIC_FIREBASE_MEASUREMENT_ID=G-ABC123
"@ | Out-File -FilePath ".env.local" -Encoding UTF8
    Write-Success "Archivo .env.local creado"
}

Set-Location ..

# ============================================================================
# CONFIGURAR BACKEND
# ============================================================================

Write-Step "Configurando Backend..."

Set-Location backend

# Instalar dependencias
Write-Info "Instalando dependencias del backend..."
pnpm install

# Crear .env si no existe
if (-not (Test-Path ".env")) {
    Write-Info "Copiando .env.example a .env..."
    Copy-Item ".env.example" ".env"
    Write-Success "Archivo .env creado. Por favor, configurar las variables."
}

Set-Location ..

# ============================================================================
# CONFIGURAR VERCEL
# ============================================================================

if (-not $SkipVercel) {
    Write-Step "Configurando Vercel..."

    # Login a Vercel
    Write-Info "Iniciando sesión en Vercel..."
    vercel login

    # Link proyecto
    Write-Info "Vinculando proyecto a Vercel..."
    Set-Location frontend
    vercel link

    Write-Info "Configurar las siguientes variables de entorno en Vercel:"
    Write-Host "  1. NEXT_PUBLIC_FIREBASE_API_KEY" -ForegroundColor Yellow
    Write-Host "  2. NEXT_PUBLIC_FIREBASE_AUTH_DOMAIN" -ForegroundColor Yellow
    Write-Host "  3. NEXT_PUBLIC_FIREBASE_PROJECT_ID" -ForegroundColor Yellow
    Write-Host "  4. NEXT_PUBLIC_FIREBASE_STORAGE_BUCKET" -ForegroundColor Yellow
    Write-Host "  5. NEXT_PUBLIC_FIREBASE_MESSAGING_SENDER_ID" -ForegroundColor Yellow
    Write-Host "  6. NEXT_PUBLIC_FIREBASE_APP_ID" -ForegroundColor Yellow
    Write-Host "  7. NEXT_PUBLIC_FIREBASE_MEASUREMENT_ID" -ForegroundColor Yellow

    Write-Host "`nComandos para agregar variables:" -ForegroundColor Cyan
    Write-Host "vercel env add NEXT_PUBLIC_FIREBASE_API_KEY" -ForegroundColor Gray

    Set-Location ..
    Write-Success "Vercel configurado"
}

# ============================================================================
# CONFIGURAR GITHUB
# ============================================================================

if (-not $SkipGitHub) {
    Write-Step "Configurando GitHub..."

    # Verificar autenticación
    Write-Info "Verificando autenticación de GitHub..."
    gh auth status

    # Obtener información del repo
    $repo = gh repo view --json nameWithOwner -q .nameWithOwner

    if ($repo) {
        Write-Success "Repositorio actual: $repo"

        # Configurar secrets
        Write-Info "Configurando GitHub Secrets..."
        Write-Host "`nSecrets requeridos:" -ForegroundColor Cyan
        Write-Host "  1. VERCEL_TOKEN" -ForegroundColor Yellow
        Write-Host "  2. VERCEL_ORG_ID" -ForegroundColor Yellow
        Write-Host "  3. VERCEL_PROJECT_ID" -ForegroundColor Yellow
        Write-Host "  4. NEXT_PUBLIC_FIREBASE_*" -ForegroundColor Yellow

        $response = Read-Host "`n¿Deseas configurar los secrets ahora? (y/n)"
        if ($response -eq 'y') {
            Write-Info "Obtener VERCEL_TOKEN desde: https://vercel.com/account/tokens"
            $vercelToken = Read-Host "VERCEL_TOKEN"
            gh secret set VERCEL_TOKEN --body $vercelToken

            Write-Success "Secrets configurados"
        }
    } else {
        Write-Info "No se detectó un repositorio de GitHub. Inicializar con:"
        Write-Host "  git init" -ForegroundColor Gray
        Write-Host "  gh repo create" -ForegroundColor Gray
    }
}

# ============================================================================
# RESUMEN FINAL
# ============================================================================

Write-Host "`n" -NoNewline
Write-Host "═══════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "          🌌 CHRONOS SETUP COMPLETADO          " -ForegroundColor Cyan
Write-Host "═══════════════════════════════════════════════════════════" -ForegroundColor Cyan

Write-Host "`n✅ Pasos completados:" -ForegroundColor Green
Write-Host "  1. ✓ Dependencias instaladas" -ForegroundColor White
Write-Host "  2. ✓ Archivos de configuración creados" -ForegroundColor White
if (-not $SkipVercel) {
    Write-Host "  3. ✓ Vercel configurado" -ForegroundColor White
}
if (-not $SkipGitHub) {
    Write-Host "  4. ✓ GitHub configurado" -ForegroundColor White
}

Write-Host "`n📋 Próximos pasos:" -ForegroundColor Yellow
Write-Host "  1. Configurar Firebase en .env.local y .env" -ForegroundColor White
Write-Host "  2. Configurar Vercel environment variables" -ForegroundColor White
Write-Host "  3. Configurar GitHub secrets" -ForegroundColor White
Write-Host "  4. Ejecutar: cd frontend && pnpm dev" -ForegroundColor White
Write-Host "  5. Ejecutar: cd backend && pnpm dev" -ForegroundColor White

Write-Host "`n🔗 Enlaces útiles:" -ForegroundColor Cyan
Write-Host "  • Firebase Console: https://console.firebase.google.com" -ForegroundColor Gray
Write-Host "  • Vercel Dashboard: https://vercel.com/dashboard" -ForegroundColor Gray
Write-Host "  • GitHub Repo: https://github.com/$repo" -ForegroundColor Gray

Write-Host "`n═══════════════════════════════════════════════════════════`n" -ForegroundColor Cyan
