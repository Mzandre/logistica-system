@echo off
echo ===========================================
echo    🍕 SISTEMA DE LOGÍSTICA - iFOOD STYLE
echo ===========================================
echo.

echo Verificando Node.js...
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Node.js não encontrado. Instale o Node.js primeiro.
    pause
    exit /b 1
)

echo ✅ Node.js encontrado
echo.

cd /d "%~dp0"

if not exist "node_modules" (
    echo Instalando dependências...
    npm install
    if %errorlevel% neq 0 (
        echo ❌ Erro ao instalar dependências
        pause
        exit /b 1
    )
    echo ✅ Dependências instaladas
) else (
    echo ✅ Dependências já instaladas
)

echo.
echo ===========================================
echo    🚀 INICIANDO SERVIDOR
echo ===========================================
echo.
echo Servidor será iniciado em: http://localhost:3000
echo.
echo Páginas disponíveis:
echo   📝 Novo Pedido:     http://localhost:3000/
echo   👷 Painel Separação: http://localhost:3000/logistica
echo   📺 Painel Gerente:   http://localhost:3000/painel
echo.
echo Pressione Ctrl+C para parar o servidor
echo.

npm start