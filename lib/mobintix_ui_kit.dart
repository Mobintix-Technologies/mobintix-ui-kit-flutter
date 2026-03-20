/// UI Kit — Pure Design System for Mobintix Flutter Platform
///
/// This module is a **standalone, publishable** design system.
/// All feature modules consume these themed components.
///
/// ## Architecture Rules (IMMUTABLE)
///
/// **ALLOWED:**
/// - Stateless UI components
/// - Design tokens (colors, spacing, radius, typography, durations, sizing)
/// - Theme consumption via [AppThemeScope] (InheritedWidget)
///
/// **FORBIDDEN:**
/// - Business logic, state management, providers
/// - Routing (go_router, Navigator)
/// - External dependencies (core, auth, features)
/// - Scaffolds, app shells, navigation slots
///
/// ## Usage
///
/// ```dart
/// // Wrap app with theme scope
/// AppThemeScope(
///   theme: AppTheme.light(),
///   child: MaterialApp(...),
/// )
///
/// // Access theme in components
/// final theme = AppThemeScope.of(context);
/// // or via extension
/// final colors = context.appColors;
/// ```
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
