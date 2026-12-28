@echo off
setlocal

:: ---------- Auto-elevacion a Administrador ----------
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Solicitando permisos de Administrador...
    powershell -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

pushd "%~dp0"

:: ---------- 1. Arrancar Docker Desktop si no esta ----------
set "DOCKER_EXE=C:\Program Files\Docker\Docker\Docker Desktop.exe"

if not exist "%DOCKER_EXE%" (
    echo Docker Desktop.exe no encontrado en la ruta esperada.
    goto :docker_not_installed
)

tasklist /FI "IMAGENAME eq Docker Desktop.exe" /NH | find /I "Docker Desktop.exe" >nul
if errorlevel 1 goto :iniciar_docker

echo Docker Desktop ya estaba corriendo.
goto :docker_ready

:iniciar_docker
echo Iniciando Docker Desktop...
start "" "%DOCKER_EXE%"

:: Espera maximo 90 segundos (45 intentos de 2s) hasta que docker info funcione
for /L %%i in (1,1,45) do (
    timeout /t 2 /nobreak >nul
    docker info >nul 2>&1
    if not errorlevel 1 goto :docker_ready
)

echo.
echo Aviso: Docker Desktop no arranco en los 90 segundos esperados.
goto :docker_timeout

:docker_ready
echo Docker listo.

:: ---------- 2. Levantar Home Assistant con docker compose ----------
echo.
echo Levantando Home Assistant con docker compose up -d...
docker compose up -d

:: ---------- 3. Tailscale: asegurar servicio y conectar ----------
echo.
set "TAILSCALE_EXE=C:\Program Files\Tailscale\tailscale.exe"

if not exist "%TAILSCALE_EXE%" goto :tailscale_not_found

sc query Tailscale | find "RUNNING" >nul
if errorlevel 1 (
    echo Iniciando servicio de Tailscale...
    net start Tailscale >nul 2>&1
    timeout /t 3 /nobreak >nul
)

"%TAILSCALE_EXE%" status --self >nul 2>&1
if errorlevel 1 (
    echo Conectando Tailscale...
    "%TAILSCALE_EXE%" up --unattended >nul 2>&1
)

:: Esperar hasta 20 segundos a que Tailscale salga de NoState y este listo
for /L %%i in (1,1,10) do (
    "%TAILSCALE_EXE%" status --self >nul 2>&1
    if not errorlevel 1 goto :tailscale_listo
    timeout /t 2 /nobreak >nul
)

goto :tailscale_error

:tailscale_listo
echo Tailscale conectado y listo.

:: ---------- 4. Tailscale Funnel en 443 ----------
echo.
"%TAILSCALE_EXE%" funnel status | find /I "Funnel on" >nul
if errorlevel 1 goto :iniciar_funnel

echo Funnel ya esta activo. No se reconfigura.
goto :comprobar_panel

:iniciar_funnel
echo Funnel no esta activo. Iniciando Funnel HTTPS en puerto 443...
"%TAILSCALE_EXE%" funnel --bg 8123
if errorlevel 1 goto :tunnel_error
echo Funnel iniciado.


:: ---------- 5. Comprobar que Home Assistant responde ----------
echo.
echo Esperando unos segundos a que Home Assistant responda...
timeout /t 5 /nobreak >nul

powershell -NoProfile -Command "Invoke-WebRequest -UseBasicParsing -Uri http://localhost:8123 -ErrorAction Stop | Select-Object -ExpandProperty StatusCode" >nul 2>&1
if errorlevel 1 goto :panel_no_responde

echo Panel listo en http://localhost:8123
echo.
echo Resumen: Docker, Home Assistant, Tailscale y Funnel listos.
echo Para acceder desde fuera de casa: https://pc.tail5d1127.ts.net
goto :fin

:panel_no_responde
echo.
echo Aviso: No se pudo confirmar que http://localhost:8123 responda 200.
echo Revise que Home Assistant haya terminado de arrancar en unos instantes.
goto :fin

:fin
goto :end

:: ---------- Secciones de error ----------
:docker_not_installed
echo.
echo No se encontro Docker Desktop.exe en la ruta esperada.
echo Revise la instalacion de Docker Desktop.
goto :end

:docker_timeout
echo.
echo Aviso: Docker Desktop no arranco en los 90 segundos esperados.
echo Intente arrancarlo manualmente y vuelva a ejecutar este script.
goto :end

:tailscale_not_found
echo.
echo No se encontro tailscale.exe en la ruta esperada.
echo Revise la instalacion de Tailscale.
goto :end

:tailscale_error
echo.
echo Error al intentar conectar con Tailscale.
echo Revise su sesion de Tailscale.
goto :end

:tunnel_error
echo.
echo No se pudo iniciar Tailscale Funnel.
echo Revise la configuracion de Funnel en su cuenta de Tailscale.
goto :end

:end
echo.
echo Pulse cualquier tecla para salir...
pause >nul
popd
endlocal
