# How to Create a Custom Snap Package and Upload to Snap Store

A complete guide to creating, building, and publishing your own Snap package.

## Table of Contents

1. [Prerequisites](#prerequisites)
2. [Project Structure](#project-structure)
3. [Creating the Snap Package](#creating-the-snap-package)
4. [Building the Snap](#building-the-snap)
5. [Testing Locally](#testing-locally)
6. [Publishing to GitHub](#publishing-to-github)
7. [Publishing to Snap Store](#publishing-to-snap-store)
8. [Classic Confinement Request](#classic-confinement-request)

---

## Prerequisites

### Install Required Tools

```bash
# Install Snapcraft
sudo snap install snapcraft --classic

# Install LXD (optional, for containerized builds)
sudo snap install lxd
sudo lxd init --auto
sudo usermod -aG lxd $USER
newgrp lxd

# Install Git
sudo apt install git
```

### Create Snapcraft Account

1. Go to https://snapcraft.io/
2. Click "Sign in" and create an Ubuntu One account
3. Login via terminal:
   ```bash
   snapcraft login
   ```

---

## Project Structure

A typical Snap package has this structure:

```
my-snap-package/
├── snap/
│   └── snapcraft.yaml      # Main configuration file
├── scripts/                 # Your application scripts
│   ├── main-script.sh
│   ├── install-script
│   └── uninstall-script
├── src/                     # Source code (if applicable)
├── .gitignore
├── LICENSE
└── README.md
```

---

## Creating the Snap Package

### Step 1: Create Directory Structure

```bash
mkdir -p my-snap-package/snap
mkdir -p my-snap-package/scripts
cd my-snap-package
```

### Step 2: Create snapcraft.yaml

The `snapcraft.yaml` file is the heart of your Snap package. Create it at `snap/snapcraft.yaml`:

```yaml
name: my-snap-package
title: My Snap Package
version: '1.0.0'
summary: Short description of your package (max 79 characters)
description: |
  A longer description of your package.

  Features:
  - Feature 1
  - Feature 2
  - Feature 3

  Usage:
    my-snap-package.install
    my-snap-package.uninstall

license: MIT

# Base snap to build on (core22 = Ubuntu 22.04)
base: core22

# Build quality level
grade: stable  # or 'devel' for development versions

# Confinement level
confinement: strict  # Options: strict, devmode, classic

# Supported architectures
architectures:
  - build-on: amd64
  - build-on: arm64

# Applications/commands exposed by this snap
apps:
  install:
    command: bin/install-script
  uninstall:
    command: bin/uninstall-script
  run:
    command: bin/main-script.sh

# Build instructions
parts:
  scripts:
    plugin: dump
    source: scripts/
    organize:
      main-script.sh: bin/main-script.sh
      install-script: bin/install-script
      uninstall-script: bin/uninstall-script
```

### Step 3: Understanding Key Fields

| Field | Description |
|-------|-------------|
| `name` | Unique identifier (lowercase, hyphens allowed) |
| `title` | Display name in Snap Store |
| `version` | Semantic version (e.g., 1.0.0) |
| `summary` | One-line description (max 79 chars) |
| `description` | Full description with features and usage |
| `base` | Ubuntu version to build on (core22, core20, core18) |
| `grade` | `stable` for production, `devel` for testing |
| `confinement` | Security level (see below) |

### Step 4: Understanding Confinement

| Type | Description | Use Case |
|------|-------------|----------|
| `strict` | Full sandbox, limited access | Most apps |
| `devmode` | No restrictions, for development | Testing |
| `classic` | Full system access | System tools, needs approval |

### Step 5: Create Your Scripts

Make sure all scripts are executable and have proper permissions:

```bash
chmod 755 scripts/*
```

**Important:** Scripts must be world-readable (`chmod 755`) for Snap packaging.

---

## Building the Snap

### Option 1: Destructive Mode (Direct Build)

Builds directly on your system (faster, no container):

```bash
cd my-snap-package
snapcraft pack --destructive-mode
```

### Option 2: LXD Container (Isolated Build)

Builds in an isolated container (cleaner, reproducible):

```bash
cd my-snap-package
snapcraft
```

### Option 3: Multipass VM

Uses a VM for building:

```bash
snapcraft --use-lxd=false
```

### Build Output

After successful build, you'll have:
```
my-snap-package_1.0.0_amd64.snap
```

### Clean Build Artifacts

```bash
# Clean everything
snapcraft clean

# Or manually remove
rm -rf parts/ prime/ stage/ *.snap
```

---

## Testing Locally

### Install Your Snap

```bash
# Install with --dangerous flag (for local snaps)
sudo snap install my-snap-package_1.0.0_amd64.snap --dangerous

# For classic confinement
sudo snap install my-snap-package_1.0.0_amd64.snap --dangerous --classic

# For devmode confinement
sudo snap install my-snap-package_1.0.0_amd64.snap --dangerous --devmode
```

### Test Commands

```bash
# Run your snap commands
my-snap-package.install
my-snap-package.run
my-snap-package.uninstall
```

### Check Snap Info

```bash
snap info my-snap-package
```

### Remove Snap

```bash
sudo snap remove my-snap-package
```

---

## Publishing to GitHub

### Step 1: Initialize Git Repository

```bash
cd my-snap-package
git init
```

### Step 2: Create .gitignore

```bash
cat > .gitignore << 'EOF'
# Snap build artifacts
*.snap
*.snap-build
parts/
prime/
stage/

# Editor files
*.swp
*.swo
*~
.vscode/
.idea/

# OS files
.DS_Store
Thumbs.db
EOF
```

### Step 3: Create README.md

```bash
cat > README.md << 'EOF'
# My Snap Package

Description of your package.

## Installation

```bash
sudo snap install my-snap-package --classic
```

## Usage

```bash
my-snap-package.install
my-snap-package.uninstall
```

## Building from Source

```bash
snapcraft pack --destructive-mode
sudo snap install my-snap-package_1.0.0_amd64.snap --dangerous --classic
```

## License

MIT License
EOF
```

### Step 4: Create LICENSE File

```bash
cat > LICENSE << 'EOF'
MIT License

Copyright (c) 2025 Your Name

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
EOF
```

### Step 5: Configure Git Identity

```bash
git config user.email "your-email@example.com"
git config user.name "Your Name"
```

### Step 6: Create Initial Commit

```bash
git add .
git commit -m "Initial commit: my-snap-package"
```

### Step 7: Create GitHub Repository

1. Go to https://github.com/new
2. Create repository with the same name as your snap
3. Don't initialize with README (you already have one)

### Step 8: Push to GitHub

```bash
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/my-snap-package.git
git push -u origin main
```

---

## Publishing to Snap Store

### Step 1: Login to Snapcraft

```bash
snapcraft login
```

### Step 2: Register Your Snap Name

```bash
snapcraft register my-snap-package
```

**Note:** Snap names must be unique across the entire Snap Store.

### Step 3: Check Login Status

```bash
snapcraft whoami
```

### Step 4: Upload to Snap Store

```bash
# Upload and release to stable channel
snapcraft upload my-snap-package_1.0.0_amd64.snap --release=stable

# Or upload to edge channel for testing
snapcraft upload my-snap-package_1.0.0_amd64.snap --release=edge
```

### Step 5: Check Status

```bash
# Check release status
snapcraft status my-snap-package

# Check all revisions
snapcraft revisions my-snap-package
```

### Step 6: Release to Different Channels

```bash
# Release revision 1 to stable
snapcraft release my-snap-package 1 stable

# Release to multiple channels
snapcraft release my-snap-package 1 stable,candidate,beta,edge
```

### Snap Store Channels

| Channel | Purpose |
|---------|---------|
| `edge` | Latest development builds |
| `beta` | Beta testing |
| `candidate` | Release candidates |
| `stable` | Production releases |

---

## Classic Confinement Request

If your snap needs `classic` confinement, you must request approval.

### Step 1: Create Forum Post

Go to: https://forum.snapcraft.io/c/store-requests/classic-confinement/26

### Step 2: Post Template

```markdown
## Classic confinement request: my-snap-package

**Name:** my-snap-package
**Publisher:** your-username

### Summary
Brief description of what your snap does.

### Why classic confinement is needed
- Reason 1 (e.g., needs to access ~/.bashrc)
- Reason 2 (e.g., needs to access system files outside sandbox)
- Reason 3 (e.g., no suitable interface available)

### Security considerations
Explain what your snap accesses and why it's safe.
```

### Step 3: Wait for Review

The Snap Store team will review your request. This typically takes a few days.

### Step 4: Release After Approval

Once approved:

```bash
snapcraft release my-snap-package 1 stable
```

---

## Common Issues and Solutions

### Issue: Permission Denied on Scripts

```bash
# Fix permissions
chmod 755 scripts/*
```

### Issue: LXD Permission Error

```bash
# Add user to lxd group
sudo usermod -aG lxd $USER
newgrp lxd

# Or use destructive mode
snapcraft pack --destructive-mode
```

### Issue: Snap Name Already Taken

Choose a different unique name for your snap.

### Issue: Build Fails

```bash
# Clean and rebuild
snapcraft clean
snapcraft pack --destructive-mode
```

---

## Useful Commands Reference

| Command | Description |
|---------|-------------|
| `snapcraft` | Build snap in container |
| `snapcraft pack --destructive-mode` | Build snap directly |
| `snapcraft clean` | Clean build artifacts |
| `snapcraft login` | Login to Snap Store |
| `snapcraft whoami` | Check login status |
| `snapcraft register NAME` | Register snap name |
| `snapcraft upload FILE --release=CHANNEL` | Upload and release |
| `snapcraft status NAME` | Check release status |
| `snapcraft revisions NAME` | List all revisions |
| `snapcraft release NAME REV CHANNEL` | Release to channel |
| `snap install NAME` | Install a snap |
| `snap remove NAME` | Remove a snap |
| `snap info NAME` | Show snap info |

---

## Resources

- [Snapcraft Documentation](https://snapcraft.io/docs)
- [Snapcraft YAML Reference](https://snapcraft.io/docs/snapcraft-yaml-reference)
- [Snap Confinement](https://snapcraft.io/docs/snap-confinement)
- [Classic Confinement Requests](https://forum.snapcraft.io/c/store-requests/classic-confinement/26)
- [Snapcraft Forum](https://forum.snapcraft.io/)

---

## Example: git-branch-prompt

This guide was created while building the `git-branch-prompt` snap package.

**Repository:** https://github.com/YOUR_USERNAME/git-branch-prompt

**Snap Store:** https://snapcraft.io/git-branch-prompt

```bash
# Install
sudo snap install git-branch-prompt --classic
git-branch-prompt.install
source ~/.bashrc

# Uninstall
git-branch-prompt.uninstall
source ~/.bashrc
sudo snap remove git-branch-prompt
```

---

*Last updated: January 2025*
