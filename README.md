# NixOS-From-Scratch — NixOS 26.11

A modular NixOS configuration built from scratch, with a focus on a clean
separation between system, user and hardware configuration.

The project provides a keyboard-oriented Wayland desktop based on Hyprland,
a comprehensive terminal environment, a LazyVim development environment,
optional local LLM integration and a shared configuration for multiple
physical machines and interactive regression VMs.

The configuration is primarily intended for personal use, but it can also
serve as a learning resource or as a starting point for your own NixOS
configuration.

## Repository Mirrors

- [GitHub](https://github.com/redterminal-org/NixOS-From-Scratch)
- [Codeberg](https://codeberg.org/fab/NixOS-From-Scratch)

## Table of Contents

- [Project Goals](#project-goals)
- [Disclaimer](#disclaimer)
- [Technical Overview](#technical-overview)
- [Repository Structure](#repository-structure)
- [Adapt the Configuration](#adapt-the-configuration)
- [NixOS Outputs](#nixos-outputs)
- [Ollama and Local LLM Integration](#ollama-and-local-llm-integration)
- [Regression VMs](#regression-vms)
- [Desktop Environment](#desktop-environment)
- [Key Bindings](#key-bindings)
- [Shell Environment](#shell-environment)
- [Packaged Software](#packaged-software)
- [Importing Private Data](#importing-private-data)
- [Reproducibility](#reproducibility)
- [Updating the System](#updating-the-system)
- [Feedback and Contributions](#feedback-and-contributions)
- [License](#license)

## Project Goals

- Maintain a modular and understandable NixOS configuration.
- Separate system, user and hardware-specific settings.
- Share as much configuration as possible between different machines.
- Prefer simple solutions over unnecessary complexity.
- Provide a keyboard-oriented desktop with a strong focus on CLI and TUI
  applications.
- Integrate development tools and optional local language models.
- Keep private data outside the repository and the Nix store.
- Test configuration changes in virtual machines before deploying them to
  physical systems.

## Disclaimer

**This project is primarily intended for personal use and learning purposes.**

It started as my first attempt at configuring NixOS and continues to evolve
as I learn more about Nix and NixOS.

Although the configuration can be used as a starting point, it is not intended
to be a universal, ready-to-use NixOS distribution.

Basic knowledge of NixOS installation is expected, including:

- Partitioning and formatting storage devices.
- Mounting filesystems during installation.
- Generating a hardware configuration with `nixos-generate-config`.
- Understanding the basic concepts of NixOS modules and flakes.

Review and adapt the configuration before installing it on your own hardware.

## Technical Overview

| Component | Configuration |
| --- | --- |
| Operating system | NixOS 26.11 |
| Architecture | x86_64-linux |
| Configuration management | Nix Flakes |
| User configuration | Home Manager |
| Window manager | Hyprland |
| Display manager | ly |
| Display protocol | Wayland |
| Theming | Stylix |
| Status bar | Waybar |
| Application launcher | Wofi |
| Notifications | SwayNC |
| Audio | PipeWire |
| Networking | NetworkManager |
| Default shell | Zsh |
| Shell framework | Oh My Zsh |
| Terminal emulator | Kitty |
| Editor | Neovim / LazyVim |
| Bootloader | systemd-boot |
| Local LLM runtime | Ollama (optional) |
| Virtualisation | QEMU |
| Password management | pass / pass-otp |
| Authentication | GnuPG / SSH |

### Flake Inputs

The flake uses the following inputs:

| Input | Source |
| --- | --- |
| nixpkgs | `NixOS/nixpkgs/nixos-26.11` |
| Home Manager | `nix-community/home-manager/release-26.11` |
| Stylix | `nix-community/stylix/release-26.11` |
| LazyVim | `pfassina/lazyvim-nix` |

Home Manager, Stylix and LazyVim follow the main nixpkgs input.

The exact revisions of the flake inputs are recorded in `flake.lock`.

### State Versions

Both `system.stateVersion` and `home.stateVersion` intentionally remain at
`26.05`.

These settings preserve compatibility defaults from the original installation.
They do not determine the currently installed NixOS or Home Manager version.

Do not change them simply because a newer NixOS release becomes available.

### Kernel Selection

The configuration automatically selects the latest versioned Linux kernel
package available in nixpkgs whose corresponding ZFS kernel module is not
marked as broken.

This allows the system to use a recent kernel while taking ZFS compatibility
into account.

The selection logic is implemented in `all.nix`.

## Repository Structure

The following is a simplified overview of the repository:

```text
.
├── flake.nix
├── flake.lock
├── all.nix
├── real.nix
├── vm.nix
├── home.nix
├── hosts/
│   ├── sleepy.nix
│   ├── sneezy.nix
│   ├── fatty.nix
│   └── grumpy.nix
├── hardware/
│   ├── sleepy.nix
│   ├── sneezy.nix
│   ├── fatty.nix
│   └── grumpy.nix
├── modules/
│   ├── system/
│   ├── desktop/
│   ├── hardware/
│   ├── development/
│   ├── services/
│   ├── packages/
│   ├── lazyvim/
│   ├── home-shell.nix
│   ├── home-ssh-gpg.nix
│   ├── home-private.nix
│   ├── home-applications.nix
│   ├── home-desktop.nix
│   ├── home-packages.nix
│   ├── root-home.nix
│   └── ollama.nix
└── config/
```

### Main Configuration Files

| File or directory | Purpose |
| --- | --- |
| `flake.nix` | Flake inputs and NixOS outputs |
| `flake.lock` | Locked revisions of flake inputs |
| `all.nix` | Shared system configuration |
| `real.nix` | Shared physical-machine configuration |
| `vm.nix` | Interactive regression VM configuration |
| `home.nix` | Main user's Home Manager configuration |
| `modules/root-home.nix` | Root user's Home Manager configuration |
| `hosts/` | Host-specific configuration |
| `hardware/` | Machine-specific hardware configuration |
| `modules/` | Functional configuration modules |
| `config/` | Application configuration files |

### Configuration Architecture

All NixOS outputs are constructed using the shared `mkNixos` function in
`flake.nix`.

The common configuration includes:

- Stylix.
- System modules imported through `all.nix`.
- Home Manager.
- The main user's Home Manager configuration.
- The root user's Home Manager configuration.

Physical machines additionally import their respective host modules, hardware
configurations and the shared `real.nix` configuration.

Virtual machines use `vm.nix` instead.

This structure avoids maintaining separate copies of the complete system
configuration for every machine.

## Adapt the Configuration

### Forking the Repository

If you want to maintain your own configuration based on this project, fork
the repository first.

This keeps your personal changes separate from the original repository and
makes it easier to incorporate future upstream changes.

Clone your fork and review the configuration before installing or rebuilding
your system.

### Locale and Keyboard Layout

The default configuration uses German localisation and keyboard settings.

Edit:

```text
modules/system/localization.nix
config/hypr/hyprland.lua
```

Review the following settings:

- `time.timeZone`
- `i18n.defaultLocale`
- `console.keyMap`
- Hyprland keyboard layout

### User Configuration

The default user is `daniel`, with the home directory `/home/daniel`.

To use a different username, review at least:

```text
flake.nix
home.nix
vm.nix
modules/system/user.nix
```

Adjust the corresponding username, home directory and Home Manager user
definitions.

Also check application configurations and scripts for user-specific paths.

### Hardware Configuration

Generate a hardware configuration using `nixos-generate-config` during the
installation process.

Add the generated hardware configuration as:

```text
hardware/<machine>.nix
```

Create a corresponding host module:

```text
hosts/<machine>.nix
```

A minimal physical-machine host module looks like this:

```nix
{
  imports = [
    ../real.nix
    ../hardware/my-machine.nix
  ];

  networking.hostName = "my-machine";
}
```

Review any additional hardware-specific settings, including the network host
ID where required, especially when using ZFS.

Add the new host to `flake.nix`:

```nix
nixosConfigurations.my-machine =
  mkNixos ./hosts/my-machine.nix [ ];
```

Make sure newly created files are tracked by Git before evaluating the flake.

Review `real.nix` if your machine requires a different bootloader or boot
configuration.

### Packages and Applications

The main package lists are located in:

| File | Purpose |
| --- | --- |
| `modules/packages/system.nix` | System-wide packages |
| `modules/home-packages.nix` | User packages |
| `modules/lazyvim/packages.nix` | Development tools and language servers |

Additional applications and services may be configured in their respective
functional modules.

### Hyprland

The main Hyprland configuration is located in:

```text
config/hypr/hyprland.lua
```

Review the following settings:

- Monitor configuration.
- Keyboard layout.
- Key bindings.
- Default applications.
- Input devices.
- Window rules.
- Appearance.

### Shell Configuration

The shared shell configuration is managed through:

```text
modules/home-shell.nix
config/bashrc
config/zshrc
config/zshrc_root
```

Review shell aliases, environment variables and application-specific paths
before using the configuration on your own system.

## NixOS Outputs

The flake currently provides four physical-machine configurations and two
interactive regression VM configurations.

| Output | Purpose |
| --- | --- |
| `sleepy` | Physical AMD/Tuxedo system |
| `sneezy` | Physical Intel/Tuxedo system |
| `fatty` | Physical AMD system with ROCm support for Ollama |
| `grumpy` | Additional physical system |
| `vm` | Interactive regression VM without Ollama |
| `ollama-vm` | Interactive regression VM with Ollama |

### Physical Machines

#### sleepy

NixOS installation for the AMD/Tuxedo system.

```bash
sudo nixos-rebuild switch --flake .#sleepy
```

#### sneezy

NixOS installation for the Intel/Tuxedo system.

```bash
sudo nixos-rebuild switch --flake .#sneezy
```

#### fatty

NixOS installation for the AMD system.

The optional Ollama configuration uses the ROCm-enabled Ollama package for
GPU acceleration.

```bash
sudo nixos-rebuild switch --flake .#fatty
```

#### grumpy

Additional physical NixOS installation.

```bash
sudo nixos-rebuild switch --flake .#grumpy
```

### Installing a New System

After preparing the filesystems, generating the hardware configuration and
adapting the repository to your machine, a matching flake output can be used
for installation:

```bash
sudo nixos-install --flake .#my-machine
```

This command assumes that the target filesystems are correctly mounted under
`/mnt` and that the configuration is accessible from the installer.

## Ollama and Local LLM Integration

Ollama provides optional local language model inference.

The shared Ollama configuration is located in:

```text
modules/ollama.nix
```

### Physical-System Specialisations

All physical-machine configurations provide an optional `ollama`
specialisation through `real.nix`.

This avoids maintaining separate flake outputs for machines with and without
Ollama.

To activate the specialisation:

```bash
sudo nixos-rebuild switch --flake .#sleepy --specialisation ollama
```

Replace `sleepy` with the appropriate hostname.

For example:

```bash
sudo nixos-rebuild switch --flake .#fatty --specialisation ollama
```

The specialisation can also be selected from the boot menu after the
corresponding system generation has been built.

### Hardware Acceleration

On `fatty`, Ollama uses the ROCm-enabled package for AMD GPU acceleration.

The host-specific configuration also ensures that Ollama waits for the
required GPU device nodes during boot.

Other machines use their respective Ollama configuration.

### LazyVim Integration

Two Neovim plugins provide local LLM integration:

| Plugin | Model | Purpose |
| --- | --- | --- |
| gen.nvim | `translategemma:12b` | Text translation |
| CodeCompanion | `gpt-oss:20b` | Chat and inline coding assistance |

The models must be downloaded manually after enabling Ollama:

```bash
ollama pull translategemma:12b
ollama pull gpt-oss:20b
```

Both models can be installed on the same machine.

The configuration manages model residency so that both models do not need to
remain loaded simultaneously.

### Translation

LazyVim provides the following translation prompts through `gen.nvim`:

- `Translate to German`
- `Translate to English`

The selected text is replaced with the generated translation.

### CodeCompanion

CodeCompanion provides LLM-assisted interactions directly within Neovim,
including:

- Interactive chat.
- Inline coding assistance.
- Working with selected text and code.

The configured model is `gpt-oss:20b`.

### GPTme

The shell configuration also defines environment variables for GPTme,
including its workspace and chat history settings.

Review `modules/home-shell.nix` if you intend to use GPTme with a different
workspace or browser configuration.

## Regression VMs

Two interactive QEMU-based regression VM configurations are provided.

They share the same common system and Home Manager configuration as the
physical machines.

Their purpose is to allow configuration changes to be tested before they
are deployed to physical systems.

These are interactive test environments, not an automated regression test
suite.

### VM Configuration

The shared VM configuration is located in:

```text
vm.nix
```

| Setting | Default |
| --- | --- |
| Hostname | `nixos-test` |
| Memory | 8192 MiB |
| CPU cores | 3 |
| Disk size | 32768 MiB |
| Disk image | `nixos-test-bootloader.qcow2` |
| Root filesystem | ext4 |
| Bootloader | systemd-boot |
| Graphics | VirtIO VGA with OpenGL |
| Audio | Intel HDA |
| Writable Nix store | Persistent disk |

The VM configuration includes automatic root partition and filesystem
expansion.

Adjust the available resources in `vm.nix` according to your requirements.

### VM Without Ollama

Build the interactive regression VM:

```bash
nixos-rebuild build-vm-with-bootloader --flake .#vm
```

Run the generated VM:

```bash
./result/bin/run-nixos-test-vm
```

### VM With Ollama

Build the interactive regression VM with Ollama enabled:

```bash
nixos-rebuild build-vm-with-bootloader --flake .#ollama-vm
```

Run the generated VM:

```bash
./result/bin/run-nixos-test-vm
```

Download the required models manually inside the VM:

```bash
ollama pull translategemma:12b
ollama pull gpt-oss:20b
```

Running language models inside a VM without GPU passthrough can be
considerably slower than running them directly on a physical machine.

The default VM memory allocation may also be insufficient for larger
language models.

### VM Password

The VM configuration contains a predefined password hash for the test user.

The default test password is:

```text
nixos
```

This password is intended for local testing only.

To generate your own password hash:

```bash
mkpasswd --method=yescrypt
```

Replace the existing password hash in `vm.nix`.

### Persistent VM Storage

The VM uses a persistent QCOW2 disk image.

This allows configuration changes and installed data to survive VM restarts.

Both VM outputs use the same configured disk image name. Use separate disk
images if you want to maintain independent test installations.

Do not run multiple VMs against the same writable disk image simultaneously.

## Desktop Environment

The desktop environment is based on Hyprland and Wayland.

Rather than using a complete desktop environment such as GNOME or KDE Plasma,
the configuration combines individual components.

| Component | Purpose |
| --- | --- |
| Hyprland | Wayland compositor and window management |
| ly | Terminal-based display manager |
| Waybar | Status bar |
| Wofi | Application launcher and interactive menus |
| SwayNC | Notification centre |
| Hyprpaper | Wallpaper management |
| Stylix | System-wide theming |
| Kitty | Terminal emulator |
| Dolphin | Graphical file manager |
| Yazi | Terminal file manager |
| PipeWire | Audio and multimedia |
| NetworkManager | Network management |

The desktop is primarily designed for keyboard-oriented operation.

## Key Bindings

The following are the most important key bindings configured in:

```text
config/hypr/hyprland.lua
```

`SUPER` refers to the Super/Windows key.

The right `CTRL` key is additionally configured as `Super_R`.

### Applications

| Key | Action |
| --- | --- |
| `SUPER + Enter` | Open Kitty terminal |
| `SUPER + E` | Open Dolphin file manager |
| `SUPER + D` | Open application launcher |
| `SUPER + R` | Reload Waybar |
| `SUPER + S` | Take a screenshot with Snip |
| `SUPER + P` | Open password menu |
| `SUPER + O` | Open one-time-password menu |
| `SUPER + M` | Open radio menu |
| `SUPER + .` | Open emoji picker |
| `F12` | Toggle terminal dropdown |
| `SUPER + N` | Toggle VimWiki dropdown |

### Window Management

| Key | Action |
| --- | --- |
| `SUPER + Q` | Close active window |
| `SUPER + V` | Toggle floating mode |
| `SUPER + CTRL + Q` | Exit Hyprland |
| `SUPER + Arrow` | Move focus |
| `SUPER + H/J/K/L` | Move active window |
| `SUPER + SHIFT + Arrow` | Resize active window |
| `SUPER + Left Mouse` | Move active window |
| `SUPER + Right Mouse` | Resize active window |

### Workspaces

| Key | Action |
| --- | --- |
| `SUPER + 1–9` | Switch to workspace 1–9 |
| `SUPER + 0` | Switch to workspace 10 |
| `SUPER + SHIFT + 1–9` | Move active window to workspace 1–9 |
| `SUPER + SHIFT + 0` | Move active window to workspace 10 |
| `SUPER + Mouse Wheel` | Switch between existing workspaces |

### Media and Hardware

| Key | Action |
| --- | --- |
| `XF86MonBrightnessUp` | Increase screen brightness |
| `XF86MonBrightnessDown` | Decrease screen brightness |
| `XF86AudioRaiseVolume` | Increase volume |
| `XF86AudioLowerVolume` | Decrease volume |
| `XF86AudioMute` | Toggle audio mute |

The complete key binding configuration can be found in
`config/hypr/hyprland.lua`.

## Shell Environment

Zsh is the default shell for both the regular user and root.

Bash remains available and is also configured through Home Manager.

### Zsh and Oh My Zsh

Oh My Zsh is installed in:

```text
~/.config/zsh/
```

During Home Manager activation, the configuration:

- Clones Oh My Zsh if it is not already installed.
- Updates an existing checkout using `git pull --ff-only`.
- Leaves unrelated directories and checkouts untouched.
- Reports download or update failures without replacing the existing
  installation.

The regular user and root use separate Zsh configuration files:

```text
config/zshrc
config/zshrc_root
```

### Shell Tools

| Tool | Purpose |
| --- | --- |
| Zsh | Default interactive shell |
| Bash | Alternative shell and scripting |
| Oh My Zsh | Zsh configuration framework |
| Starship | Cross-shell prompt |
| McFly | Interactive shell history search |
| eza | Modern replacement for ls |
| bat | Cat replacement with syntax highlighting |
| ripgrep | Fast recursive text search |
| fzf | Interactive fuzzy finder |

McFly is integrated with both Bash and Zsh and uses Vim-style key bindings.

## Packaged Software

The following sections provide an overview of the included software.

The Nix configuration files remain the authoritative source for the actual
package lists.

### System Packages

| Package | Description |
| --- | --- |
| wget | Command-line file downloader |
| curl | Command-line data transfer tool |
| git | Distributed version control |
| bat | Cat replacement with syntax highlighting |
| eza | Modern replacement for ls |
| htop | Interactive process viewer |
| maim | X11 screenshot utility |
| acpi | Battery and power information |
| ripgrep | Fast recursive text search |
| lsof | Lists open files and processes |
| tree | Directory tree viewer |
| inetutils | Traditional network utilities |
| bsd-finger | Finger protocol client |
| brightnessctl | Screen brightness control |
| killall | Process termination utility |
| jq | Command-line JSON processor |
| pv | Pipe Viewer |
| sshfs | SSH filesystem client |
| gdu | Disk usage analyser |
| wev | Wayland input event viewer |
| gnupg | OpenPGP encryption and signing |
| starship | Cross-shell prompt |
| zfs | ZFS filesystem tools |
| sane-backends | Scanner backend tools |
| gocryptfs | Encrypted filesystem |
| openssl | TLS and cryptography toolkit |
| xauth | X11 authorisation utility |
| at | Job scheduler |
| wofi | Wayland application launcher |
| waybar | Wayland status bar |
| hyprpaper | Wallpaper management |
| dolphin | Graphical file manager |
| snip | Wayland screenshot utility |
| grim | Wayland screenshot tool |
| slurp | Wayland region selection tool |
| wl-clipboard | Wayland clipboard utilities |

### User Applications

| Package | Description |
| --- | --- |
| pass | Unix password manager |
| pass-otp | One-time password extension for pass |
| oath-toolkit | One-time password authentication tools |
| kitty | GPU-accelerated terminal emulator |
| yazi | Terminal file manager |
| qutebrowser | Keyboard-focused web browser |
| librewolf | Privacy-focused web browser |
| chromium | Chromium web browser |
| pandoc | Universal document converter |
| freetube | Privacy-focused YouTube client |
| neomutt | Terminal mail client |
| urlscan | URL extraction and selection tool |
| elinks | Text-based web browser |
| mpv | Media player |
| zathura | Lightweight document viewer |
| wtype | Wayland keyboard input tool |
| ansible | Configuration management and automation |
| gemget | Command-line Gemini client |
| abook | Text-based address book |
| zbar | Barcode and QR code scanner |
| tmux | Terminal multiplexer |
| borgbackup | Deduplicating backup program |
| gtts | Google Text-to-Speech Python library |
| yt-dlp | Video and audio downloader |
| gh | GitHub command-line client |
| python3 | Python interpreter |
| pipx | Python application installer |
| go | Go programming language |
| libnotify | Desktop notification library |
| swaynotificationcenter | Wayland notification centre |
| todo-txt-cli | Command-line todo.txt manager |
| rofimoji | Emoji and Unicode character picker |
| rogallo | TUI Gemini client |

### Rogallo

Rogallo is installed and updated using `pipx` during Home Manager activation.

The activation script first attempts to upgrade an existing installation and
installs Rogallo if the upgrade command fails.

Unlike the regular Nix packages, this installation is not pinned through
`flake.lock`.

### Development Tools

The development environment is based on Neovim and LazyVim.

| Package | Description |
| --- | --- |
| lazygit | Terminal UI for Git |
| fzf | Command-line fuzzy finder |
| par | Paragraph reformatter with Unicode support |
| nixfmt | Nix code formatter |
| rustfmt | Rust code formatter |
| nodejs | JavaScript runtime |
| gcc | GNU Compiler Collection |
| lua-language-server | Lua language server |
| pyright | Python language server and type checker |
| shfmt | Shell script formatter |
| nil | Nix language server |
| gopls | Go language server |
| rust-analyzer | Rust language server |
| ruff | Python linter and formatter |
| shellcheck | Shell script static analyser |
| golangci-lint | Go linter aggregator |
| clippy | Rust linter |
| markdownlint-cli2 | Markdown linter |
| statix | Nix linter |

The `par` package is overridden with a Unicode-capable version using a
specific source revision and hash.

### Fonts

The configuration includes JetBrains Mono Nerd Font, providing a monospaced
font with additional icons for terminal applications.

## Importing Private Data

Private data is deliberately kept outside the public repository and the
Nix store.

An interactive import mechanism allows private data to be downloaded from
an SSH server after logging into Hyprland.

The implementation is located in:

```text
modules/home-private.nix
```

### Supported Private Data

The import mechanism supports:

- Public and private GPG keys.
- SSH keys and configuration.
- Password store data.
- One-time-password secrets.
- Rogallo data and client certificates.

### Preparing the SSH Server

Create a directory on a trusted SSH server with the following structure:

```text
secrets/
├── gnupg/
│   ├── public.asc
│   └── secret.asc
├── ssh/
├── password-store/
└── rogallo/
```

The name and location of the `secrets` directory are arbitrary.

Both GPG export files and all three additional directories must exist.

The `ssh/`, `password-store/` and `rogallo/` directories may be empty if
their contents are not required.

### GPG Keys

Export the public GPG keys:

```bash
gpg --armor --export > public.asc
```

Export the private GPG keys:

```bash
gpg --armor --export-secret-keys > secret.asc
```

Place both files in the `gnupg/` directory on the SSH server.

The public key file can be distributed freely.

The private key file contains sensitive key material and must be protected
against unauthorised access.

### SSH Keys

The `ssh/` directory may contain multiple SSH key pairs and additional SSH
configuration files.

For example:

```text
ssh/
├── id_ed25519
├── id_ed25519.pub
├── id_work
├── id_work.pub
├── config
├── authorized_keys
└── known_hosts
```

Only include the files required on the target machine.

### Password Store

The `password-store/` directory contains the initial password store.

For example:

```text
password-store/
├── .gpg-id
├── example.gpg
├── another-password.gpg
└── otp/
    └── example
```

One-time-password secrets used by the configured OTP menu can be stored in
the `otp/` directory.

They use the following format:

```text
otpauth://totp/<name>?secret=<secret>&issuer=<issuer>
```

OTP secrets must be protected against unauthorised access.

### Rogallo

The `rogallo/` directory may contain Rogallo application data, including
client certificates.

For example:

```text
rogallo/
└── client_certificates/
```

Other application data, such as bookmarks, command history or navigation
history, can be omitted if it is not required.

### Import Process

1. Make sure the SSH server is reachable from the NixOS system.
2. Log into Hyprland as the configured user.
3. The private-data import service is started.
4. Enter the SSH destination in the following format:

   ```text
   user@server
   ```

5. Enter the path to the secrets directory on the SSH server.
6. Authenticate with the SSH server if required.
7. The script downloads and imports the private data.
8. A desktop notification reports the result.

The SSH server must be reachable on TCP port 22 for the connectivity check
performed by the import script.

### Destination Directories

The imported data is stored in the following locations:

| Data | Destination |
| --- | --- |
| GPG keys | Local GPG keyring (`~/.gnupg/` by default) |
| SSH data | `~/.ssh/` |
| Password store | `~/.password-store/` |
| Rogallo data | `~/.local/share/rogallo/` |

The downloaded data is temporarily stored in:

```text
~/.cache/nixos-private-data/
```

The temporary directory is removed when the import script exits normally
or through its configured exit trap.

### Import Marker

After a successful import, the following marker file is created:

```text
~/.local/state/.nixos-private-data-import-marker
```

The marker prevents the import process from being repeated automatically.

If the import is intentionally skipped, the marker is also created.

If the import fails before the marker is created, the process can be
attempted again at the next login.

### Repeating the Import

To repeat the import, remove the marker:

```bash
rm -f ~/.local/state/.nixos-private-data-import-marker
```

Log out and log in again, or start the user service manually:

```bash
systemctl --user start import-private-data.service
```

Back up existing private data before repeating the import.

The import process can overwrite existing files and is not transactional.

### Security Considerations

- Never commit private keys, passwords or OTP secrets to the repository.
- Never embed unencrypted secrets directly into Nix expressions.
- Restrict access to the secrets directory on the SSH server.
- Use a trusted SSH server and verify its host key independently.
- Protect exported private GPG keys.
- Protect backups containing private data.
- Do not use the predefined VM password on production systems.

The import script uses `StrictHostKeyChecking=accept-new`.

This automatically accepts previously unknown SSH host keys but rejects
changed keys for already known hosts. It does not independently verify the
identity of an SSH server during the first connection.

## Reproducibility

Most of the system and user environment is managed declaratively through
NixOS, Home Manager and the locked flake inputs.

However, some components are intentionally managed outside the Nix store:

- Private user data.
- Oh My Zsh installations and updates.
- Rogallo installations and updates through pipx.
- Downloaded Ollama models.
- Mutable application data.

These components are not fully reproduced by the flake lock file.

The project therefore aims for a reproducible system configuration without
requiring every piece of mutable user data to be managed declaratively.

## Updating the System

### Updating Flake Inputs

To update the locked flake inputs:

```bash
nix flake update
```

Review the resulting changes to `flake.lock`.

### Building Without Activation

Before applying changes, a configuration can be built without activating it:

```bash
nixos-rebuild build --flake .#sleepy
```

Replace `sleepy` with the appropriate host.

### Testing Changes

To activate a configuration temporarily without making it the default boot
generation:

```bash
sudo nixos-rebuild test --flake .#sleepy
```

For larger changes, consider using one of the interactive regression VMs.

### Applying Changes

To build and activate the configuration:

```bash
sudo nixos-rebuild switch --flake .#sleepy
```

To activate the optional Ollama specialisation:

```bash
sudo nixos-rebuild switch --flake .#sleepy --specialisation ollama
```

### Rolling Back

If a configuration change causes problems, a previous system generation can
be activated:

```bash
sudo nixos-rebuild switch --rollback
```

Previous system generations can also be selected from the boot menu, provided
they have not been removed.

A system rollback does not automatically restore mutable user data or
externally managed application installations.

## Feedback and Contributions

Questions, suggestions and constructive feedback are welcome.

For questions and general discussion, use:

- [GitHub Discussions](https://github.com/redterminal-org/NixOS-From-Scratch/discussions)

For bug reports and configuration problems, use:

- [GitHub Issues](https://github.com/redterminal-org/NixOS-From-Scratch/issues)
- [Codeberg Issues](https://codeberg.org/fab/NixOS-From-Scratch/issues)

When reporting a problem, include the relevant NixOS configuration, hardware
information and error messages where appropriate.

Do not include private keys, passwords or other sensitive information.

## License

Copyright (C) 2026 [fab@redterminal.org](mailto:fab@redterminal.org)

This program is free software: you can redistribute it and/or modify it
under the terms of the GNU General Public License as published by the Free
Software Foundation, version 3 only.

SPDX-License-Identifier: GPL-3.0-only
