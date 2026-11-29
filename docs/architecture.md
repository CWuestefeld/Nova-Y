# Nova Y Source Code Map

Architecture map across `source/` derived from [theme.yaml](../source/theme.yaml) (`Nova Y` v0.9, ThemeApiVersion `2.8.0`) and [Constants.xaml](../source/Constants.xaml).

---

## 1. Main Details View Layout

- **Library shell & view host:** [Library.xaml](../source/Views/Library.xaml#L46-L62)
  - Hosts `ExplorerPanel`, `FilterPanel`, and the main content grid containing `LibraryDetailsView` (`PART_ViewDetails`), `LibraryGridView`, `LibraryListView`, and `TopPanel`.
- **Details View split (game list + overview):** [LibraryDetailsView.xaml](../source/Views/LibraryDetailsView.xaml#L10-L70)
  - `DockPanel` with the game list docked to `{Settings DetailsListPosition}` (`Width="{Settings DetailsListWitdh}"`, top margin `{DynamicResource PanelTopPanelSeparator}` = `90`) and `DetailsViewGameOverview` (`PART_ControlGameView`) filling the remaining space.
  - Game list styling and item templates:
    - [DetailsViewItemStyle.xaml](../source/DerivedStyles/DetailsViewItemStyle.xaml)
    - [DetailsViewItemTemplate.xaml](../source/DerivedStyles/DetailsViewItemTemplate.xaml)
    - [DetailsViewGroupStyle.xaml](../source/DerivedStyles/DetailsViewGroupStyle.xaml)
- **Game Overview structure:** [DetailsViewGameOverview.xaml](../source/Views/DetailsViewGameOverview.xaml#L12-L1177)
  - Wrapped in `ScrollViewer` (`PART_ScrollViewHost`, styled by `DetailsScrollViewer` in [DetailsScrollViewer.xaml](../source/DerivedStyles/DetailsScrollViewer.xaml)).
  - Inside `MainGrid`, a 3-row `Grid` ([DetailsViewGameOverview.xaml#L95-L100](../source/Views/DetailsViewGameOverview.xaml#L95-L100)) defines the vertical layout:
    1. **Row 0 (`TopHeader`):** [DetailsViewGameOverview.xaml#L102-L377](../source/Views/DetailsViewGameOverview.xaml#L102-L377) — Top spacer (`MinHeight="{DynamicResource PanelTopPanelSeparatorHeight}"` = `90`) followed by a `Grid` constrained by `MaxWidth="{DynamicResource DetailsViewDetailsMaxWidth}"` (`1400` in [Constants.xaml](../source/Constants.xaml#L7), configurable via [themeExtras.yaml](../source/themeExtras.yaml#L9)) with columns `5*` / `1*` / `4*`:
       - **Left (`Grid.Column="0"`, `MinHeight="400"`):** Icon, title (`PART_TextDisplayName`), developers/publishers/platforms, scrollable description (`PART_HtmlDescription`, `MaxHeight="{DynamicResource DetailsViewDescriptionMaxHeight}"` = `110`), plugin integration controls, and action buttons (`PART_ButtonPlayAction`, etc.).
       - **Right (`Grid.Column="2"`):** ExtraMetadataLoader logo (`ExtraMetadataLoader_LogoLoaderControl`) and the game cover container (`CoverGridContainer`).
    2. **Row 1 (Metadata bar / `GridFooter`):** [DetailsViewGameOverview.xaml#L379-L550](../source/Views/DetailsViewGameOverview.xaml#L379-L550) — Full-width `Border` (`MinHeight="84"`) with `GridFooter` (`MaxWidth="{DynamicResource DetailsViewDetailsMaxWidth}"`) showing Library, Completion Status, Last Played, Time Played, SuccessStory, and HowLongToBeat progress.
    3. **Row 2 (Lower tabbed cards):** [DetailsViewGameOverview.xaml#L551-L1173](../source/Views/DetailsViewGameOverview.xaml#L551-L1173) — `TabControl` (`Style="{DynamicResource TabControlDetailsView}"` in [TabControl.xaml](../source/DefaultControls/TabControl.xaml#L98-L170)) containing two-column detail cards (`Grid.ColumnDefinitions`: `*` / `52` / `*`, `MaxWidth="{DynamicResource DetailsViewDetailsMaxWidth}"`) and a `WebExplorer` tab (`Height="800"`).

---

## 2. Background Styling

- **Window base background:** [MainWindowStyle.xaml](../source/DerivedStyles/MainWindowStyle.xaml#L6-L28) uses `WindowBackgourndBrush` (`#1b1c1e`, [Constants.xaml](../source/Constants.xaml#L253)) plus `NoiseBrush` at `PanelsNoiseBackgroundOpacity` (`0.01`, [Constants.xaml](../source/Constants.xaml#L59)).
- **Library-level background disabled in Details View:** [Library.xaml](../source/Views/Library.xaml#L21-L44) collapses its `PART_ImageBackground` grid whenever `ViewSettings.GamesViewType` is `Details`, leaving background rendering to `DetailsViewGameOverview`.
- **Details View game list sidebar background:** [LibraryDetailsView.xaml](../source/Views/LibraryDetailsView.xaml#L13-L31) uses `DetailsViewGameListBackground` (`#101114`, [Constants.xaml](../source/Constants.xaml#L200)), `PanelSeparatorBrush` (`#24262a`), and a `NoiseBrush` overlay (`PanelsNoiseBackgroundOpacity` = `0.01`).
- **Details View hero/header background (`BackgroundImageGrid`):** [DetailsViewGameOverview.xaml#L20-L93](../source/Views/DetailsViewGameOverview.xaml#L20-L93)
  - Height tracks `TopHeader.ActualHeight`.
  - **Blurred mode:** `BlurGameBackground` (`FadeImage` with `IsBlurEnabled="True"`, `BlurAmount="10"`, `ImageDarkeningBrush="#990E0E0E"`), toggled by `DetailsViewBlurGameBackgroundImage` (`False` by default in [Constants.xaml](../source/Constants.xaml#L41)).
  - **Unblurred mode (default):** `PART_ImageBackground` (`Stretch="UniformToFill"`) or `BackgroundChanger_PluginBackgroundImage`, overlaid with a `#99000000` darkening border, `DarkNoiseBrush` (`Opacity="0.3"`), and `NoiseBrush` (`Opacity="{DynamicResource BackgroundImageNoiseBackgroundOpacity}"` = `0.015`, [Constants.xaml](../source/Constants.xaml#L61)).
- **Metadata bar & lower panels:**
  - Row 1 bar background: `DetailsViewPanelBackgroundBrush` (`#24262a`, [Constants.xaml](../source/Constants.xaml#L296)) at [DetailsViewGameOverview.xaml#L382](../source/Views/DetailsViewGameOverview.xaml#L382).
  - Row 2 container background: `WindowBackgourndBrush` (`#1b1c1e`) + `NoiseBrush` (`PanelsNoiseBackgroundOpacity`), with individual cards styled via `DetailsPanelRoundedBorder` (`CornerRadius="3"`, `Background="{DynamicResource DetailsViewPanelBackgroundBrush}"`, [DetailsViewGameOverview.xaml#L551-L562](../source/Views/DetailsViewGameOverview.xaml#L551-L562)).
  - `DetailsViewImageDarkenBrush` (`#21000000`) and `DetailsViewPanelsBackgroundBrush` (`#3374777d`) are also defined in [Constants.xaml](../source/Constants.xaml#L272-L273) (currently unused in views).

---

## 3. Game Cover Dimensions & Styling

- **Details View cover (`Grid.Column="2"` in `TopHeader`):** [DetailsViewGameOverview.xaml#L297-L370](../source/Views/DetailsViewGameOverview.xaml#L297-L370)
  - **Height:** Bound to Playnite's setting `{Settings GameDetailsCoverHeight}` on both `PART_ImageCover` ([DetailsViewGameOverview.xaml#L345](../source/Views/DetailsViewGameOverview.xaml#L345)) and `BackgroundChanger_PluginCoverImage` ([DetailsViewGameOverview.xaml#L350-L351](../source/Views/DetailsViewGameOverview.xaml#L350-L351)).
  - **Width & scaling:** No explicit `Width` is set; `PART_ImageCover` uses `Stretch="Uniform"` and `StretchDirection="Both"`, and `CoverGridContainer` sits in the `4*` column (`HorizontalAlignment="Center"`, `VerticalAlignment="Bottom"`), scaling width proportionally with image aspect ratio within that column.
  - **Corners, border & shadow:** Clipped via `VisualBrush` against `Mask` using `DetailsViewCoverCornerRadius` (`5`, [Constants.xaml](../source/Constants.xaml#L94)), with a surrounding `BorderThickness="8"` `#0d0d0d` frame and `DropShadowEffect` (`BlurRadius="15"`, `Opacity="0.3"`) at [DetailsViewGameOverview.xaml#L297-L312](../source/Views/DetailsViewGameOverview.xaml#L297-L312).
- **Grid View covers (for reference):** [GridViewItemTemplate.xaml](../source/DerivedStyles/GridViewItemTemplate.xaml#L37-L66)
  - **Dimensions:** `PART_PanelHost` uses `Width="{Settings GridItemWidth}"`; `PART_ImageCover` uses `Height="{Settings GridItemHeight}"` and `Stretch="{Settings CoverArtStretch}"`.
  - **Corners:** `GridViewCoverCornerRadius` (`5`, [Constants.xaml](../source/Constants.xaml#L90)).
