# Quick GitHub Setup Guide

> **How to push this project to GitHub from your current PC**

---

## 📋 Prerequisites

- Git installed on your system
- GitHub account created
- This folder structure ready to push

---

## 🚀 Method 1: Using GitHub CLI (Recommended)

### Install GitHub CLI

**Windows (using winget):**
```powershell
winget install GitHub.cli
```

**Or download from:** https://cli.github.com/

### Authenticate and Push

```bash
# Navigate to project directory
cd C:\Users\rober\Documents\Cursor\duel\GNS3-Security-Lab

# Authenticate with GitHub
gh auth login
# Follow prompts to login

# Initialize git repository
git init

# Add all files
git add .

# Create initial commit
git commit -m "Initial commit: GNS3 Security Lab v1.0"

# Create repository on GitHub and push
gh repo create GNS3-Security-Lab --public --source=. --remote=origin --push
```

**Done! Your repository is now on GitHub!** 🎉

---

## 🛠️ Method 2: Manual Setup via Git

### Step 1: Create Repository on GitHub

1. Go to https://github.com
2. Click **+** → **New repository**
3. Name: `GNS3-Security-Lab`
4. Description: `Complete GNS3 security lab with real-time attack monitoring`
5. **Public** (or Private if preferred)
6. **DO NOT** initialize with README (we already have one)
7. Click **Create repository**

### Step 2: Initialize Local Repository

```bash
# Navigate to project directory
cd C:\Users\rober\Documents\Cursor\duel\GNS3-Security-Lab

# Initialize git repository
git init

# Add all files
git add .

# Create initial commit
git commit -m "Initial commit: GNS3 Security Lab v1.0"
```

### Step 3: Connect to GitHub

```bash
# Add remote (replace YOUR_USERNAME with your GitHub username)
git remote add origin https://github.com/YOUR_USERNAME/GNS3-Security-Lab.git

# Verify remote
git remote -v

# Push to GitHub
git branch -M main
git push -u origin main
```

**Enter your GitHub credentials when prompted.**

---

## 🔐 Method 3: Using SSH (Most Secure)

### Step 1: Generate SSH Key (if you don't have one)

```bash
# Generate SSH key
ssh-keygen -t ed25519 -C "your-email@example.com"

# Press Enter to accept default location
# Enter a passphrase (or leave empty)

# Copy public key to clipboard
# Windows:
type %USERPROFILE%\.ssh\id_ed25519.pub | clip

# Linux/Mac:
cat ~/.ssh/id_ed25519.pub | xclip -selection clipboard
```

### Step 2: Add SSH Key to GitHub

1. Go to https://github.com/settings/keys
2. Click **New SSH key**
3. Title: `My PC - GNS3 Lab`
4. Paste the public key
5. Click **Add SSH key**

### Step 3: Push Using SSH

```bash
# Navigate to project directory
cd C:\Users\rober\Documents\Cursor\duel\GNS3-Security-Lab

# Initialize git repository (if not done)
git init

# Add all files
git add .

# Commit
git commit -m "Initial commit: GNS3 Security Lab v1.0"

# Add remote using SSH (replace YOUR_USERNAME)
git remote add origin git@github.com:YOUR_USERNAME/GNS3-Security-Lab.git

# Push
git branch -M main
git push -u origin main
```

---

## ✅ Verify Your Repository

After pushing, check:

```
https://github.com/YOUR_USERNAME/GNS3-Security-Lab
```

You should see:
- ✅ README.md displayed on homepage
- ✅ All folders (docs, dashboard, scripts, configs)
- ✅ All documentation files
- ✅ LICENSE file
- ✅ Complete project structure

---

## 📥 Cloning on Your New PC

Once pushed to GitHub, on your **new PC** run:

```bash
# Clone the repository
git clone https://github.com/YOUR_USERNAME/GNS3-Security-Lab.git

# Navigate to the project
cd GNS3-Security-Lab

# Start following SETUP_ON_NEW_PC.md
cat SETUP_ON_NEW_PC.md
```

---

## 🔄 Keeping Repository Updated

### Making Changes

```bash
# Make changes to files

# Check what changed
git status

# Add specific files
git add filename.md

# Or add all changes
git add .

# Commit with descriptive message
git commit -m "docs: update troubleshooting section"

# Push to GitHub
git push
```

### Best Practices

**Commit messages format:**
```
<type>: <description>

Types:
- feat: New feature
- fix: Bug fix
- docs: Documentation changes
- chore: Maintenance tasks
```

**Examples:**
```bash
git commit -m "feat: add IDS integration guide"
git commit -m "fix: correct rsyslog configuration path"
git commit -m "docs: update quick start guide"
```

---

## 🏷️ Creating Releases

### Tag a Release

```bash
# Create annotated tag
git tag -a v1.0.0 -m "Release version 1.0.0 - Initial public release"

# Push tag to GitHub
git push origin v1.0.0

# Or push all tags
git push --tags
```

### Create GitHub Release

1. Go to your repository on GitHub
2. Click **Releases** → **Draft a new release**
3. Choose tag: `v1.0.0`
4. Release title: `v1.0.0 - GNS3 Security Lab Initial Release`
5. Description:
```markdown
## GNS3 Security Lab v1.0.0

### Features
- Complete 4-VM security lab topology
- Real-time web-based monitoring dashboard
- Automated setup scripts
- Comprehensive documentation

### What's Included
- Attacker VM (Kali Linux)
- Firewall (OPNsense)
- Victim VM (Metasploitable 2)
- Log Server with dashboard (Ubuntu)

### Getting Started
See [SETUP_ON_NEW_PC.md](SETUP_ON_NEW_PC.md) for complete setup instructions.

### Documentation
- Quick start guide (3-hour setup)
- Step-by-step checklist
- Attack scenarios
- Troubleshooting guide

**Full Changelog**: Initial release
```

6. Click **Publish release**

---

## 🔍 Common Git Issues

### Issue: "fatal: remote origin already exists"
```bash
# Remove existing remote
git remote remove origin

# Add new remote
git remote add origin https://github.com/YOUR_USERNAME/GNS3-Security-Lab.git
```

### Issue: Authentication Failed
```bash
# Use GitHub CLI
gh auth login

# Or generate Personal Access Token
# GitHub → Settings → Developer settings → Personal access tokens
# Use token as password when pushing
```

### Issue: Large Files
```bash
# If you accidentally added large VM files:
git rm --cached path/to/large/file
echo "*.vmdk" >> .gitignore
echo "*.iso" >> .gitignore
git add .gitignore
git commit -m "fix: remove large VM files, update gitignore"
```

---

## 📊 Repository Best Practices

### What to Include ✅
- ✅ Documentation (README, guides)
- ✅ Source code (Python, Shell scripts)
- ✅ Configuration examples
- ✅ LICENSE file
- ✅ .gitignore file
- ✅ Requirements.txt

### What to Exclude ❌
- ❌ VM disk images (.vmdk, .iso)
- ❌ GNS3 project files (too large)
- ❌ Log files
- ❌ Credentials/passwords
- ❌ Personal configurations
- ❌ Temporary files

**Note:** These are already in `.gitignore`!

---

## 🌟 Making Repository Attractive

### Add Topics

On GitHub:
1. Go to your repository
2. Click **⚙️ Settings**
3. Under "Topics", add:
   - `gns3`
   - `cybersecurity`
   - `network-security`
   - `penetration-testing`
   - `education`
   - `lab-environment`
   - `firewall`
   - `ids-ips`

### Add Repository Description

```
Complete GNS3 security lab with real-time attack monitoring, automated setup, and comprehensive documentation. Perfect for cybersecurity education and training.
```

### Add Website Link

```
https://github.com/YOUR_USERNAME/GNS3-Security-Lab
```

---

## 📢 Sharing Your Repository

### Share URL

```
https://github.com/YOUR_USERNAME/GNS3-Security-Lab
```

### Create Short Link

Use https://git.io/ or similar services

### Social Media

Share on:
- LinkedIn (for professional networking)
- Reddit (r/netsec, r/cybersecurity)
- Twitter (with #GNS3 #cybersecurity)
- Hacker News

---

## 🎯 Next Steps

After pushing to GitHub:

1. **Clone on new PC**: Follow `SETUP_ON_NEW_PC.md`
2. **Share with others**: Send them the GitHub URL
3. **Accept contributions**: Enable issues and PRs
4. **Keep updated**: Push changes regularly
5. **Create releases**: Version your improvements

---

## 📞 Need Help?

- **Git Issues**: https://docs.github.com/
- **GitHub CLI**: https://cli.github.com/manual/
- **Git Basics**: https://git-scm.com/book/

---

**Ready? Choose a method above and push to GitHub!** 🚀

---

*Last Updated: November 10, 2025*

