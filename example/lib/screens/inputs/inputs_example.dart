import 'package:flutter/material.dart';
import 'package:mobintix_ui_kit/mobintix_ui_kit.dart';

class InputsExample extends StatelessWidget {
  const InputsExample({super.key});

  @override
  Widget build(BuildContext context) {
    final spacing = context.appSpacing;

    return Scaffold(
      appBar: const AppAppBar(title: 'Inputs'),
      body: SafeContent(
        child: ListView(
          padding: EdgeInsets.all(spacing.lg),
          children: [
            _section(context, 'Text Field'),
            const VSpace.md(),
            const AppTextField(
              label: 'Full Name',
              hint: 'Enter your full name',
              prefixIcon: Icon(Icons.person_outline),
            ),
            const VSpace.md(),
            const AppTextField(
              label: 'Email',
              hint: 'you@example.com',
              prefixIcon: Icon(Icons.email_outlined),
              keyboardType: TextInputType.emailAddress,
            ),
            const VSpace.md(),
            const AppTextField(
              label: 'Bio',
              hint: 'Tell us about yourself...',
              maxLines: 4,
            ),
            const VSpace.md(),
            AppTextField(
              label: 'With Error',
              hint: 'Type something',
              errorText: 'This field is required',
              prefixIcon: const Icon(Icons.warning_amber),
              validator: (v) => null,
            ),
            const VSpace.md(),
            const AppTextField(
              label: 'Disabled',
              hint: 'Cannot edit this',
              enabled: false,
            ),
            const VSpace.xl(),
            _section(context, 'Email Preset'),
            const VSpace.md(),
            AppTextField.email(
              label: 'Email Address',
              hint: 'you@company.com',
              validator: (value) {
                if (value == null || value.isEmpty) return 'Required';
                if (!value.contains('@')) return 'Invalid email';
                return null;
              },
            ),
            const VSpace.xl(),
            _section(context, 'Password Field'),
            const VSpace.md(),
            PasswordTextField(
              label: 'Password',
              hint: 'Enter your password',
              validator: (value) {
                if (value == null || value.isEmpty) return 'Required';
                if (value.length < 8) return 'Min 8 characters';
                return null;
              },
            ),
            const VSpace.xl(),
            _section(context, 'Search Field'),
            const VSpace.md(),
            SearchField(
              hint: 'Search products...',
              onChanged: (value) {},
            ),
            const VSpace.xl(),
            _section(context, 'PIN Input'),
            const VSpace.md(),
            PinInput(
              length: 6,
              onCompleted: (pin) {},
            ),
            const VSpace.md(),
            PinInput(
              length: 4,
              obscureText: true,
              onCompleted: (pin) {},
              errorText: 'Invalid PIN',
            ),
            const VSpace.xl(),
            _section(context, 'Phone Field'),
            const VSpace.md(),
            PhoneField(
              label: 'Phone Number',
              hint: 'Enter phone number',
              pickerTitle: 'Select Country',
              onChanged: (phone, country) {},
            ),
            const VSpace.xxl(),
          ],
        ),
      ),
    );
  }

  Widget _section(BuildContext context, String title) {
    return AppText.titleMedium(
      title,
      color: context.appColors.textSecondary,
    );
  }
}
