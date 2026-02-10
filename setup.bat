@echo off
echo ========================================
echo  SMARTTASK ORGANIZER - INSTALADOR
echo ========================================
echo.

REM Verificar Python
python --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Python no encontrado.
    echo    Instala Python 3.8+ desde: https://python.org
    pause
    exit /b 1
)

echo ✅ Python encontrado.

REM Crear entorno virtual si no existe
if not exist ".venv" (
    echo Creando entorno virtual...
    python -m venv .venv
)

REM Activar entorno
call .venv\Scripts\activate

REM Actualizar pip
echo.
echo Actualizando pip...
python -m pip install --upgrade pip

REM Instalar dependencias SIN PyAudio
echo.
echo Instalando dependencias...
python -m pip install numpy scipy sounddevice SpeechRecognition pyttsx3 python-dateutil

REM Inicializar base de datos
echo.
echo Inicializando base de datos...
python -c "from app.database import db; print('✅ Base de datos lista')"

echo.
echo ========================================
echo  ✅ INSTALACION COMPLETADA
echo ========================================
echo.
echo Para ejecutar la aplicacion:
echo   1. Activar entorno: .venv\Scripts\activate
echo   2. Ejecutar: python run.py
echo.
echo Presiona Enter para ejecutar la aplicacion...
pause >nul

REM Ejecutar la aplicacion
python run.py