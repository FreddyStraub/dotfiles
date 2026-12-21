# dotfiles
This repository includes all of my custom dotfiles.

## Requirements 
Pls install the following tools.
- git
- gnu stow



## Instructions
### Setup
- is used to automatically create the links to the dotfiles
- links can be created by executing the following command inside ```~/dotfiles```:
  ```bash
  stow .
  ```

### OmniWM (macOS)

Run `./scripts/apply-omniwm.sh` from this repository to link only the OmniWM config. It leaves an existing config untouched. The app supplies its own generated shell defaults and type definitions on launch. See [the shortcut migration notes](omniwm/MIGRATION.md).
