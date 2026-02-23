import 'package:flutter/material.dart';
import '../themes/app_theme.dart';

enum PaperButtonType { primary, secondary, outline, text }

class PaperButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final PaperButtonType type;
  final IconData? icon;
  final bool isLoading;
  final double? width;
  final EdgeInsets? padding;

  const PaperButton({
    Key? key,
    required this.text,
    this.onPressed,
    this.type = PaperButtonType.primary,
    this.icon,
    this.isLoading = false,
    this.width,
    this.padding,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Widget buttonContent = _buildButtonContent();

    switch (type) {
      case PaperButtonType.primary:
        return SizedBox(
          width: width,
          child: ElevatedButton(
            onPressed: isLoading ? null : onPressed,
            style: ElevatedButton.styleFrom(
              padding: padding ?? const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
            ),
            child: buttonContent,
          ),
        );

      case PaperButtonType.secondary:
        return SizedBox(
          width: width,
          child: ElevatedButton(
            onPressed: isLoading ? null : onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.paperWhite,
              foregroundColor: AppTheme.inkBlack,
              side: const BorderSide(color: AppTheme.mediumGray, width: 1),
              elevation: 1,
              padding: padding ?? const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
            ),
            child: buttonContent,
          ),
        );

      case PaperButtonType.outline:
        return SizedBox(
          width: width,
          child: OutlinedButton(
            onPressed: isLoading ? null : onPressed,
            style: OutlinedButton.styleFrom(
              padding: padding ?? const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
            ),
            child: buttonContent,
          ),
        );

      case PaperButtonType.text:
        return SizedBox(
          width: width,
          child: TextButton(
            onPressed: isLoading ? null : onPressed,
            style: TextButton.styleFrom(
              padding: padding ?? const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            ),
            child: buttonContent,
          ),
        );
    }
  }

  Widget _buildButtonContent() {
    if (isLoading) {
      return const SizedBox(
        height: 20,
        width: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          color: AppTheme.paperWhite,
        ),
      );
    }

    if (icon != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 18),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              text,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
        ],
      );
    }

    return Text(
      text,
      overflow: TextOverflow.ellipsis,
      maxLines: 1,
      textAlign: TextAlign.center,
    );
  }
}

// Paper-like floating action button
class PaperFloatingActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final String? tooltip;

  const PaperFloatingActionButton({
    Key? key,
    required this.icon,
    this.onPressed,
    this.tooltip,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: onPressed,
      tooltip: tooltip,
      backgroundColor: AppTheme.inkBlack,
      foregroundColor: AppTheme.paperWhite,
      elevation: 4,
      shape: const CircleBorder(),
      child: Icon(icon),
    );
  }
}