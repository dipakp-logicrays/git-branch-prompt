# Git Branch Prompt

A lightweight bash utility that displays the current Git branch name in your terminal prompt with color-coded formatting.

[![Get it from the Snap Store](https://snapcraft.io/static/images/badges/en/snap-store-black.svg)](https://snapcraft.io/git-branch-prompt)

## Features

- Automatically detects and displays the current Git branch
- Color-coded prompt for better visibility:
  - Username in **green**
  - Working directory in **blue**
  - Git branch in **yellow**
- Clean, minimal prompt when outside Git repositories
- Easy one-command install and uninstall
- No dependencies required

## Preview

```
user:/path/to/project (main)$
```

## Installation

### From Snap Store

```bash
sudo snap install git-branch-prompt --classic
git-branch-prompt.install
source ~/.bashrc
```

### Manual Installation

1. Clone this repository:
   ```bash
   git clone https://github.com/YOUR_USERNAME/git-branch-prompt.git
   cd git-branch-prompt
   ```

2. Run the install script:
   ```bash
   ./scripts/install-prompt
   source ~/.bashrc
   ```

## Uninstallation

### Snap

```bash
git-branch-prompt.uninstall
source ~/.bashrc
sudo snap remove git-branch-prompt
```

### Manual

```bash
./scripts/uninstall-prompt
source ~/.bashrc
```

## Customization

After installation, you can customize the prompt by editing your `~/.bashrc`. Look for the `# >>> git-branch-prompt start >>>` section.

### Show hostname

To include the hostname in your prompt, find this line in `~/.bashrc`:

```bash
PS1="${GREEN}\u${NO_COLOR}:${BLUE}\w${NO_COLOR} ${YELLOW}\$(parse_git_branch)${NO_COLOR}\$ "
```

And replace it with:

```bash
PS1="${GREEN}\u@\h${NO_COLOR}:${BLUE}\w${NO_COLOR} ${YELLOW}\$(parse_git_branch)${NO_COLOR}\$ "
```

### Change colors

Modify the color variables to your preference:

```bash
RED="\[\033[0;31m\]"
YELLOW="\[\033[0;33m\]"
GREEN="\[\033[0;32m\]"
BLUE="\[\033[0;34m\]"
NO_COLOR="\[\033[0m\]"
```

## Building from Source

```bash
# Install snapcraft if not already installed
sudo snap install snapcraft --classic

# Build the snap
cd git-branch-prompt
snapcraft

# Install locally for testing
sudo snap install git-branch-prompt_1.0.0_amd64.snap --classic --dangerous
```

## License

MIT License - see [LICENSE](LICENSE) for details.

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.
