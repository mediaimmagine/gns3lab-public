@echo off
REM ============================================
REM GNS3 Security Lab - GitHub Push Script
REM ============================================
REM This script helps you push to GitHub easily
REM ============================================

echo.
echo ============================================
echo   GNS3 Security Lab - GitHub Push Helper
echo ============================================
echo.

REM Check if git is installed
git --version >nul 2>&1
if errorlevel 1 (
    echo [ERROR] Git is not installed or not in PATH
    echo Please install Git from: https://git-scm.com/
    pause
    exit /b 1
)

echo [OK] Git is installed
echo.

REM Check if repository is initialized
if not exist ".git" (
    echo [ERROR] Git repository not initialized
    echo Run: git init
    pause
    exit /b 1
)

echo [OK] Git repository is initialized
echo.

REM Show current status
echo Current repository status:
echo -------------------------------------------
git status --short
echo -------------------------------------------
echo.

REM Check if remote is configured
git remote -v | findstr "origin" >nul
if errorlevel 1 (
    echo [!] No remote repository configured
    echo.
    echo Please add your GitHub repository URL:
    echo.
    set /p GITHUB_URL="Enter GitHub repository URL: "
    
    if "!GITHUB_URL!"=="" (
        echo [ERROR] No URL provided
        pause
        exit /b 1
    )
    
    git remote add origin !GITHUB_URL!
    echo [OK] Remote 'origin' added
    echo.
) else (
    echo [OK] Remote repository is configured:
    git remote -v | findstr "origin"
    echo.
)

REM Ask for confirmation
echo.
echo Ready to push to GitHub!
echo.
set /p CONFIRM="Push now? (Y/N): "

if /i not "%CONFIRM%"=="Y" (
    echo Push cancelled.
    pause
    exit /b 0
)

echo.
echo Pushing to GitHub...
echo.

REM Rename branch to main if needed
git branch -M main

REM Push to GitHub
git push -u origin main

if errorlevel 1 (
    echo.
    echo [ERROR] Push failed!
    echo.
    echo Common solutions:
    echo 1. Check your GitHub credentials
    echo 2. Make sure the repository exists on GitHub
    echo 3. Try: gh auth login (if using GitHub CLI)
    echo 4. Generate Personal Access Token and use as password
    echo.
    pause
    exit /b 1
)

echo.
echo ============================================
echo [SUCCESS] Repository pushed to GitHub!
echo ============================================
echo.
echo Your repository is now available at:
git remote get-url origin
echo.
echo Next steps:
echo 1. Go to your GitHub repository
echo 2. Verify all files are there
echo 3. Clone on your new PC: git clone [url]
echo.
echo See SETUP_ON_NEW_PC.md for setup instructions!
echo.
pause

