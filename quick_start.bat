@echo off
REM X Automation Bot - Quick Start (Skip installation checks)
REM Use this after first-time setup for faster startup

echo ========================================
echo X Automation Bot - Quick Start
echo ========================================
echo.

REM Change to script directory
cd /d "%~dp0"

REM Set environment encoding
set PYTHONIOENCODING=utf-8

REM Start the application
echo Starting Streamlit Control Panel...
echo Web interface will open at: http://localhost:8501
echo.
echo Press Ctrl+C to stop the application
echo ========================================
echo.

streamlit run streamlit_app.py
