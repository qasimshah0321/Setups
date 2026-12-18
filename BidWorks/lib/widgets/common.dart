import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

/// Image from a bundled asset path (`assets/...`) or a network URL,
/// with a neutral placeholder while loading or on failure.
class AppImage extends StatelessWidget {
  const AppImage(this.url, {super.key, this.radius = 0, this.width, this.height, this.fit = BoxFit.cover});

  final String url;
  final double radius;
  final double? width;
  final double? height;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    Widget placeholder([bool failed = false]) => Container(
          width: width,
          height: height,
          color: AppColors.surfaceContainer,
          alignment: Alignment.center,
          child: failed
              ? const Icon(Icons.image_outlined, color: AppColors.outline)
              : const SizedBox.shrink(),
        );

    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: url.startsWith('assets/')
          ? Image.asset(
              url,
              width: width,
              height: height,
              fit: fit,
              errorBuilder: (c, e, s) => placeholder(true),
            )
          : Image.network(
              url,
              width: width,
              height: height,
              fit: fit,
              loadingBuilder: (c, child, progress) => progress == null ? child : placeholder(),
              errorBuilder: (c, e, s) => placeholder(true),
            ),
    );
  }
}

/// Round avatar: photo if [url] is given, otherwise initials.
class Avatar extends StatelessWidget {
  // Not const: the default colour follows the active colour scheme.
  Avatar({super.key, this.url, this.initials = '', this.size = 44, Color? color})
      : color = color ?? AppColors.secondaryContainer;

  final String? url;
  final String initials;
  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    if (url != null) {
      return Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.outlineVariant),
        ),
        child: AppImage(url!, width: size, height: size, radius: size),
      );
    }
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: Text(initials, style: AppText.labelLg.copyWith(color: AppColors.primary)),
    );
  }
}

class PrimaryButton extends StatelessWidget {
  // Not const: the default colour follows the active colour scheme.
  PrimaryButton(this.label, {super.key, this.onPressed, this.icon, Color? color, this.foreground = AppColors.onPrimary})
      : color = color ?? AppColors.primary;

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final Color color;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: color,
          foregroundColor: foreground,
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(horizontal: Gap.lg),
          textStyle: AppText.labelLg.copyWith(fontSize: 15),
        ),
        child: _ButtonLabel(label: label, icon: icon),
      ),
    );
  }
}

/// Icon + label for buttons; the label shrinks with an ellipsis instead of overflowing.
class _ButtonLabel extends StatelessWidget {
  const _ButtonLabel({required this.label, this.icon});

  final String label;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[Icon(icon, size: 18), const SizedBox(width: Gap.sm)],
        Flexible(child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, softWrap: false)),
      ],
    );
  }
}

class SecondaryButton extends StatelessWidget {
  const SecondaryButton(this.label,
      {super.key, this.onPressed, this.icon, this.foreground = AppColors.onSurface, this.height = 52});

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final Color foreground;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: AppColors.surfaceLowest,
          foregroundColor: foreground,
          side: const BorderSide(color: AppColors.outlineVariant),
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(horizontal: Gap.lg),
          textStyle: AppText.labelLg.copyWith(fontSize: 15),
        ),
        child: _ButtonLabel(label: label, icon: icon),
      ),
    );
  }
}

/// 40px round white button with a border, used for back/close/share actions.
/// [tooltip] is also the screen-reader label, so always pass one.
class CircleIconButton extends StatelessWidget {
  const CircleIconButton(this.icon, {super.key, this.onTap, this.size = 40, this.badge, this.tooltip});

  final IconData icon;
  final VoidCallback? onTap;
  final double size;
  final Widget? badge;
  final String? tooltip;

  /// Default label for the common header icons.
  String? get _label =>
      tooltip ??
      switch (icon) {
        Icons.arrow_back => 'Back',
        Icons.close => 'Close',
        _ => null,
      };

  @override
  Widget build(BuildContext context) {
    final button = Material(
      color: AppColors.surfaceLowest,
      shape: const CircleBorder(side: BorderSide(color: AppColors.outlineVariant)),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: size,
          height: size,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              Icon(icon, size: 20, color: AppColors.onSurface),
              if (badge != null) Positioned(top: 4, right: 4, child: badge!),
            ],
          ),
        ),
      ),
    );
    final label = _label;
    if (label == null) return button;
    return Tooltip(message: label, child: Semantics(button: true, label: label, child: button));
  }
}

/// Header row: back button, centred title, optional trailing widget.
class TopBar extends StatelessWidget {
  const TopBar({super.key, this.title, this.leadingIcon = Icons.arrow_back, this.onLeading, this.trailing});

  final String? title;
  final IconData leadingIcon;
  final VoidCallback? onLeading;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(Gap.page, Gap.sm, Gap.page, Gap.sm),
      child: Row(
        children: [
          CircleIconButton(leadingIcon, onTap: onLeading ?? () => Navigator.maybePop(context)),
          Expanded(
            child: title == null
                ? const SizedBox()
                : Text(title!, textAlign: TextAlign.center, style: AppText.headlineSm, overflow: TextOverflow.ellipsis),
          ),
          SizedBox(width: trailing == null ? 40 : null, child: trailing),
        ],
      ),
    );
  }
}

/// Header with "Step x of y" label and a progress bar, used in multi-step flows.
class StepHeader extends StatelessWidget {
  const StepHeader({super.key, required this.step, required this.total, this.leadingIcon = Icons.arrow_back, this.onLeading, this.trailing, this.showBar = true});

  final int step;
  final int total;
  final IconData leadingIcon;
  final VoidCallback? onLeading;
  final Widget? trailing;
  final bool showBar;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(Gap.page, Gap.sm, Gap.page, Gap.sm),
      child: Column(
        children: [
          Row(
            children: [
              CircleIconButton(leadingIcon, onTap: onLeading ?? () => Navigator.maybePop(context)),
              Expanded(
                child: Text('Step $step of $total',
                    textAlign: TextAlign.center, style: AppText.labelLg.copyWith(color: AppColors.primary)),
              ),
              SizedBox(width: trailing == null ? 40 : null, child: trailing),
            ],
          ),
          if (showBar) ...[
            const SizedBox(height: Gap.md),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: TweenAnimationBuilder<double>(
                tween: Tween(end: step / total),
                duration: const Duration(milliseconds: 250),
                builder: (_, v, _) => LinearProgressIndicator(
                  value: v,
                  minHeight: 8,
                  backgroundColor: AppColors.surfaceContainer,
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// White rounded card with a hairline border.
/// [elevated] adds a soft shadow, used for tappable listing cards so they read as objects.
class SurfaceCard extends StatelessWidget {
  const SurfaceCard({super.key, required this.child, this.padding = const EdgeInsets.all(Gap.lg), this.color = AppColors.surfaceLowest, this.onTap, this.borderColor = AppColors.outlineVariant, this.radius = Radii.md, this.elevated = false});

  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color color;
  final VoidCallback? onTap;
  final Color borderColor;
  final double radius;
  final bool elevated;

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
      side: BorderSide(color: elevated ? AppColors.outlineVariant.withValues(alpha: 0.6) : borderColor),
    );
    return Material(
      color: color,
      shape: shape,
      elevation: elevated ? 2 : 0,
      shadowColor: AppColors.scrim.withValues(alpha: 0.18),
      surfaceTintColor: Colors.transparent,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}

/// Small rounded label, e.g. status chips and tags.
class Pill extends StatelessWidget {
  // Not const: the default colours follow the active colour scheme.
  Pill(this.text, {super.key, Color? bg, Color? fg, this.icon})
      : bg = bg ?? AppColors.secondaryContainer,
        fg = fg ?? AppColors.onSecondaryContainer;

  Pill.status(Status s, {Key? key}) : this(s.label, key: key, bg: s.bg, fg: s.fg);

  final String text;
  final Color bg;
  final Color fg;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: Gap.sm, vertical: 3),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(99)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[Icon(icon, size: 14, color: fg), const SizedBox(width: 3)],
          Text(text, style: AppText.labelSm.copyWith(color: fg)),
        ],
      ),
    );
  }
}

/// Field with a label above it, as used in all Stitch forms.
class LabeledField extends StatelessWidget {
  const LabeledField({super.key, required this.label, this.initialValue, this.hint, this.prefix, this.suffix, this.maxLines = 1, this.obscure = false, this.keyboardType, this.controller, this.onChanged, this.maxLength, this.prefixIcon});

  final String label;
  final String? initialValue;
  final String? hint;
  final String? prefix;
  final Widget? suffix;
  final IconData? prefixIcon;
  final int maxLines;
  final bool obscure;
  final TextInputType? keyboardType;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final int? maxLength;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppText.labelMd.copyWith(color: AppColors.onSurfaceVariant)),
        const SizedBox(height: Gap.xs + 2),
        TextFormField(
          controller: controller,
          initialValue: controller == null ? initialValue : null,
          maxLines: obscure ? 1 : maxLines,
          obscureText: obscure,
          keyboardType: keyboardType,
          onChanged: onChanged,
          maxLength: maxLength,
          style: AppText.bodyMd,
          decoration: InputDecoration(
            hintText: hint,
            counterText: '',
            prefixIcon: prefixIcon == null ? null : Icon(prefixIcon, size: 18, color: AppColors.onSurfaceVariant),
            prefixText: prefix == null ? null : '$prefix ',
            prefixStyle: AppText.bodyMd.copyWith(color: AppColors.onSurfaceVariant),
            suffixIcon: suffix,
          ),
        ),
      ],
    );
  }
}

class LabeledDropdown extends StatefulWidget {
  const LabeledDropdown({super.key, required this.label, required this.items, this.initial});

  final String label;
  final List<String> items;
  final String? initial;

  @override
  State<LabeledDropdown> createState() => _LabeledDropdownState();
}

class _LabeledDropdownState extends State<LabeledDropdown> {
  late String value = widget.initial ?? widget.items.first;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label, style: AppText.labelMd.copyWith(color: AppColors.onSurfaceVariant)),
        const SizedBox(height: Gap.xs + 2),
        DropdownButtonFormField<String>(
          initialValue: value,
          isExpanded: true,
          icon: const Icon(Icons.expand_more, color: AppColors.onSurfaceVariant),
          borderRadius: BorderRadius.circular(Radii.base),
          dropdownColor: AppColors.surfaceLowest,
          style: AppText.bodyMd,
          items: [for (final i in widget.items) DropdownMenuItem(value: i, child: Text(i))],
          onChanged: (v) => setState(() => value = v ?? value),
        ),
      ],
    );
  }
}

/// Sticky white footer that holds the screen's main action(s).
class BottomActionBar extends StatelessWidget {
  const BottomActionBar({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surfaceLowest,
        border: Border(top: BorderSide(color: AppColors.outlineVariant)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(padding: const EdgeInsets.fromLTRB(Gap.page, Gap.md, Gap.page, Gap.md), child: child),
      ),
    );
  }
}

/// Section heading with an optional action link on the right.
class SectionTitle extends StatelessWidget {
  const SectionTitle(this.title, {super.key, this.action, this.onAction, this.trailing});

  final String title;
  final String? action;
  final VoidCallback? onAction;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(title, style: AppText.headlineSm)),
        ?trailing,
        if (action != null)
          GestureDetector(
            onTap: onAction,
            child: Text(action!, style: AppText.labelMd.copyWith(color: AppColors.primary)),
          ),
      ],
    );
  }
}

/// Label on the left, value on the right; used in summaries and breakdowns.
class InfoRow extends StatelessWidget {
  const InfoRow(this.label, this.value, {super.key, this.valueStyle, this.labelStyle, this.valueWidget});

  final String label;
  final String value;
  final TextStyle? valueStyle;
  final TextStyle? labelStyle;
  final Widget? valueWidget;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: Gap.xs + 2),
      child: Row(
        children: [
          Expanded(
            child: Text(label, style: labelStyle ?? AppText.bodyMd.copyWith(color: AppColors.onSurfaceVariant)),
          ),
          valueWidget ?? Text(value, style: valueStyle ?? AppText.labelLg),
        ],
      ),
    );
  }
}

/// Selectable card with an icon, title and caption (e.g. Email / SMS, Online / Onsite).
class ChoiceTile extends StatelessWidget {
  const ChoiceTile({super.key, required this.icon, required this.title, this.caption, required this.selected, required this.onTap});

  final IconData icon;
  final String title;
  final String? caption;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      onTap: onTap,
      color: selected ? AppColors.secondaryContainer : AppColors.surfaceLowest,
      borderColor: selected ? AppColors.primary : AppColors.outlineVariant,
      padding: const EdgeInsets.all(Gap.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: selected ? AppColors.primary : AppColors.onSurfaceVariant),
          const SizedBox(height: Gap.sm),
          Text(title, style: AppText.labelLg),
          if (caption != null) ...[
            const SizedBox(height: 2),
            Text(caption!, style: AppText.bodySm),
          ],
        ],
      ),
    );
  }
}

/// Logo square with the gavel mark.
class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.size = 48, this.inverted = false});

  final double size;
  final bool inverted;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: inverted ? AppColors.surfaceLowest : null,
        gradient: inverted ? null : AppColors.brandGradient,
        borderRadius: BorderRadius.circular(size * 0.28),
      ),
      child: Icon(Icons.gavel, size: size * 0.5, color: inverted ? AppColors.primary : AppColors.onPrimary),
    );
  }
}

void showComingSoon(BuildContext context, String what) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text('$what is not connected yet')));
}
