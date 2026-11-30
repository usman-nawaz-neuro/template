import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:template/core/theme/app_dimens.dart';
import 'package:template/core/theme/app_typography.dart';
import 'package:template/core/theme/colors/app_colors.dart';

/// Light and dark come from one builder so they can't drift. [mode] is the
/// runtime switch: `AppTheme.setMode(ThemeMode.dark)` from anywhere.
abstract final class AppTheme {
  const AppTheme._();

  static const _prefsKey = 'app_theme_mode';

  static final ValueNotifier<ThemeMode> mode = ValueNotifier<ThemeMode>(
    ThemeMode.system,
  );

  static Future<void> restore() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final stored = prefs.getString(_prefsKey);
      mode.value = ThemeMode.values.firstWhere(
        (m) => m.name == stored,
        orElse: () => mode.value,
      );
    } catch (_) {}
  }

  static Future<void> setMode(ThemeMode value) async {
    if (mode.value == value) return;
    mode.value = value;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_prefsKey, value.name);
    } catch (_) {}
  }

  static Future<void> toggle() =>
      setMode(mode.value == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark);

  static ThemeData get light => _build(AppColors.light, Brightness.light);

  static ThemeData get dark => _build(AppColors.dark, Brightness.dark);

  static ThemeData _build(AppColors c, Brightness brightness) {
    final d = AppDimens.scaled();
    final text = AppTypography.textTheme(c);

    final scheme =
        ColorScheme.fromSeed(
          seedColor: c.primary,
          brightness: brightness,
        ).copyWith(
          primary: c.primary,
          onPrimary: c.onPrimary,
          secondary: c.secondary,
          onSecondary: c.onSecondary,
          surface: c.surface,
          onSurface: c.textPrimary,
          surfaceContainerHighest: c.surfaceVariant,
          error: c.error,
          onError: c.onStatus,
          outline: c.divider,
          shadow: c.shadow,
          scrim: c.overlay,
        );

    final mdRadius = BorderRadius.circular(d.radiusMd);
    final lgRadius = BorderRadius.circular(d.radiusLg);

    OutlineInputBorder inputBorderWith(Color color, double width) =>
        OutlineInputBorder(
          borderRadius: mdRadius,
          borderSide: BorderSide(color: color, width: width),
        );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: c.scaffoldBackground,
      canvasColor: c.surface,
      dividerColor: c.divider,
      splashFactory: InkSparkle.splashFactory,
      textTheme: text,
      primaryTextTheme: text,

      extensions: <ThemeExtension<dynamic>>[c, d],

      appBarTheme: AppBarTheme(
        backgroundColor: c.scaffoldBackground,
        foregroundColor: c.textPrimary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        shadowColor: c.shadow,
        centerTitle: true,
        titleTextStyle: text.titleLarge,
        iconTheme: IconThemeData(color: c.iconPrimary, size: d.iconMd),
        actionsIconTheme: IconThemeData(color: c.iconPrimary, size: d.iconMd),
        systemOverlayStyle: brightness == Brightness.light
            ? SystemUiOverlayStyle.dark
            : SystemUiOverlayStyle.light,
      ),

      iconTheme: IconThemeData(color: c.iconPrimary, size: d.iconMd),
      primaryIconTheme: IconThemeData(color: c.iconPrimary, size: d.iconMd),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: c.buttonPrimaryBackground,
          foregroundColor: c.buttonPrimaryForeground,
          disabledBackgroundColor: c.buttonDisabledBackground,
          disabledForegroundColor: c.buttonDisabledForeground,
          minimumSize: Size.fromHeight(d.buttonHeight),
          elevation: 0,
          shadowColor: c.shadow,
          textStyle: text.labelLarge,
          shape: RoundedRectangleBorder(borderRadius: mdRadius),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: c.buttonPrimaryBackground,
          foregroundColor: c.buttonPrimaryForeground,
          disabledBackgroundColor: c.buttonDisabledBackground,
          disabledForegroundColor: c.buttonDisabledForeground,
          minimumSize: Size.fromHeight(d.buttonHeight),
          textStyle: text.labelLarge,
          shape: RoundedRectangleBorder(borderRadius: mdRadius),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: c.buttonSecondaryBackground,
          foregroundColor: c.buttonSecondaryForeground,
          disabledForegroundColor: c.buttonDisabledForeground,
          minimumSize: Size.fromHeight(d.buttonHeight),
          textStyle: text.labelLarge,
          side: BorderSide(color: c.buttonBorder, width: d.borderWidth),
          shape: RoundedRectangleBorder(borderRadius: mdRadius),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: c.buttonSecondaryForeground,
          disabledForegroundColor: c.buttonDisabledForeground,
          textStyle: text.labelLarge,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(d.radiusSm),
          ),
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: c.iconPrimary,
          disabledForegroundColor: c.textDisabled,
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: c.primary,
        foregroundColor: c.onPrimary,
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: lgRadius),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: c.inputFill,
        isDense: true,
        contentPadding: EdgeInsets.symmetric(horizontal: d.md, vertical: d.md),
        hintStyle: text.bodyMedium?.copyWith(color: c.inputHint),
        labelStyle: text.bodyMedium?.copyWith(color: c.textSecondary),
        floatingLabelStyle: text.bodySmall?.copyWith(
          color: c.inputBorderFocused,
        ),
        errorStyle: text.bodySmall?.copyWith(color: c.error),
        helperStyle: text.bodySmall?.copyWith(color: c.textTertiary),
        prefixIconColor: c.inputIcon,
        suffixIconColor: c.inputIcon,
        border: inputBorderWith(c.inputBorder, d.borderWidth),
        enabledBorder: inputBorderWith(c.inputBorder, d.borderWidth),
        focusedBorder: inputBorderWith(
          c.inputBorderFocused,
          d.borderWidthFocused,
        ),
        errorBorder: inputBorderWith(c.inputBorderError, d.borderWidth),
        focusedErrorBorder: inputBorderWith(
          c.inputBorderError,
          d.borderWidthFocused,
        ),
        disabledBorder: inputBorderWith(c.divider, d.borderWidth),
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: c.primary,
        selectionColor: c.primary.withValues(alpha: 0.3),
        selectionHandleColor: c.primary,
      ),

      cardTheme: CardThemeData(
        color: c.surface,
        surfaceTintColor: Colors.transparent,
        shadowColor: c.shadow,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: mdRadius,
          side: BorderSide(color: c.divider, width: d.borderWidth),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: c.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        titleTextStyle: text.titleLarge,
        contentTextStyle: text.bodyMedium,
        shape: RoundedRectangleBorder(borderRadius: lgRadius),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: c.surface,
        surfaceTintColor: Colors.transparent,
        modalBarrierColor: c.overlay,
        elevation: 0,
        showDragHandle: true,
        dragHandleColor: c.divider,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(d.radiusLg)),
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: c.surface,
        surfaceTintColor: Colors.transparent,
        textStyle: text.bodyMedium,
        shape: RoundedRectangleBorder(borderRadius: mdRadius),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: c.textPrimary,
        contentTextStyle: text.bodyMedium?.copyWith(color: c.textInverse),
        actionTextColor: c.primary,
        behavior: SnackBarBehavior.floating,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: mdRadius),
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: c.textPrimary,
          borderRadius: BorderRadius.circular(d.radiusSm),
        ),
        textStyle: text.bodySmall?.copyWith(color: c.textInverse),
      ),

      listTileTheme: ListTileThemeData(
        iconColor: c.iconSecondary,
        textColor: c.textPrimary,
        titleTextStyle: text.bodyLarge,
        subtitleTextStyle: text.bodySmall,
        contentPadding: EdgeInsets.symmetric(horizontal: d.md),
        shape: RoundedRectangleBorder(borderRadius: mdRadius),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: c.surfaceVariant,
        selectedColor: c.primary,
        disabledColor: c.buttonDisabledBackground,
        labelStyle: text.labelMedium,
        secondaryLabelStyle: text.labelMedium?.copyWith(color: c.onPrimary),
        side: BorderSide(color: c.divider, width: d.borderWidth),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(d.radiusPill),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: c.divider,
        thickness: d.borderWidth,
        space: d.borderWidth,
      ),

      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (s) =>
              s.contains(WidgetState.selected) ? c.primary : Colors.transparent,
        ),
        checkColor: WidgetStatePropertyAll(c.onPrimary),
        side: BorderSide(color: c.inputBorder, width: d.borderWidthFocused),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(d.radiusSm),
        ),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? c.primary : c.inputBorder,
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? c.onPrimary : c.surface,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (s) =>
              s.contains(WidgetState.selected) ? c.primary : c.surfaceVariant,
        ),
        trackOutlineColor: WidgetStatePropertyAll(c.divider),
        overlayColor: WidgetStatePropertyAll(c.primary.withValues(alpha: 0.12)),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: c.primary,
        inactiveTrackColor: c.surfaceVariant,
        thumbColor: c.primary,
        overlayColor: c.primary.withValues(alpha: 0.12),
        valueIndicatorColor: c.textPrimary,
        valueIndicatorTextStyle: text.labelSmall?.copyWith(
          color: c.textInverse,
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: c.primary,
        linearTrackColor: c.surfaceVariant,
        circularTrackColor: c.surfaceVariant,
      ),

      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: c.surface,
        selectedItemColor: c.primary,
        unselectedItemColor: c.iconSecondary,
        selectedLabelStyle: text.labelSmall?.copyWith(color: c.primary),
        unselectedLabelStyle: text.labelSmall,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: c.surface,
        indicatorColor: c.primary.withValues(alpha: 0.15),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        labelTextStyle: WidgetStatePropertyAll(text.labelSmall),
        iconTheme: WidgetStateProperty.resolveWith(
          (s) => IconThemeData(
            size: d.iconMd,
            color: s.contains(WidgetState.selected)
                ? c.primary
                : c.iconSecondary,
          ),
        ),
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: c.primary,
        unselectedLabelColor: c.textSecondary,
        labelStyle: text.labelLarge?.copyWith(color: c.primary),
        unselectedLabelStyle: text.labelLarge,
        indicatorColor: c.primary,
        dividerColor: c.divider,
      ),

      datePickerTheme: DatePickerThemeData(
        backgroundColor: c.surface,
        surfaceTintColor: Colors.transparent,
        headerBackgroundColor: c.primary,
        headerForegroundColor: c.onPrimary,
        shape: RoundedRectangleBorder(borderRadius: lgRadius),
      ),
      timePickerTheme: TimePickerThemeData(
        backgroundColor: c.surface,
        dialBackgroundColor: c.surfaceVariant,
        dialHandColor: c.primary,
        shape: RoundedRectangleBorder(borderRadius: lgRadius),
      ),
    );
  }
}
