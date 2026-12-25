/// Mobintix UI Kit — A configurable, theme-driven Flutter design system.
///
/// This package provides **50+ production-ready widgets**, a full design-token
/// system (colors, typography, spacing, radius, shadows, durations, sizing),
/// responsive breakpoints, and accessibility support — all without coupling
/// to any state-management library or routing framework.
///
/// ## Quick Start
///
/// 1. Add `mobintix_ui_kit` to your `pubspec.yaml`.
/// 2. Wrap your app with [AppThemeScope]:
///
/// ```dart
/// import 'package:material_ui/material_ui.dart';
/// import 'package:mobintix_ui_kit/mobintix_ui_kit.dart';
///
/// void main() {
///   final theme = AppTheme.light();
///   runApp(
///     AppThemeScope(
///       theme: theme,
///       child: MaterialApp(
///         theme: theme.toThemeData(),
///         home: const HomeScreen(),
///       ),
///     ),
///   );
/// }
/// ```
///
/// 3. Access design tokens anywhere via context extensions:
///
/// ```dart
/// final colors = context.appColors;
/// final spacing = context.appSpacing;
/// final typography = context.appTypography;
/// ```
///
/// ## Package Contents
///
/// ### Theme System
/// - [AppTheme] — Root token container (light / dark / JSON-driven).
/// - [AppColors], [AppTypography], [AppSpacing], [AppRadius], [AppShadows],
///   [AppDurations], [AppSizing] — Individual token classes.
/// - [AppThemeScope] — `InheritedWidget`-based injection (zero deps).
/// - [Responsive] — 5-tier breakpoint utility (xs / sm / md / lg / xl).
///
/// ### Buttons
/// - [AppButton] — Primary, secondary, outline, ghost, danger variants.
/// - [AppIconButton] — Icon-only action button.
/// - [AppTextButton] — Text-only action button.
///
/// ### Inputs
/// - [AppTextField], [PasswordTextField] — Themed text fields.
/// - [PinInput] — PIN / OTP entry.
/// - [PinDots] — PIN length indicator (dots / boxes / underline).
/// - [NumericKeypad] — Themed 0–9 keypad with backspace and optional biometric.
/// - [SearchField] — Search with clear action.
/// - [PhoneField] — International phone input.
/// - [AppSwitch] — Themed toggle switch.
/// - [AppCheckbox] — Themed checkbox with tristate.
/// - [AppRadioGroup] — Themed radio button group.
/// - [AppDropdown] — Themed dropdown selector.
/// - [AppChip], [AppChipGroup] — Filter / selection chips.
/// - [AppDatePicker] — Date selection field.
/// - [AppTimePicker] — Time selection field.
/// - [AppSegmentedControl] — Segmented toggle buttons.
/// - [AppSlider], [AppRangeSlider] — Value / range sliders.
/// - [AppRatingBar] — Star rating input & display.
///
/// ### Cards
/// - [AppCard] — Base themed card.
/// - [InfoCard] — Key-value display card.
/// - [ListDetailCard] — Configurable list-detail row card.
///
/// ### Layout
/// - [VSpace], [HSpace], [SafeContent] — Spacing primitives.
/// - [FormScreenLayout] — Scrollable centered form shell (auth / settings).
/// - [PageHeader] — Icon + title + subtitle page header.
/// - [AppAppBar] — Themed app bar.
/// - [AppListTile] — Configurable list item.
/// - [AppExpansionTile] — Collapsible accordion.
/// - [SectionHeader] — Title with optional action.
/// - [ResponsiveGrid] — Breakpoint-aware grid.
/// - [GradientContainer] — Gradient background wrapper.
///
/// ### Feedback
/// - [AppLoadingIndicator], [LoadingOverlay] — Loading states.
/// - [EmptyState], [ErrorState] — Placeholder states.
/// - [showAppToast] — Toast notifications.
/// - [AppProgressBar] — Linear progress (determinate / indeterminate).
/// - [AppSnackBar] — Semantic snackbar variants (top-right overlay by default).
/// - [AppBanner] — Inline alert banner.
/// - [AppStepper] — Multi-step progress indicator.
/// - [AppSkeleton], [AppSkeletonParagraph] — Skeleton loading placeholders.
///
/// ### Dialogs
/// - [showAppDialog], [AppDialog] — Custom dialogs.
/// - [showConfirmDialog] — Confirmation dialog.
/// - [showAppBottomSheet] — Themed bottom sheet.
///
/// ### Media
/// - [AppImage] — Themed network / asset image.
/// - [AppAvatar], [StatusAvatar] — Avatar with optional status badge.
///
/// ### Typography
/// - [AppText] — All Material 3 text styles as named constructors.
///
/// ### Navigation
/// - [AppTabBar] — Themed tab bar.
/// - [AppBottomNavBar] — Themed bottom navigation.
///
/// ### Misc
/// - [AppDivider], [DividerWithText] — Themed dividers.
/// - [AppBadge], [NotificationBadge] — Badge overlays.
/// - [ShimmerLoading] — Shimmer skeleton loading.
/// - [AppPopupMenu] — Themed popup menu.
/// - [AppTooltip] — Themed tooltip wrapper.
/// - [AnimatedCounter] — Smooth number transitions.
/// - [AppStatusIndicator] — Presence status dot.
/// - [AppClipboardCopy] — Tap-to-copy with feedback.
/// - [AppCountdownTimer] — Countdown display.
library;

// ═══════════════════════════════════════════════════════════════════════════
// THEME SYSTEM
// ═══════════════════════════════════════════════════════════════════════════

export 'src/theme/app_theme.dart';
export 'src/theme/app_colors.dart';
export 'src/theme/app_typography.dart';
export 'src/theme/app_spacing.dart';
export 'src/theme/app_durations.dart';
export 'src/theme/app_sizing.dart';
export 'src/theme/theme_scope.dart';
export 'src/theme/responsive.dart';

// ═══════════════════════════════════════════════════════════════════════════
// COMPONENTS — BUTTONS
// ═══════════════════════════════════════════════════════════════════════════

export 'src/buttons/app_button.dart';
export 'src/buttons/icon_button.dart';
export 'src/buttons/text_button.dart';

// ═══════════════════════════════════════════════════════════════════════════
// COMPONENTS — INPUTS
// ═══════════════════════════════════════════════════════════════════════════

export 'src/inputs/app_text_field.dart';
export 'src/inputs/pin_input.dart';
export 'src/inputs/pin_dots.dart';
export 'src/inputs/numeric_keypad.dart';
export 'src/inputs/search_field.dart';
export 'src/inputs/phone_field.dart';
export 'src/inputs/app_switch.dart';
export 'src/inputs/app_checkbox.dart';
export 'src/inputs/app_radio_group.dart';
export 'src/inputs/app_dropdown.dart';
export 'src/inputs/app_chip.dart';
export 'src/inputs/app_date_picker.dart';
export 'src/inputs/app_time_picker.dart';
export 'src/inputs/app_segmented_control.dart';
export 'src/inputs/app_slider.dart';
export 'src/inputs/app_rating_bar.dart';

// ═══════════════════════════════════════════════════════════════════════════
// COMPONENTS — CARDS
// ═══════════════════════════════════════════════════════════════════════════

export 'src/cards/app_card.dart';
export 'src/cards/info_card.dart';
export 'src/cards/transaction_card.dart'; // ListDetailCard

// ═══════════════════════════════════════════════════════════════════════════
// COMPONENTS — LAYOUT PRIMITIVES
// ═══════════════════════════════════════════════════════════════════════════

export 'src/layout/spacing.dart';
export 'src/layout/form_screen_layout.dart';
export 'src/layout/page_header.dart';
export 'src/layout/app_app_bar.dart';
export 'src/layout/app_list_tile.dart';
export 'src/layout/app_expansion_tile.dart';
export 'src/layout/section_header.dart';
export 'src/layout/responsive_grid.dart';
export 'src/layout/gradient_container.dart';

// ═══════════════════════════════════════════════════════════════════════════
// COMPONENTS — FEEDBACK
// ═══════════════════════════════════════════════════════════════════════════

export 'src/feedback/loading_indicator.dart';
export 'src/feedback/empty_state.dart';
export 'src/feedback/error_state.dart';
export 'src/feedback/toast.dart';
export 'src/feedback/app_progress_bar.dart';
export 'src/feedback/app_snack_bar.dart';
export 'src/feedback/app_banner.dart';
export 'src/feedback/app_stepper.dart';
export 'src/feedback/app_skeleton.dart';

// ═══════════════════════════════════════════════════════════════════════════
// COMPONENTS — DIALOGS
// ═══════════════════════════════════════════════════════════════════════════

export 'src/dialogs/app_dialog.dart';
export 'src/dialogs/confirm_dialog.dart';
export 'src/dialogs/bottom_sheet.dart';

// ═══════════════════════════════════════════════════════════════════════════
// COMPONENTS — MEDIA
// ═══════════════════════════════════════════════════════════════════════════

export 'src/media/app_image.dart';
export 'src/media/avatar.dart';

// ═══════════════════════════════════════════════════════════════════════════
// COMPONENTS — TYPOGRAPHY
// ═══════════════════════════════════════════════════════════════════════════

export 'src/typography/app_text.dart';

// ═══════════════════════════════════════════════════════════════════════════
// COMPONENTS — NAVIGATION
// ═══════════════════════════════════════════════════════════════════════════

export 'src/navigation/app_tab_bar.dart';
export 'src/navigation/app_bottom_nav_bar.dart';

// ═══════════════════════════════════════════════════════════════════════════
// COMPONENTS — MISC
// ═══════════════════════════════════════════════════════════════════════════

export 'src/misc/divider.dart';
export 'src/misc/badge.dart';
export 'src/misc/shimmer_loading.dart';
export 'src/misc/app_popup_menu.dart';
export 'src/misc/app_tooltip.dart';
export 'src/misc/animated_counter.dart';
export 'src/misc/app_status_indicator.dart';
export 'src/misc/app_clipboard_copy.dart';
export 'src/misc/app_countdown_timer.dart';
