@echo off
echo ===================================================
echo PaperBanana Windows Setup Script
echo ===================================================

echo.
echo Checking for uv installation...
where uv >nul 2>nul
if %errorlevel% neq 0 (
    echo uv is not installed. Please install it first from https://docs.astral.sh/uv/getting-started/installation/
    echo You can usually install it via PowerShell: powershell -ExecutionPolicy ByPass -c "irm https://astral.sh/uv/install.ps1 | iex"
    pause
    exit /b 1
)

echo.
echo Creating virtual environment (.venv)...
uv venv

echo.
echo Installing Python 3.12 via uv...
uv python install 3.12

echo.
echo Installing requirements...
uv pip install -r requirements.txt

echo.
echo ===================================================
echo Setup Complete!
echo ===================================================
echo To run PaperBanana:
echo 1. Duplicate configs\model_config.template.yaml to configs\model_config.yaml and add your API keys.
echo 2. Activate the virtual environment: .venv\Scripts\activate
echo 3. Start the Gradio Web App: python app.py
echo    OR Start the Streamlit Demo: streamlit run demo.py
echo.
pause
