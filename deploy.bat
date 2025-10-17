@echo off
echo 🚀 MERN CRUD Boilerplate Deployment Script
echo ==========================================

REM Check if Node.js is installed
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Node.js is not installed. Please install Node.js first.
    pause
    exit /b 1
)

REM Check if npm is installed
npm --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ npm is not installed. Please install npm first.
    pause
    exit /b 1
)

echo ✅ Node.js and npm are installed

REM Setup environment files
echo 📝 Setting up environment files...

if not exist "server\.env" (
    if exist "server\env.example" (
        copy "server\env.example" "server\.env"
        echo ✅ Created server\.env from example
    ) else (
        echo ⚠️  No server\env.example found. Please create server\.env manually
    )
) else (
    echo ⚠️  server\.env already exists
)

if not exist "client\.env" (
    if exist "client\env.example" (
        copy "client\env.example" "client\.env"
        echo ✅ Created client\.env from example
    ) else (
        echo ⚠️  No client\env.example found. Please create client\.env manually
    )
) else (
    echo ⚠️  client\.env already exists
)

REM Install dependencies
echo 📦 Installing dependencies...

call npm install
if %errorlevel% neq 0 (
    echo ❌ Failed to install root dependencies
    pause
    exit /b 1
)
echo ✅ Root dependencies installed

cd server
call npm install
if %errorlevel% neq 0 (
    echo ❌ Failed to install server dependencies
    pause
    exit /b 1
)
echo ✅ Server dependencies installed

cd ..\client
call npm install
if %errorlevel% neq 0 (
    echo ❌ Failed to install client dependencies
    pause
    exit /b 1
)
echo ✅ Client dependencies installed

cd ..

echo.
echo 🎉 Setup complete!
echo.
echo 📋 Next steps:
echo 1. Edit server\.env with your MongoDB URI and JWT secret
echo 2. Edit client\.env with your API URL
echo 3. Install Railway CLI: npm install -g @railway/cli
echo 4. Install Vercel CLI: npm install -g vercel
echo 5. Run deployment commands:
echo    - Backend: cd server ^&^& railway up
echo    - Frontend: cd client ^&^& vercel --prod
echo.
echo 📚 Check DEPLOYMENT.md for detailed instructions
echo.
pause
