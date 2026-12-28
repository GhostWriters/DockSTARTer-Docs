# Installing Docker

DockSTARTer2 runs your apps with Docker, so Docker has to be there first. You don't need Docker Compose, because DockSTARTer2 has it built in.

1. Run the commands for your system: [Alpine](#alpine), [Arch](#arch), [CentOS](#centos), [Debian](#debian), [Fedora](#fedora), [macOS](#macos), [Raspberry Pi OS](#raspberry-pi-os) or [Ubuntu](#ubuntu).
2. On Linux, [add yourself to the docker group](#add-yourself-to-the-docker-group).
3. [Install DockSTARTer2](README.md#one-time-setup-required).

## Alpine

```bash
sudo apk add curl docker
sudo rc-update add docker default
sudo service docker start
```

## Arch

This also works on Manjaro, EndeavourOS and other systems with `pacman`:

```bash
sudo pacman -Syu curl docker
sudo systemctl enable --now docker
```

## CentOS

Docker supports [these versions of CentOS](https://docs.docker.com/engine/install/centos/#os-requirements).

Use Docker's convenience script (this also installs Docker Compose):

```bash
sudo dnf install curl
bash -c "$(curl -fsSL https://get.docker.com)"
```

Or install it manually (this doesn't install Docker Compose):

```bash
sudo dnf -y install dnf-plugins-core curl
sudo dnf config-manager --add-repo https://download.docker.com/linux/centos/docker-ce.repo
sudo dnf install docker-ce docker-ce-cli containerd.io
sudo systemctl enable --now docker
```

## Debian

Docker supports [these versions of Debian](https://docs.docker.com/engine/install/debian/#os-requirements). OpenMediaVault, which is based on Debian, has [its own instructions](advanced/openmediavault.md).

Use Docker's convenience script (this also installs Docker Compose):

```bash
sudo apt-get install curl
bash -c "$(curl -fsSL https://get.docker.com)"
```

Or install it manually (this doesn't install Docker Compose):

```bash
sudo apt-get update
sudo apt-get install ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/debian/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc
sudo tee /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/debian
Suites: $(. /etc/os-release && echo "$VERSION_CODENAME")
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc
EOF
sudo apt-get update
sudo apt-get install docker-ce docker-ce-cli containerd.io
```

## Fedora

Docker supports [these versions of Fedora](https://docs.docker.com/engine/install/fedora/#os-requirements).

Use Docker's convenience script (this also installs Docker Compose):

```bash
sudo dnf install curl
bash -c "$(curl -fsSL https://get.docker.com)"
```

Or install it manually (this doesn't install Docker Compose):

```bash
sudo dnf install curl
sudo dnf config-manager addrepo --from-repofile https://download.docker.com/linux/fedora/docker-ce.repo
sudo dnf install docker-ce docker-ce-cli containerd.io
sudo systemctl enable --now docker
```

## macOS

With [Homebrew](https://brew.sh):

```bash
brew update
brew upgrade --cask
brew upgrade
brew install --cask docker-desktop
```

Then open Docker Desktop's settings, and turn on **Start Docker Desktop when you sign in to your computer** under **General**. Without it, Docker isn't running after a restart, and DockSTARTer2 can't use it.

> Note: `brew install docker`, without `--cask`, only installs the `docker` command. It can't run containers by itself.

## Raspberry Pi OS

DockSTARTer2 needs the 64-bit version of Raspberry Pi OS. Update the system, then use Docker's convenience script (this also installs Docker Compose):

```bash
sudo apt-get update
sudo apt-get dist-upgrade
sudo apt-get install curl
bash -c "$(curl -fsSL https://get.docker.com)"
```

## Ubuntu

Docker supports [these versions of Ubuntu](https://docs.docker.com/engine/install/ubuntu/#os-requirements).

Use Docker's convenience script (this also installs Docker Compose):

```bash
sudo apt-get install curl
bash -c "$(curl -fsSL https://get.docker.com)"
```

Or install it manually (this doesn't install Docker Compose):

```bash
sudo apt-get update
sudo apt-get install ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc
sudo tee /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}")
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc
EOF
sudo apt-get update
sudo apt-get install docker-ce docker-ce-cli containerd.io
```

## Add Yourself to the docker Group

On Linux, only `root` and the members of the `docker` group can use Docker. DockSTARTer2 runs as you, so you have to be in that group:

```bash
sudo usermod -aG docker "$USER"
```

On Alpine, use this instead:

```bash
sudo addgroup "$USER" docker
```

This takes effect the next time you log in. Until then, DockSTARTer2 reports `Permission denied connecting to the Docker daemon socket`.

> Note: Members of this group can do anything that `root` can on this computer. [Docker's documentation](https://docs.docker.com/engine/security/#docker-daemon-attack-surface) explains why.
