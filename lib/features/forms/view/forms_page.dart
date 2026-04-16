import 'package:flutter/material.dart';

import '../../../app/theme/app_icon_tokens.dart';
import '../../../app/theme/app_motion.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../app/theme/theme_context_extension.dart';
import '../../../app/widgets/app_section_card.dart';

class FormsPage extends StatefulWidget {
  const FormsPage({super.key});

  static const routeName = '/forms';

  @override
  State<FormsPage> createState() => _FormsPageState();
}

class _FormsPageState extends State<FormsPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();
  bool _receiveUpdates = true;
  bool _acceptGuidelines = false;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    await Future<void>.delayed(AppMotion.medium);

    if (!mounted) {
      return;
    }

    setState(() {
      _isSubmitting = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Form submitted. Snackbar colors and typography also come from the app theme.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final colors = context.colors;

    return Scaffold(
      appBar: AppBar(title: const Text('Forms Demo')),
      body: ListView(
        padding: AppSpacing.screenPadding,
        children: [
          AppSectionCard(
            title: 'Reusable input styling',
            subtitle:
                'Text fields, selection controls, spacing, and buttons all read from the same design-system layer.',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'This screen is intentionally simple so beginners can see how far ThemeData goes before custom widgets are necessary.',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: AppSpacing.sm),
                Row(
                  children: [
                    Icon(Icons.check_circle_outline, color: colors.success),
                    const SizedBox(width: AppSpacing.xs),
                    Expanded(
                      child: Text(
                        'Use widget-level styling only when the theme cannot express the rule cleanly.',
                        style: theme.textTheme.bodySmall,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Form(
            key: _formKey,
            child: AppSectionCard(
              title: 'Example form',
              subtitle:
                  'Validation, disabled states, helper text, and loading feedback should look intentional in both light and dark mode.',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: 'Display name',
                      hintText: 'Enter your name',
                      helperText: 'Shown in greetings and cards.',
                      prefixIcon: Icon(Icons.person_outline),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter a name.';
                      }

                      return null;
                    },
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextFormField(
                    controller: _emailController,
                    decoration: const InputDecoration(
                      labelText: 'Email address',
                      hintText: 'you@example.com',
                      helperText: 'Used for tutorial updates.',
                      prefixIcon: Icon(Icons.email_outlined),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter an email address.';
                      }

                      if (!value.contains('@')) {
                        return 'Enter a valid email address.';
                      }

                      return null;
                    },
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextFormField(
                    controller: _messageController,
                    maxLines: 4,
                    decoration: const InputDecoration(
                      labelText: 'Notes',
                      hintText: 'Describe what you notice when the theme changes.',
                      alignLabelWithHint: true,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    value: _receiveUpdates,
                    onChanged: (value) {
                      setState(() {
                        _receiveUpdates = value;
                      });
                    },
                    title: const Text('Receive theme tips'),
                    subtitle: const Text(
                      'Selection control colors are set in the theme layer.',
                    ),
                  ),
                  CheckboxListTile(
                    value: _acceptGuidelines,
                    onChanged: (value) {
                      setState(() {
                        _acceptGuidelines = value ?? false;
                      });
                    },
                    title: const Text('I compared light and dark surfaces'),
                    subtitle: const Text(
                      'Disabled buttons should still communicate why they are unavailable.',
                    ),
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Divider(color: colors.outline),
                  const SizedBox(height: AppSpacing.sm),
                  FilledButton.icon(
                    onPressed: _acceptGuidelines && !_isSubmitting
                        ? _submit
                        : null,
                    icon: _isSubmitting
                        ? const SizedBox(
                            width: AppIconTokens.small,
                            height: AppIconTokens.small,
                            child: CircularProgressIndicator(strokeWidth: 2.5),
                          )
                        : const Icon(Icons.check_circle_outline),
                    label: Text(
                      _isSubmitting ? 'Submitting...' : 'Validate form',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
