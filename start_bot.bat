@echo off
REM X Automation Bot - Startup Script
REM This script installs requirements and starts the application

echo ========================================
echo X Automation Bot - Startup Script
echo ========================================
echo.

REM Change to script directory
cd /d "%~dp0"

REM Check if Python is installed
echo [1/6] Checking Python installation...
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Python is not installed or not in PATH
    echo Please install Python from https://www.python.org/downloads/
    echo Make sure to check "Add Python to PATH" during installation
    pause
    exit /b 1
)
echo ✓ Python is installed
echo.

REM Check if pip is installed
echo [2/6] Checking pip installation...
pip --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: pip is not installed
    echo Attempting to install pip...
    python -m ensurepip --upgrade
    if %errorlevel% neq 0 (
        echo Failed to install pip. Please install it manually.
        pause
        exit /b 1
    )
)
echo ✓ pip is installed
echo.

REM Install/Update requirements
echo [3/6] Installing Python packages...
echo This may take a few minutes on first run...
pip install -r requirements.txt --quiet --disable-pip-version-check
if %errorlevel% neq 0 (
    echo WARNING: Some packages may have failed to install
    echo Continuing anyway...
)
echo ✓ Python packages installed
echo.

REM Install Playwright browsers
echo [4/6] Installing Playwright browsers...
echo This may take a few minutes on first run...
playwright install chromium --with-deps >nul 2>&1
if %errorlevel% neq 0 (
    echo WARNING: Playwright browser installation may have failed
    echo Trying alternative installation method...
    python -m playwright install chromium
)
echo ✓ Playwright browsers installed
echo.

REM Check if .env file exists
echo [5/6] Checking configuration...
if not exist ".env" (
    echo WARNING: .env file not found!
    if exist ".env.example" (
        echo Creating .env from .env.example...
        copy ".env.example" ".env" >nul
        echo.
        echo ========================================
        echo IMPORTANT: Configure your credentials!
        echo ========================================
        echo Please edit the .env file and add your:
        echo   - X (Twitter) username
        echo   - X (Twitter) password
        echo   - OpenAI API key
        echo.
        echo Opening .env file for editing...
        notepad .env
        echo.
        echo After saving your credentials, press any key to continue...
        pause >nul
    ) else (
        echo ERROR: .env.example file not found!
        echo Please create a .env file with your credentials.
        pause
        exit /b 1
    )
) else (
    echo ✓ Configuration file (.env) found
)
echo.

REM Check if config.json exists
if not exist "config.json" (
    echo WARNING: config.json not found!
    echo Creating default configuration...
    echo { > config.json
    echo   "keywords": ["AI", "technology"], >> config.json
    echo   "scroll_count": 5, >> config.json
    echo   "post_replies": false, >> config.json
    echo   "min_scroll_delay": 3, >> config.json
    echo   "max_scroll_delay": 8, >> config.json
    echo   "min_action_delay": 0.5, >> config.json
    echo   "max_action_delay": 2.5, >> config.json
    echo   "debug_mode": true, >> config.json
    echo   "max_reply_attempts": 3 >> config.json
    echo } >> config.json
    echo ✓ Default configuration created
) else (
    echo ✓ Configuration file (config.json) found
)
echo.

REM Set environment encoding for Windows
set PYTHONIOENCODING=utf-8

REM Start the application
echo [6/6] Starting X Automation Bot...
echo.
echo ========================================
echo Opening Streamlit Control Panel...
echo ========================================
echo.
echo The web interface will open in your browser at:
echo http://localhost:8501
echo.
echo To stop the application, press Ctrl+C in this window
echo or close this window.
echo.
echo ========================================
echo.

REM Start Streamlit
streamlit run streamlit_app.py

REM If Streamlit exits, pause to show any error messages
if %errorlevel% neq 0 (
    echo.
    echo ========================================
    echo Application stopped with errors
    echo ========================================
    pause
)
