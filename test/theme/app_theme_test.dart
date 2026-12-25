import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobintix_ui_kit/mobintix_ui_kit.dart';

void main() {
  group('AppTheme', () {
    test('light factory creates valid theme', () {
      final theme = AppTheme.light();
      expect(theme.isDark, isFalse);
      expect(theme.colors, isNotNull);
      expect(theme.typography, isNotNull);
      expect(theme.spacing, isNotNull);
      expect(theme.radius, isNotNull);
      expect(theme.shadows, isNotNull);
      expect(theme.durations, isNotNull);
      expect(theme.sizing, isNotNull);
    });

    test('dark factory creates valid theme', () {
      final theme = AppTheme.dark();
      expect(theme.isDark, isTrue);
    });

    test('fromJson with empty map uses defaults', () {
      final theme = AppTheme.fromJson(const {});
      expect(theme.isDark, isFalse);
      expect(theme.colors, equals(AppColors.light()));
    });

    test('fromJson isDark selects dark colors', () {
      final theme = AppTheme.fromJson(const {'isDark': true});
      expect(theme.isDark, isTrue);
      expect(theme.colors, equals(AppColors.dark()));
    });

    test('toThemeData returns useMaterial3', () {
      final themeData = AppTheme.light().toThemeData();
      expect(themeData.useMaterial3, isTrue);
    });

    test('toThemeData maps Material 3 color roles from tokens', () {
      final theme = AppTheme.light();
      final scheme = theme.toThemeData().colorScheme;
      expect(scheme.primary, theme.colors.primary);
      expect(scheme.outline, theme.colors.border);
      expect(scheme.surfaceContainer, theme.colors.cardBackground);
      expect(scheme.onSurfaceVariant, theme.colors.textSecondary);
    });

    test('copyWith preserves unchanged fields', () {
      final original = AppTheme.light();
      final copy = original.copyWith(isDark: true);
      expect(copy.isDark, isTrue);
      expect(copy.colors, equals(original.colors));
      expect(copy.typography, equals(original.typography));
    });

    test('Equatable equality works', () {
      expect(AppTheme.light(), equals(AppTheme.light()));
      expect(AppTheme.light(), isNot(equals(AppTheme.dark())));
    });
  });

  group('AppColors', () {
    test('light and dark produce different primary colors', () {
      expect(
        AppColors.light().primary,
        isNot(equals(AppColors.dark().primary)),
      );
    });

    test('fromJson parses hex color', () {
      final colors = AppColors.fromJson(const {'primary': '#FF0000'});
      expect((colors.primary.r * 255).round(), 255);
      expect((colors.primary.g * 255).round(), 0);
    });

    test('fromJson handles short hex', () {
      final colors = AppColors.fromJson(const {'primary': '#F00'});
      expect((colors.primary.r * 255).round(), 255);
    });

    test('copyWith changes only specified field', () {
      final original = AppColors.light();
      const red = Color(0xFFFF0000);
      final copy = original.copyWith(primary: red);
      expect(copy.primary, red);
      expect(copy.secondary, original.secondary);
    });
  });

  group('AppSpacing', () {
    test('defaultSpacing has expected values', () {
      final spacing = AppSpacing.defaultSpacing();
      expect(spacing.md, 12);
      expect(spacing.lg, 16);
    });

    test('byName returns correct value', () {
      final spacing = AppSpacing.defaultSpacing();
      expect(spacing.byName('lg'), 16);
      expect(spacing.byName('unknown'), spacing.md);
    });

    test('fromJson overrides individual values', () {
      final spacing = AppSpacing.fromJson(const {'lg': 20});
      expect(spacing.lg, 20);
      expect(spacing.md, 12);
    });
  });

  group('AppRadius', () {
    test('defaultRadius has expected values', () {
      final radius = AppRadius.defaultRadius();
      expect(radius.md, 8);
      expect(radius.full, 9999);
    });

    test('copyWith works', () {
      final original = AppRadius.defaultRadius();
      final copy = original.copyWith(md: 16);
      expect(copy.md, 16);
      expect(copy.lg, original.lg);
    });
  });

  group('AppTypography', () {
    test('props includes all fields', () {
      final a = AppTypography.defaultTypography();
      final b = a.copyWith(bodyMedium: 18);
      expect(a, isNot(equals(b)));
    });

    test('copyWith changes only specified field', () {
      final original = AppTypography.defaultTypography();
      final copy = original.copyWith(fontFamily: 'Roboto');
      expect(copy.fontFamily, 'Roboto');
      expect(copy.bodyMedium, original.bodyMedium);
    });
  });

  group('AppDurations', () {
    test('defaultDurations has expected values', () {
      final d = AppDurations.defaultDurations();
      expect(d.fast, const Duration(milliseconds: 150));
      expect(d.normal, const Duration(milliseconds: 300));
    });

    test('resolvedFast returns zero when reduce motion', () {
      final d = AppDurations.defaultDurations();
      expect(d.resolvedFast(true), Duration.zero);
      expect(d.resolvedFast(false), d.fast);
    });
  });

  group('AppSizing', () {
    test('button heights meet 48dp minimum', () {
      final s = AppSizing.defaultSizing();
      expect(s.buttonHeightSm, greaterThanOrEqualTo(48));
      expect(s.buttonHeightMd, greaterThanOrEqualTo(48));
      expect(s.buttonHeightLg, greaterThanOrEqualTo(48));
    });

    test('copyWith works', () {
      final original = AppSizing.defaultSizing();
      final copy = original.copyWith(dialogMaxWidth: 600);
      expect(copy.dialogMaxWidth, 600);
      expect(copy.buttonHeightMd, original.buttonHeightMd);
    });
  });

  group('AppShadows', () {
    test('fromJson with shadow data parses correctly', () {
      final shadows = AppShadows.fromJson(const {
        'sm': {
          'color': 0x1A000000,
          'blurRadius': 6,
          'offsetX': 0,
          'offsetY': 2,
        },
      });
      expect(shadows.sm.blurRadius, 6);
    });

    test('fromJson with null falls back to defaults', () {
      final shadows = AppShadows.fromJson(const {});
      expect(shadows.sm.blurRadius, 4);
    });
  });
}
