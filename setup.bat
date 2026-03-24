@echo off
echo ========================================
echo COwork Sintra Website Setup
echo ========================================
echo.

echo Checking if Node.js is installed...
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo Node.js is not installed!
    echo.
    echo Please install Node.js from https://nodejs.org/
    echo Download the LTS version and run the installer.
    echo.
    echo After installation, restart this script.
    pause
    exit /b 1
)

echo Node.js is installed!
echo.

echo Installing dependencies...
npm install
if %errorlevel% neq 0 (
    echo Failed to install dependencies!
    pause
    exit /b 1
)

echo.
echo Dependencies installed successfully!
echo.

echo Setting up environment variables...
if not exist .env.local (
    copy env.example .env.local
    echo Created .env.local file
    echo.
    echo IMPORTANT: Please edit .env.local and add your email configuration
    echo.
    echo Required variables:
    echo - SMTP_USER: Your email address
    echo - SMTP_PASS: Your email password or app password
    echo - CONTACT_EMAIL: Where to receive contact form submissions
    echo.
) else (
    echo .env.local already exists
)

echo.
echo ========================================
echo Setup complete!
echo ========================================
echo.
echo To start the development server, run:
echo npm run dev
echo.
echo Then open http://localhost:3000 in your browser
echo.
pause






