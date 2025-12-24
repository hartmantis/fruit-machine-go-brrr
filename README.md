# Fruit Machine Go Brrr

The scripts and configs I use to manage my macOS machines. My intention is to
start over from scratch using
[nix-darwin](https://github.com/nix-darwin/nix-darwin) and build my configs back
up over time.

## Installation

On a clean macOS install, go through the initial graphical setup process to
configure disk encryption, network access, location services, etc. Then...

- Open Safari and download this repo as a zip archive (we don't have git yet)
  - Safari will automatically unzip the archive
- Open Terminal.app and navigate to `~/Downloads/fruit-machine-go-brrr`
  - When prompted, grant Terminal.app access to the Downloads directory
- Run `setup.sh`; it will:
  - Install the Xcode command line tools
    - A pop-up prompt will ask to accept the Xcode license agreement
  - Download and install Lix
    - The installer will ask for a sudo password
    - macOS will prompt to grant admin privileges to Terminal.app

## Credits

Shout-outs to [this](https://github.com/bgub/nix-macos-starter) nix-darwin
starter project that is a tremendously helpful jumping-off point.
