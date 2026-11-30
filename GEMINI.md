# Project Context: Nova-Y Playnite Theme Fork

## Overview
- This is a custom fork of the `Nova-X` theme for **Playnite Desktop Mode**.
- All UI files are **WPF XAML** (not HTML/CSS) located under `source/`.
- Never modify Playnite's built-in default themes; all work happens inside `source/`.

## Key Files
- `source/theme.yaml`: Theme manifest (ID, Name, Version).
- `source/Constants.xaml`: Global colors, brushes, font sizes, and layout constants.
- `source/Common.xaml` & `source/Media.xaml`: Shared base styles and visual assets.
- `source/Views/` & `source/DerivedStyles/`: Screen layouts and control templates.
- `docs/architecture.md/`: Map of the project's source

## Guardrails
- `Nova-Y` integrates with community extensions (`ThemeModifier`, `SuccessStory`, `Extra Metadata Loader`, `HowLongToBeat`, `GameActivity`). Preserve existing extension `x:Name` hooks and bindings unless explicitly asked to remove them.
- Prefer adjusting tokens in `Constants.xaml` before hardcoding values inside individual view templates.
- Keep XAML changes clean, well-indented, and scoped to the requested modification.