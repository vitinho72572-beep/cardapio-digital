@echo off
setlocal

:: 1. Navega para a pasta do projeto
cd /d "c:\Users\VITORCUSTODIOBARROS\Documents\projeto tcc"

echo ==========================================
echo   CORRETOR E ENVIADOR AUTOMATICO (V3)
echo ==========================================
echo.

:: 2. Garante que o Git iniciou
if not exist .git (
    echo [+] Iniciando git...
    git init
)

:: 3. CORRECAO DO LINK (Limpa config antiga e poe a certa)
echo [+] Configurando link do repositorio...
git remote remove origin >nul 2>&1
git remote add origin https://github.com/vitinho72572-beep/cardapio-digital.git

:: 4. Adiciona arquivos
echo [+] Adicionando arquivos...
git add .

:: 5. Faz o Commit (salvamento local)
echo.
set /p commit_msg="Escreva o que voce mudou (ou tecle Enter para padrao): "
if "%commit_msg%"=="" set commit_msg="Atualizacao de rotina"
git commit -m "%commit_msg%"

:: 6. Garante a branch principal
git branch -M main

:: 7. Envia para o GitHub (PUSH)
echo.
echo [+] ENVIANDO PARA O GITHUB...
echo     (Se pedir login, uma janela ira abrir)
echo.
git push -u origin main

:: 8. Verificacao Final
if %errorlevel% equ 0 (
    echo.
    echo [SUCESSO] Seus arquivos foram enviados!
    echo           Verifique no site: https://github.com/vitinho72572-beep/cardapio-digital
) else (
    echo.
    echo [ERRO] O envio falhou.
    echo        Leia a mensagem em vermelho acima.
)

echo.
pause