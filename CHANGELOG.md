# Changelog

All notable changes to the `ui_kit` module will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.0.1] - 2026-03-01

### Added
- Core theme system: `AppTheme`, `AppColors`, `AppTypography`, `AppSpacing`, `AppRadius`, `AppShadows`.
- `AppDurations` token class for animation timings.
- `AppSizing` token class for consistent widget dimensions (buttons, icons, avatars, dialogs).
- `AppThemeScope` InheritedWidget for dependency-free theme injection.
- `ThemeBuilder` convenience widget.
- `Responsive` utility with 5-tier breakpoints (xs/sm/md/lg/xl).
- `ResponsiveBuilder` widget and `ResponsiveContext` extensions.
- Buttons: `AppButton`, `AppIconButton`, `AppTextButton` with Semantics support.
- Inputs: `AppTextField`, `PasswordTextField`, `PinInput`, `SearchField`, `PhoneField` with `CountryCode`/`CountryCodes` utilities.
- Cards: `AppCard`, `InfoCard`, `TransactionCard`.
- Layout: `VSpace`, `HSpace`, `SafeContent`, `AppAppBar`.
- Feedback: `LoadingIndicator`, `LoadingOverlay`, `EmptyState`, `ErrorState`, `showAppToast`.
- Dialogs: `showAppDialog`, `AppDialog`, `showConfirmDialog`, `showAppBottomSheet`, `BottomSheetOption`.
- Media: `AppImage`, `AppAvatar`, `StatusAvatar`.
- Typography: `AppText` with all Material 3 text styles.
- Misc: `AppDivider`, `AppVerticalDivider`, `DividerWithText`, `AppBadge`, `NotificationBadge`.
- Shimmer: `ShimmerLoading`, `ShimmerBox`, `ShimmerText`, `ShimmerListItem`, `ShimmerCard`.
- JSON-driven theming for white-label customization.
- Light and dark theme factories.
- Accessibility: Semantics on all interactive widgets, reduced-motion support.
- `analysis_options.yaml` with strict lint rules.
- Widget tests with `wrapWithTheme` helper.
