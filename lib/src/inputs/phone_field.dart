import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/responsive.dart';
import '../theme/theme_scope.dart';
import 'app_text_field.dart';

/// Country code data.
class CountryCode {
  final String code;
  final String dialCode;
  final String flag;

  const CountryCode({
    required this.code,
    required this.dialCode,
    required this.flag,
  });
}

/// Common country codes.
class CountryCodes {
  static const us = CountryCode(code: 'US', dialCode: '+1', flag: '🇺🇸');
  static const uk = CountryCode(code: 'GB', dialCode: '+44', flag: '🇬🇧');
  static const india = CountryCode(code: 'IN', dialCode: '+91', flag: '🇮🇳');
  static const nigeria =
      CountryCode(code: 'NG', dialCode: '+234', flag: '🇳🇬');
  static const kenya = CountryCode(code: 'KE', dialCode: '+254', flag: '🇰🇪');
  static const southAfrica =
      CountryCode(code: 'ZA', dialCode: '+27', flag: '🇿🇦');
  static const ghana = CountryCode(code: 'GH', dialCode: '+233', flag: '🇬🇭');

  static const all = [us, uk, india, nigeria, kenya, southAfrica, ghana];
}

/// Phone number input field with country code selector.
class PhoneField extends StatefulWidget {
  final TextEditingController? controller;
  final CountryCode initialCountryCode;
  final List<CountryCode> countryCodes;
  final String label;
  final String hint;
  final String pickerTitle;
  final String? errorText;
  final bool enabled;
  final void Function(String phoneNumber, CountryCode countryCode)? onChanged;
  final String? Function(String?)? validator;
  final AutovalidateMode? autovalidateMode;

  const PhoneField({
    super.key,
    this.controller,
    this.initialCountryCode = CountryCodes.us,
    this.countryCodes = CountryCodes.all,
    required this.label,
    required this.hint,
    required this.pickerTitle,
    this.errorText,
    this.enabled = true,
    this.onChanged,
    this.validator,
    this.autovalidateMode,
  });

  @override
  State<PhoneField> createState() => _PhoneFieldState();
}

class _PhoneFieldState extends State<PhoneField> {
  late CountryCode _selectedCountry;

  @override
  void initState() {
    super.initState();
    _selectedCountry = widget.initialCountryCode;
  }

  void _onCountrySelected(CountryCode country) {
    setState(() {
      _selectedCountry = country;
    });
    _notifyChange();
  }

  void _notifyChange() {
    widget.onChanged?.call(
      widget.controller?.text ?? '',
      _selectedCountry,
    );
  }

  void _showCountryPicker() {
    final theme = context.appTheme;
    final colors = theme.colors;
    final spacing = theme.spacing;
    final sizing = theme.sizing;

    Widget buildList(BuildContext ctx) {
      return ListView.builder(
        shrinkWrap: true,
        itemCount: widget.countryCodes.length,
        itemBuilder: (context, index) {
          final country = widget.countryCodes[index];
          final isSelected = country.code == _selectedCountry.code;

          return Semantics(
            selected: isSelected,
            label: '${country.code} ${country.dialCode}',
            child: ListTile(
              leading: Text(
                country.flag,
                style: const TextStyle(fontSize: 24),
              ),
              title: Text(
                country.code,
                style: TextStyle(
                  color: colors.textPrimary,
                  fontWeight: isSelected ? FontWeight.w600 : null,
                ),
              ),
              subtitle: Text(
                country.dialCode,
                style: TextStyle(color: colors.textSecondary),
              ),
              trailing:
                  isSelected ? Icon(Icons.check, color: colors.primary) : null,
              onTap: () {
                _onCountrySelected(country);
                Navigator.pop(context);
              },
            ),
          );
        },
      );
    }

    Widget buildTitle() {
      return Padding(
        padding: EdgeInsets.all(spacing.lg),
        child: Text(
          widget.pickerTitle,
          style: TextStyle(
            fontSize: theme.typography.titleMedium,
            fontWeight: FontWeight.w600,
            color: colors.textPrimary,
          ),
        ),
      );
    }

    if (!Responsive.isMobile(context)) {
      showDialog<void>(
        context: context,
        builder: (context) {
          return Dialog(
            backgroundColor: colors.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(theme.radius.xl),
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: sizing.dialogMaxWidth,
                maxHeight: sizing.dialogMaxWidth,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  buildTitle(),
                  Flexible(child: buildList(context)),
                ],
              ),
            ),
          );
        },
      );
      return;
    }

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(theme.radius.xl),
        ),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              buildTitle(),
              Flexible(child: buildList(context)),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.appTheme;
    final colors = theme.colors;
    final spacing = theme.spacing;

    return AppTextField(
      controller: widget.controller,
      label: widget.label,
      hint: widget.hint,
      errorText: widget.errorText,
      enabled: widget.enabled,
      keyboardType: TextInputType.phone,
      validator: widget.validator,
      autovalidateMode: widget.autovalidateMode,
      onChanged: (_) => _notifyChange(),
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(15),
      ],
      prefixIcon: Semantics(
        label: 'Country code ${_selectedCountry.dialCode}. Tap to change.',
        button: true,
        child: MouseRegion(
          cursor: widget.enabled
              ? SystemMouseCursors.click
              : SystemMouseCursors.basic,
          child: GestureDetector(
            onTap: widget.enabled ? _showCountryPicker : null,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: spacing.md),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _selectedCountry.flag,
                    style: const TextStyle(fontSize: 20),
                  ),
                  SizedBox(width: spacing.xs),
                  Text(
                    _selectedCountry.dialCode,
                    style: TextStyle(
                      color: colors.textPrimary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Icon(
                    Icons.arrow_drop_down,
                    color: colors.textSecondary,
                  ),
                  Container(
                    width: 1,
                    height: 24,
                    margin: EdgeInsets.only(left: spacing.xs),
                    color: colors.border,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
