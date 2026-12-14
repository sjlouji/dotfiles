#!/bin/zsh
# Default apps: Zed for text/config/source files, VS Code for project workspaces.
cd "${0:A:h}"
swift setdef.swift /Applications/Zed.app \
  txt text md markdown log csv tsv env example local \
  json jsonc json5 yaml yml toml ini conf cfg xml plist properties lock \
  sh zsh bash fish js mjs cjs jsx ts tsx mts cts py pyi \
  css scss sass less html htm sql graphql go rs java kt rb php c h cpp hpp swift lua \
  gitignore gitattributes dockerignore editorconfig npmrc nvmrc prettierrc eslintrc
swift setdef.swift "/Applications/Visual Studio Code.app" code-workspace
