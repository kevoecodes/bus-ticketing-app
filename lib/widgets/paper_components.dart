import 'package:flutter/material.dart';
import '../themes/app_theme.dart';

// Paper-like card component
class PaperCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final VoidCallback? onTap;
  final double? elevation;
  final Color? backgroundColor;

  const PaperCard({
    Key? key,
    required this.child,
    this.padding,
    this.margin,
    this.onTap,
    this.elevation,
    this.backgroundColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    Widget cardContent = Container(
      padding: padding ?? const EdgeInsets.all(16),
      child: child,
    );

    if (onTap != null) {
      cardContent = InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: cardContent,
      );
    }

    return Container(
      margin: margin,
      child: Card(
        color: backgroundColor ?? theme.cardTheme.color,
        elevation: elevation ?? 2,
        child: cardContent,
      ),
    );
  }
}

// Paper-like container with shadow
class PaperContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color? backgroundColor;
  final Border? border;
  final BorderRadiusGeometry? borderRadius;
  final double? elevation;

  const PaperContainer({
    Key? key,
    required this.child,
    this.padding,
    this.margin,
    this.backgroundColor,
    this.border,
    this.borderRadius,
    this.elevation,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final borderColor = isDark ? AppTheme.darkBorder : AppTheme.mediumGray;
    final shadowColor = isDark 
        ? Colors.black.withValues(alpha: 0.5)
        : AppTheme.shadowGray.withValues(alpha: 0.3);
    
    return Container(
      margin: margin,
      decoration: BoxDecoration(
        color: backgroundColor ?? theme.cardTheme.color,
        border: border ?? Border.all(color: borderColor, width: 0.5),
        borderRadius: borderRadius ?? BorderRadius.circular(8),
        boxShadow: elevation != null
            ? [
                BoxShadow(
                  color: shadowColor,
                  blurRadius: elevation! * 2,
                  offset: Offset(0, elevation! / 2),
                ),
              ]
            : [
                BoxShadow(
                  color: shadowColor.withValues(alpha: 0.2),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
      ),
      padding: padding ?? const EdgeInsets.all(16),
      child: child,
    );
  }
}

// Paper-like divider
class PaperDivider extends StatelessWidget {
  final double? thickness;
  final Color? color;
  final double? indent;
  final double? endIndent;

  const PaperDivider({
    Key? key,
    this.thickness,
    this.color,
    this.indent,
    this.endIndent,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dividerColor = color ?? theme.dividerTheme.color;
    
    return Divider(
      thickness: thickness ?? 1,
      color: dividerColor,
      indent: indent,
      endIndent: endIndent,
    );
  }
}

// Paper-like list tile
class PaperListTile extends StatelessWidget {
  final Widget? leading;
  final Widget title;
  final Widget? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? contentPadding;
  final bool dense;

  const PaperListTile({
    Key? key,
    this.leading,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.contentPadding,
    this.dense = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textColor = theme.colorScheme.onSurface;
    final subtitleColor = theme.textTheme.bodyMedium?.color ?? textColor.withValues(alpha: 0.7);
    
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: contentPadding ?? const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            if (leading != null) ...[
              IconTheme(
                data: IconThemeData(
                  color: textColor,
                  size: 24,
                ),
                child: leading!,
              ),
              const SizedBox(width: 16),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  DefaultTextStyle(
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: textColor,
                      overflow: TextOverflow.ellipsis,
                    ),
                    maxLines: 1,
                    child: title,
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 4),
                    DefaultTextStyle(
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: subtitleColor,
                        overflow: TextOverflow.ellipsis,
                      ),
                      maxLines: 2,
                      child: subtitle!,
                    ),
                  ],
                ],
              ),
            ),
            if (trailing != null) ...[
              const SizedBox(width: 16),
              IconTheme(
                data: IconThemeData(
                  color: subtitleColor,
                  size: 16,
                ),
                child: trailing!,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// Paper-like chip
class PaperChip extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final VoidCallback? onDeleted;
  final Widget? avatar;
  final Color? backgroundColor;
  final Color? textColor;
  final bool selected;

  const PaperChip({
    Key? key,
    required this.label,
    this.onTap,
    this.onDeleted,
    this.avatar,
    this.backgroundColor,
    this.textColor,
    this.selected = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryColor = theme.colorScheme.primary;
    final surfaceColor = theme.cardTheme.color ?? theme.colorScheme.surface;
    final onPrimaryColor = theme.colorScheme.onPrimary;
    final onSurfaceColor = theme.colorScheme.onSurface;
    final borderColor = theme.brightness == Brightness.dark 
        ? AppTheme.darkBorder 
        : AppTheme.mediumGray;
    
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: selected
              ? primaryColor
              : backgroundColor ?? surfaceColor,
          border: Border.all(
            color: selected ? primaryColor : borderColor,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (avatar != null) ...[
              avatar!,
              const SizedBox(width: 6),
            ],
            Flexible(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: selected
                      ? onPrimaryColor
                      : textColor ?? onSurfaceColor,
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
            if (onDeleted != null) ...[
              const SizedBox(width: 6),
              GestureDetector(
                onTap: onDeleted,
                child: Icon(
                  Icons.close,
                  size: 16,
                  color: selected
                      ? onPrimaryColor
                      : textColor ?? onSurfaceColor,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// Paper-like badge
class PaperBadge extends StatelessWidget {
  final Widget child;
  final String? label;
  final int? count;
  final Color? backgroundColor;
  final Color? textColor;
  final bool showBadge;

  const PaperBadge({
    Key? key,
    required this.child,
    this.label,
    this.count,
    this.backgroundColor,
    this.textColor,
    this.showBadge = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (!showBadge || (label == null && count == null)) {
      return child;
    }

    final theme = Theme.of(context);
    final badgeBackgroundColor = backgroundColor ?? theme.colorScheme.primary;
    final badgeTextColor = textColor ?? theme.colorScheme.onPrimary;

    String badgeText = label ?? (count != null ? count.toString() : '');
    if (count != null && count! > 99) {
      badgeText = '99+';
    }

    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        Positioned(
          right: 0,
          top: 0,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: badgeBackgroundColor,
              borderRadius: BorderRadius.circular(10),
            ),
            constraints: const BoxConstraints(
              minWidth: 16,
              minHeight: 16,
            ),
            child: Text(
              badgeText,
              style: TextStyle(
                color: badgeTextColor,
                fontSize: 10,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
              overflow: TextOverflow.visible,
            ),
          ),
        ),
      ],
    );
  }
}