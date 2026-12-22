@echo off
setlocal
title Instalador - Acessos SaveInCloud 7.0.3
echo.
echo ==========================================
echo    Acessos SaveInCloud - Instalacao limpa
echo                 Versao 7.0.3
echo ==========================================
echo.
set "APPDIR=%LOCALAPPDATA%\AcessosSaveInCloud"
set "TMPFILE=%TEMP%\AcessosSaveInCloud-7.0.3.exe"
set "URL=https://github.com/SeZetronX/SaveInCloud-Updates/releases/download/v7.0.3/AcessosSaveInCloud.exe"
set "EXPECTED=0222dc4592a4b3b2c29970d59d31d14fdd867d8944ccaf66a2092b976185f344"

echo [1/4] Baixando o aplicativo...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$ProgressPreference='SilentlyContinue'; try { Invoke-WebRequest -Uri '%URL%' -OutFile '%TMPFILE%' -UseBasicParsing; exit 0 } catch { Write-Host $_.Exception.Message; exit 1 }"
if errorlevel 1 goto erro_download

echo [2/4] Verificando integridade do arquivo...
for /f %%H in ('certutil -hashfile "%TMPFILE%" SHA256 ^| findstr /i /r "^[0-9a-f][0-9a-f]*$"') do set "ACTUAL=%%H"
if /i not "%ACTUAL%"=="%EXPECTED%" goto erro_hash

echo [3/4] Instalando em:
echo %APPDIR%
if not exist "%APPDIR%" mkdir "%APPDIR%"
copy /y "%TMPFILE%" "%APPDIR%\AcessosSaveInCloud.exe" >nul
if errorlevel 1 goto erro_copia
del "%TMPFILE%" >nul 2>&1

echo [4/4] Criando atalho na area de trabalho...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$s=(New-Object -ComObject WScript.Shell).CreateShortcut([Environment]::GetFolderPath('Desktop')+'\Acessos SaveInCloud.lnk'); $s.TargetPath='%APPDIR%\AcessosSaveInCloud.exe'; $s.WorkingDirectory='%APPDIR%'; $s.Save()"

echo.
echo Instalacao concluida.
echo A pasta antiga foi preservada se voce a renomeou antes.
echo Nenhum arquivo em %%ProgramData%% foi apagado ou alterado.
echo.
choice /m "Deseja abrir o Acessos SaveInCloud agora"
if errorlevel 2 goto fim
start "" "%APPDIR%\AcessosSaveInCloud.exe"
goto fim

:erro_download
echo.
echo ERRO: nao foi possivel baixar o aplicativo.
goto falha
:erro_hash
echo.
echo ERRO: a verificacao SHA256 falhou. O arquivo nao sera instalado.
goto falha
:erro_copia
echo.
echo ERRO: nao foi possivel copiar o aplicativo para a pasta de instalacao.
goto falha
:falha
del "%TMPFILE%" >nul 2>&1
echo.
pause
exit /b 1
:fim
echo.
pause
