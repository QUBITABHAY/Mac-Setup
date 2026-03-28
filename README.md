# Mac Setup

**Last Updated:** March 2026 | **macOS Version:** 26.3.1 (Latest)

## Your Current System

✅ **Installed & Active:**

- **Editors:** VS Code, IntelliJ IDEA, GoLand, Zed
- **Languages:** Python (3.11, 3.12), Node (v24.4.1), Ruby (via rbenv), Go, Rust, PHP, Java
- **Runtime:** Docker, Docker Machine, Vagrant, Multipass
- **Databases:** MySQL, PostgreSQL, MongoDB, Redis
- **Communication:** Discord, Slack, Whatsapp
- **Shell/Terminal:** zsh 5.9 (+ Warp available as modern alternative)
- **Tools:** Git (2.53.0), AWS CLI, Azure CLI, Raycast

---

## Installation Script

One unified script to install all tools by category:

**`install.sh`** - Interactive installer with multiple options:
- **Option 0**: Quick Install (essentials) ⚡ Recommended for new setup (~5 min)
  - Installs: Git, Python, Node, Rust, Docker, AWS/Azure CLI, and essential apps
- **Option 1**: All tools (~15-30 min)
- **Options 2-8**: Individual categories (Languages, Databases, CLI tools, etc.)
- Supports multiple selections (comma-separated)

**Usage:**
```bash
bash install.sh                # Choose what to install interactively
bash install.sh < <(echo "0")  # Quick install (essentials only)
```

---

## A foreword

This is my personal Mac setup reference for when I'm configuring a new Mac. I'm not an app enthusiast—I just keep track of what works for me. These are the apps and tools I use on a daily basis, the ones that have proven useful over time. None of the recommendations below were sponsored. If you find this helpful and want to use it for your own setup, feel free to refer to it.

⭐️ Personal Recommendation

🏆️ Must Have

💰️ Paid

🔄 Subscription

❤️ Free

🔑️ Free Prepetual Trial / Freemeium

🛍️ Ad Supported

## Software

### Recording & Media

**✅ You Have:**

- OBS: Open Broadcaster Software (screen recording) https://obsproject.com/ ⭐️ 🏆️ | ❤️
- VLC: Powerful video player https://www.videolan.org/index.html ❤️
- CopyClip: Clipboard manager https://apps.apple.com/us/app/copyclip-clipboard-history/id595191960?mt=12 ⭐️ | ❤️

### Productivity

**✅ You Have:**

- Notion: Advanced notetaking app https://www.notion.so/product ⭐️ 🏆️ | ❤️ or 💰️🔄
- Raycast: Clipboard history + productivity & command palette https://www.raycast.app/ ⭐️ 🏆️ | ❤️ or 💰️

### Communication

**✅ You Have:** Discord, Slack, Whatsapp

### Browsers

**✅ You Have:** Tor, Brave Browser, Google Chrome

### Development

**✅ You Have:** VS Code, Zed, IntelliJ IDEA, GoLand, Docker, Postman, MongoDB Compass, Multipass, Antigravity, UTM

- VS Code: Text editor https://code.visualstudio.com/ ⭐️ 🏆️ | ❤️
- Zed: Modern text editor https://zed.dev/ ⭐️ 🏆️ | ❤️
- IntelliJ IDEA: Java / Kotlin IDE https://www.jetbrains.com/idea/ ⭐️ 🏆️ | 🔑️ or 💰️💰️💰️
- GoLand: Go IDE https://www.jetbrains.com/go/ ⭐️ 🏆️ | 💰️💰️💰️
- Docker: Docker for desktop https://www.docker.com/products/docker-desktop/ ⭐️ 🏆️ | ❤️
- Postman: API platform https://www.postman.com/ ⭐️ 🏆️ | ❤️ or 💰️🔄
- Antigravity: Development utility https://www.antigravity.zone/ | ❤️
- MongoDB Compass: MongoDB GUI https://www.mongodb.com/products/compass ✅ | ❤️
- Multipass: Ubuntu VMs https://multipass.run/ ✅ | ❤️
- Warp: Modern terminal with IDE-like features (alternative to iTerm2) https://www.warp.dev/ ⭐️ | 🔑️ or 💰️
- UTM: Virtual machine emulator https://mac.getutm.app/ ✅ | ❤️

### Utilities

**✅ You Have:** Raycast, Mac Mouse Fix, Soduto

- Raycast: Command palette & productivity https://www.raycast.app/ ⭐️ 🏆️ | ❤️ or 💰️
- Mac Mouse Fix: Better mouse driver https://macmousefix.com/ ⭐️ | ❤️
- Soduto: Android device integration https://github.com/ankitpopli/Soduto ✅ | ❤️

## Command Line

### XCode Command Line Tools

- XCode Command Line Tools: Essential tools `xcode-select --install`

### Homebrew

- Homebrew: Command line applications manager https://brew.sh/

#### Commands

- List user installed packages: `brew leaves`
- List user installed packages and their dependencies: `brew leaves | xargs brew deps --installed --for-each | sed "s/^.*:/$(tput setaf 4)&$(tput sgr0)/"`
- List user installed cask packages and their dependencies: `brew list --cask`

#### Packages (✅ = Installed on your system)

**Package Managers & Languages:**

- ✅ ruby-install: Ruby version manager
- ✅ rbenv: Ruby environment manager
- ✅ chruby: Ruby switcher
- ✅ python@3.12: Python 3.12
- ✅ python@3.11: Python 3.11
- ✅ nvm: Node version manager (v24.4.1)
- ✅ rust: Rust language
- ✅ git: Git version control (2.53.0)
- ✅ git-lfs: Git Large File Storage

**Development & Build Tools:**

- ✅ cmake: Build system
- ✅ gradle: Gradle dependency management
- ✅ maven: Maven build tool
- ✅ ninja: Build system
- ✅ llvm: LLVM compiler toolchain

**Databases & Services:**

- ✅ mysql: MySQL database
- ✅ mongodb-community: MongoDB
- ✅ redis: Redis cache
- ✅ postgresql: PostgreSQL database
- ✅ nginx: Web server

**CLI Tools & Utilities:**

- ✅ wget: Internet file retriever
- ✅ tree: List directory trees
- ✅ the_silver_searcher: Fast file search
- ✅ htop: System monitor
- ✅ watch: Periodically execute command
- ✅ yajl: JSON manipulation

**Fun Tools:**

- ✅ cmatrix: Matrix effect in terminal
- ✅ cowsay: ASCII cow says things
- ✅ fortune: Random fortunes
- ✅ figlet: ASCII art text
- ✅ lolcat: Rainbow terminal output
- ✅ sl: Choo-choo train (typo correction!)

**DevOps & Cloud:**

- ✅ awscli: AWS CLI
- ✅ azure-cli: Azure CLI
- ✅ cloudflared: Cloudflare CLI
- ✅ docker: Docker CLI
- ✅ docker-machine-driver-vmware: Docker VMware driver

**Modern Tools:**

- ✅ uv: Fast Python package installer
- ✅ ollama: Local AI/LLM runner
- ✅ yq: YAML document processor

### Shell & Terminal

- **Status:** ✅ zsh 5.9 (plain setup)
- **Modern Terminal:** Warp as iTerm2 alternative https://www.warp.dev/

## Browser Extensions

**✅ You Have:** Brave Browser (no specific extensions mentioned)

## Custom Configs

(You're using standard macOS defaults with zsh terminal)

## VS Code Extensions (2026 Updated)

**Essential (2021+):**

- Copilot & Copilot Chat: AI-powered code assistant ⭐️ 🏆️ | 💰️
- Pylance: Python language server (type checking, performance) 🏆️ | ❤️
- Python by Microsoft: Python language support 🏆️ | ❤️
- ESLint by Dirk Baeumer: ESLint JavaScript integration 🏆️ | ❤️
- Prettier - Code formatter by Prettier: Code formatter 🏆️ | ❤️
- GitLens--Git supercharged by Eric Anidui: Add advanced Git capabilities ⭐️ 🏆️ | ❤️
- Git Graph: Git branch visualization ⭐️ | ❤️

**Code Quality & Formatting:**

- Auto Close Tag by Jun Han: Automatically add html/xml closing tags | ❤️
- Auto Rename Tag by Jun Han: Automatically rename paired html/xml tags | ❤️
- Bracket Pair Colorizer 2 by CoenraadS: Better bracket colorization | ❤️
- Rainbow Brackets: Enhanced bracket highlighting | ❤️
- indent-rainbow by oderwat: Add colors to different indentations | ❤️
- Better Comments: Categorize comments with colors | ❤️
- Error Lens: Show errors inline | ❤️
- Code Spell Checker: Spell checking | ❤️

**Productivity:**

- Postman: API platform integration | ❤️
- Paste JSON as Code by quicktype: Copy JSON and generate types | ❤️

**UI & Themes:**

- vscode-icons by VSCode Icons Team: Icons for VS Code ⭐️ 🏆️ | ❤️
- Dracula Official: Popular dark theme | ❤️
- Nord: Cool arctic theme | ❤️
- One Dark Pro: VS Code theme | ❤️
- GitHub Theme: Official GitHub theme | ❤️

**File & Navigation:**

- Path Intellisense: Autocomplete file paths | ❤️
- Project Manager: Switch between projects | ❤️
- Folders Plus: Custom folder icons | ❤️

**Language Support:**

- JavaScript (ES6) code snippets by charalampos karypidis | ❤️
- TypeScript Vue Plugin: Vue + TypeScript support | ❤️
- Go by Go Team at Google: Go language support ⭐️ 🏆️ | ❤️
- Rust Analyzer: Rust language server ⭐️ | ❤️

**Dev Tools:**

- Live Server by Ritwick Dey: Local development server | ❤️
- Docker by Microsoft: Docker container management ⭐️ | ❤️
- Remote - SSH: Edit remote files over SSH ⭐️ | ❤️
- Text Power Tools by Daniel Tar: Powerful text manipulation | ❤️

## JetBrains IDE Plugins (✅ IntelliJ IDEA & GoLand installed)

**Essential:**

- Rainbow Brackets: Color code matching brackets https://plugins.jetbrains.com/plugin/10080-rainbow-brackets/ ⭐️ 🏆️
- Material Theme UI: Material Design theme https://plugins.jetbrains.com/plugin/8006-material-theme-ui/ ⭐️
- Atom Material Icons: Material icons pack https://plugins.jetbrains.com/plugin/10044-atom-material-icons/
- GitHub Copilot: AI code assistant https://plugins.jetbrains.com/plugin/17718-github-copilot/ ⭐️
- Nyan Progress Bar: Fun progress bar https://plugins.jetbrains.com/plugin/8575-nyan-progress-bar/ | ❤️

**Language-Specific:**

- Kotlin: Kotlin language support https://plugins.jetbrains.com/plugin/6954-kotlin/ (built-in with IntelliJ)
- Go: Go language support (built-in with GoLand)
- Python: Python support (built-in with PyCharm, available for IntelliJ)

**Productivity:**

- .ignore: .gitignore file support https://plugins.jetbrains.com/plugin/7495--ignore/ ⭐️
- IdeaVim: Vim keybindings https://plugins.jetbrains.com/plugin/164-ideavim/
- Key Promoter X: Learn IDE shortcuts https://plugins.jetbrains.com/plugin/9792-key-promoter-x/
- SonarLint: Code quality analysis https://plugins.jetbrains.com/plugin/7973-sonarlint/ ⭐️
- CheckStyle: CheckStyle integration https://plugins.jetbrains.com/plugin/1065-checkstyle-idea/

### Setup Recommendations for You:

1. **Terminal**: Keep zsh, consider installing Starship for better prompt
2. **Shell**: Set up Oh My Zsh or use plain zsh with aliases
3. **Package Manager**: Your `brew` setup is excellent
4. **Node**: v24.4.1 is great, consider fnm if you switch versions often
5. **Python**: Having 3.11 and 3.12 is perfect, consider uv for faster installs

---

## Quick Status Check

Run these to verify your setup:

```bash
# Check system
sw_vers
uname -m  # Should show arm64 for Apple Silicon

# Check key tools
git --version
docker --version
node --version
python3 --version
ruby --version
go version
rustc --version

# List what you have
brew leaves | wc -l  # Count brew packages
brew list --cask | wc -l  # Count GUI apps
```

---

**Note:** Use `brew install` for better package management instead of global npm installs.
