import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:spdrivercalendar/theme/app_bar_color.dart';
import 'package:spdrivercalendar/theme/app_theme.dart';

class AppBarColorSettings extends StatelessWidget {
  const AppBarColorSettings({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.borderRadius),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
        child: ValueListenableBuilder<AppBarColorSelection>(
          valueListenable: AppBarColorChoice.selected,
          builder: (context, colors, _) {
            final dark = theme.brightness == Brightness.dark;
            final stored = dark ? colors.dark : colors.light;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'App bar',
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 2),
                Text(
                  dark
                      ? 'The colour of the bar while dark mode is on.'
                      : 'The colour of the bar while dark mode is off.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                  ),
                ),
                const SizedBox(height: 8),
                _colorRow(
                  context,
                  label: dark ? 'Dark' : 'Light',
                  dark: dark,
                  stored: stored,
                ),
                if (stored != null)
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton(
                      onPressed: () => AppBarColorChoice.useDefault(dark: dark),
                      child: const Text('Use default colour'),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _colorRow(
    BuildContext context, {
    required String label,
    required bool dark,
    required int? stored,
  }) {
    final custom = _customColor(stored);
    return Wrap(
      children: [
        for (final color in AppBarColorChoice.choices)
          _Swatch(
            color: color,
            group: label,
            selected: _isSelected(color, stored: stored, dark: dark),
            onTap: () => AppBarColorChoice.select(color, dark: dark),
          ),
        if (custom != null)
          _Swatch(
            color: custom,
            group: label,
            selected: true,
            onTap: () => _pickColor(context, custom, dark: dark),
          ),
        _PickerButton(
          onTap: () => _pickColor(
            context,
            AppBarColorChoice.resolve(dark: dark, stored: stored),
            dark: dark,
          ),
        ),
      ],
    );
  }

  bool _isSelected(Color color, {required int? stored, required bool dark}) {
    final current = AppBarColorChoice.resolve(dark: dark, stored: stored);
    return current.toARGB32() == color.toARGB32();
  }

  Color? _customColor(int? stored) {
    if (stored == null) return null;
    final known = AppBarColorChoice.choices.any(
      (color) => color.toARGB32() == stored,
    );
    if (known) return null;
    return Color(stored);
  }

  Future<void> _pickColor(
    BuildContext context,
    Color current, {
    required bool dark,
  }) async {
    var picked = current;
    final saved = await showDialog<Color>(
      context: context,
      builder: (dialogContext) {
        final screen = MediaQuery.sizeOf(dialogContext);
        final width = screen.width * 0.9 < 420 ? screen.width * 0.9 : 420.0;
        return AlertDialog(
          insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          title: const Text('App bar colour'),
          content: SizedBox(
            width: width,
            child: SingleChildScrollView(
              child: ColorPicker(
                pickerColor: current,
                onColorChanged: (color) => picked = color,
                enableAlpha: false,
                pickerAreaHeightPercent: 0.55,
                labelTypes: const [],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, picked),
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
    if (saved != null) await AppBarColorChoice.select(saved, dark: dark);
  }
}

class _Swatch extends StatelessWidget {
  const _Swatch({
    required this.color,
    required this.group,
    required this.selected,
    required this.onTap,
  });

  final Color color;
  final String group;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final onColor = AppBarColorChoice.foregroundFor(color);
    final luminance = color.computeLuminance();
    final needsRing = luminance < 0.25 || luminance > 0.85;
    final outline = selected
        ? Theme.of(context).colorScheme.onSurface
        : needsRing
            ? const Color(0xFF9E9E9E)
            : Colors.transparent;

    return SizedBox(
      key: ValueKey('$group-${color.toARGB32()}'),
      width: 48,
      height: 48,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Center(
          child: Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(
                color: outline,
                width: selected ? 2 : (needsRing ? 1.5 : 1),
              ),
            ),
            child: selected
                ? Icon(Icons.check, size: 16, color: onColor)
                : null,
          ),
        ),
      ),
    );
  }
}

class _PickerButton extends StatelessWidget {
  const _PickerButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 48,
      height: 48,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Center(
          child: Icon(
            Icons.colorize,
            size: 22,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ),
    );
  }
}
