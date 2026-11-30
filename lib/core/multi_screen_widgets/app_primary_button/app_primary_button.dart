import 'package:flutter/material.dart';

import 'package:template/core/theme/theme_x.dart';

enum AppButtonVariant { primary, secondary, text, danger }

/// [isLoading] swaps the label for a spinner and blocks taps, so a form can't
/// be double-submitted.
class AppPrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final bool isLoading;
  final bool expand;
  final IconData? icon;

  const AppPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.isLoading = false,
    this.expand = true,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final onTap = isLoading ? null : onPressed;
    final child = _ButtonContent(
      label: label,
      icon: icon,
      isLoading: isLoading,
    );

    final button = switch (variant) {
      AppButtonVariant.primary => ElevatedButton(
        onPressed: onTap,
        child: child,
      ),
      AppButtonVariant.secondary => OutlinedButton(
        onPressed: onTap,
        child: child,
      ),
      AppButtonVariant.text => TextButton(onPressed: onTap, child: child),
      AppButtonVariant.danger => ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: context.colors.error,
          foregroundColor: context.colors.onStatus,
        ),
        child: child,
      ),
    };

    return expand ? SizedBox(width: double.infinity, child: button) : button;
  }
}

class _ButtonContent extends StatelessWidget {
  final String label;
  final IconData? icon;
  final bool isLoading;

  const _ButtonContent({
    required this.label,
    required this.icon,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    final dimens = context.dimens;

    if (isLoading) {
      return SizedBox.square(
        dimension: dimens.iconSm,
        child: CircularProgressIndicator(
          strokeWidth: dimens.borderWidthFocused,
          color: DefaultTextStyle.of(context).style.color,
        ),
      );
    }

    if (icon == null) return Text(label);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: dimens.iconSm),
        SizedBox(width: dimens.sm),
        Text(label),
      ],
    );
  }
}
