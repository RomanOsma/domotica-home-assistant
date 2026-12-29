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

:: ---------- 1. Desactivar Funnel HTTPS en puerto 443 ----------
echo.
set "TAILSCALE_EXE=C:\Program Files\Tailscale\tailscale.exe"
if not exist "%TAILSCALE_EXE%" goto :parar_tailscale_not_found

"%TAILSCALE_EXE%" funnel --https=443 off >nul 2>&1
if errorlevel 1 echo Aviso: Funnel no estaba activo o no se pudo desactivar (sin consecuencias).

:: ---------- 2. Bajar contenedor Home Assistant ----------
echo.
echo Bajando contenedor Home Assistant con docker compose down (sin -v para conservar datos).
docker compose down

:: ---------- 3. Cerrar Docker Desktop solo si esta abierto ----------
echo.
tasklist /FI "IMAGENAME eq Docker Desktop.exe" /NH | find /I "Docker Desktop.exe" >nul
if errorlevel 1 goto :docker_ya_apagado
echo Cerrando Docker Desktop...
taskkill /F /IM "Docker Desktop.exe" >nul 2>&1
taskkill /F /IM "com.docker.backend.exe" >nul 2>&1
echo Docker Desktop cerrado.
goto :tailscale_down

:docker_ya_apagado
echo Docker Desktop ya estaba apagado o no estaba corriendo.

:tailscale_down
:: ---------- 4. Tailscale down y detencion de servicio ----------
echo.
"%TAILSCALE_EXE%" down >nul 2>&1
echo Tailscale desconectado del usuario.

tasklist /FI "IMAGENAME eq Tailscale.exe" /NH | find /I "Tailscale.exe" >nul
if not errorlevel 1 (
    echo Cerrando interfaz de Tailscale...
    taskkill /F /IM "Tailscale.exe" >nul 2>&1
)

sc query Tailscale | find "RUNNING" >nul
if not errorlevel 1 (
    echo Deteniendo servicio de Tailscale...
    net stop Tailscale >nul 2>&1
    echo Servicio Tailscale detenido.
)

:: El daemon puede seguir vivo con el servicio parado (p. ej. tras un reinicio): matarlo siempre
taskkill /F /IM "tailscaled.exe" >nul 2>&1

:: ---------- 5. Resumen ----------
echo.
echo Resumen: Los contenedores de Home Assistant estan detenidos.
echo - No se han apagado luces ni enchufes de Home Assistant.
echo - Para volver a usar el panel, ejecute iniciar-todo.bat.
echo - Docker Desktop no se autocarga con Windows (por decision del usuario).

goto :end

:parar_tailscale_not_found
echo.
echo No se encontro tailscale.exe en la ruta esperada.
echo Revise la instalacion de Tailscale.
goto :end

:end
echo.
echo Pulse cualquier tecla para salir...
pause >nul
popd
endlocal
