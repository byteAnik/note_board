import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 20;
  static const double xl = 24;
}

/// Colours the notice board needs that [ColorScheme] has no slot for.
@immutable
class NoticeColors extends ThemeExtension<NoticeColors> {
  const NoticeColors({
    required this.body,
    required this.readTitle,
    required this.readMeta,
    required this.skeletonBase,
    required this.skeletonHighlight,
  });

  final Color body;

  /// Read notices fade back.
  final Color readTitle;
  final Color readMeta;
  final Color skeletonBase;
  final Color skeletonHighlight;

  static const light = NoticeColors(
    body: Color(0xFF526274),
    readTitle: Color(0xFF7C8798),
    readMeta: Color(0xFFB4BDCA),
    skeletonBase: Color(0xFFDCE3EF),
    skeletonHighlight: Color(0xFFF1F4F9),
  );

  static const dark = NoticeColors(
    body: Color(0xFFB5C6CF),
    readTitle: Color(0xFF7F939E),
    readMeta: Color(0xFF5F747F),
    skeletonBase: Color(0xFF1B323D),
    skeletonHighlight: Color(0xFF28434F),
  );

  static NoticeColors of(BuildContext context) =>
      Theme.of(context).extension<NoticeColors>()!;

  @override
  NoticeColors copyWith({
    Color? body,
    Color? readTitle,
    Color? readMeta,
    Color? skeletonBase,
    Color? skeletonHighlight,
  }) => NoticeColors(
    body: body ?? this.body,
    readTitle: readTitle ?? this.readTitle,
    readMeta: readMeta ?? this.readMeta,
    skeletonBase: skeletonBase ?? this.skeletonBase,
    skeletonHighlight: skeletonHighlight ?? this.skeletonHighlight,
  );

  @override
  NoticeColors lerp(NoticeColors? other, double t) {
    if (other == null) return this;
    return NoticeColors(
      body: Color.lerp(body, other.body, t)!,
      readTitle: Color.lerp(readTitle, other.readTitle, t)!,
      readMeta: Color.lerp(readMeta, other.readMeta, t)!,
      skeletonBase: Color.lerp(skeletonBase, other.skeletonBase, t)!,
      skeletonHighlight: Color.lerp(
        skeletonHighlight,
        other.skeletonHighlight,
        t,
      )!,
    );
  }
}

class AppTheme {
  static const _brand = Color(0xFF0891B2);
  static const _ink = Color(0xFF0F2530);
  static const _danger = Color(0xFFE5484D);

  static ThemeData light(String languageCode) => _build(
    languageCode,
    ColorScheme.fromSeed(seedColor: _brand).copyWith(
      primary: _brand,
      onPrimary: Colors.white,
      primaryContainer: const Color(0xFFE6F6FA),
      surface: Colors.white,
      onSurface: _ink,
      onSurfaceVariant: const Color(0xFF8491A5),
      outline: const Color(0xFF9AA6B8),
      outlineVariant: const Color(0xFFDCE3EF),
      error: _danger,
      errorContainer: const Color(0xFFFCE9E8),
      inverseSurface: _ink,
      onInverseSurface: Colors.white,
    ),
    NoticeColors.light,
  );

  static ThemeData dark(String languageCode) => _build(
    languageCode,
    ColorScheme.fromSeed(
      seedColor: _brand,
      brightness: Brightness.dark,
    ).copyWith(
      primary: const Color(0xFF35BFDF),
      onPrimary: _ink,
      primaryContainer: const Color(0xFF133845),
      surface: const Color(0xFF0B1A21),
      onSurface: const Color(0xFFE6F1F5),
      onSurfaceVariant: const Color(0xFF93A8B3),
      outline: const Color(0xFF4F6A77),
      outlineVariant: const Color(0xFF24404C),
      error: _danger,
      errorContainer: const Color(0xFF43232A),
      inverseSurface: const Color(0xFFE6F1F5),
      onInverseSurface: _ink,
    ),
    NoticeColors.dark,
  );

  static ThemeData _build(
    String languageCode,
    ColorScheme colors,
    NoticeColors noticeColors,
  ) {
    final text = _textTheme(languageCode, colors.onSurface);
    return ThemeData(
      colorScheme: colors,
      scaffoldBackgroundColor: colors.surface,
      textTheme: text,
      extensions: [noticeColors],
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(textStyle: text.labelLarge),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          textStyle: text.labelLarge,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(
        labelTextStyle: WidgetStatePropertyAll(text.bodyMedium),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: colors.inverseSurface,
        actionTextColor: colors.error,
        contentTextStyle: text.bodyMedium?.copyWith(
          color: colors.onInverseSurface,
        ),
      ),
    );
  }

  /// Noto Sans has no Bangla letters, so Bangla uses its sister font. Weights
  /// are set here because google_fonts loads each weight as its own family.
  static TextTheme _textTheme(String languageCode, Color color) {
    TextStyle style(double size, FontWeight weight, {double? height}) =>
        languageCode == 'bn'
        ? GoogleFonts.notoSansBengali(
            fontSize: size,
            fontWeight: weight,
            height: height,
            color: color,
          )
        : GoogleFonts.notoSans(
            fontSize: size,
            fontWeight: weight,
            height: height,
            color: color,
          );

    return TextTheme(
      headlineSmall: style(21, FontWeight.w800),
      titleLarge: style(19, FontWeight.w800),
      // Notice title: unread, then read.
      titleMedium: style(16, FontWeight.w800, height: 1.25),
      titleSmall: style(16, FontWeight.w600, height: 1.25),
      bodyLarge: style(16, FontWeight.w400, height: 1.35),
      bodyMedium: style(14, FontWeight.w400, height: 1.5),
      bodySmall: style(14, FontWeight.w400),
      labelLarge: style(14, FontWeight.w700),
      labelMedium: style(14, FontWeight.w500),
      labelSmall: style(11, FontWeight.w800),
    );
  }
}
