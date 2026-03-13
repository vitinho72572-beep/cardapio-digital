@echo off
chcp 65001 > nul
setlocal

:: 1. Navega para a pasta do projeto
cd /d "c:\Users\VITORCUSTODIOBARROS\Documents\projeto tcc"

echo ==========================================
echo      AUTOMATIZADOR DE UPLOAD GITHUB
echo ==========================================
echo.

:: 2. Verifica se o git está iniciado
if not exist .git (
    echo [!] Repositorio nao iniciado. Iniciando...
    git init
    git branch -M main
)

:: 3. Verifica se o remote (link) existe
git remote get-url origin >nul 2>&1
if %errorlevel% neq 0 (
    echo [!] Nenhum link do GitHub configurado.
    echo Crie um repositorio vazio no site do GitHub e copie o link HTTPS.
    set /p remote_url="Cole o link do repositorio GitHub aqui: "
    git remote add origin %remote_url%
)

:: 4. Adiciona arquivos e faz o commit
echo [+] Adicionando arquivos...
git add .

set /p commit_msg="Digite a mensagem do commit (ou pressione Enter para padrao): "
if "%commit_msg%"=="" set commit_msg="Atualizacao automatica %date% %time%"

git commit -m "%commit_msg%"

:: 5. Envia para o GitHub
echo [+] Enviando para o GitHub...
git push -u origin main

echo.
echo [OK] Processo finalizado! Pode fechar esta janela.
pause