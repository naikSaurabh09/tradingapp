
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

class TextStyleCustom {

  static final mainTheme = GoogleFonts.interTextTheme();

  static TextStyle headerLargeStyle = mainTheme.headlineLarge!.copyWith(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );
  static TextStyle headerMediumStyle = mainTheme.headlineMedium!.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.w400,
  );
  static TextStyle headerSmallStyle = mainTheme.headlineSmall!.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.normal,
  );


  static TextStyle subHeaderLargeStyle = mainTheme.bodyLarge!.copyWith(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );
  static TextStyle subHeaderMediumStyle = mainTheme.bodyMedium!.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.w400,
  );
  static TextStyle subHeaderSmallStyle = mainTheme.bodySmall!.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.normal,
  );


  static TextStyle labelLargeStyle = mainTheme.labelLarge!.copyWith(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );
  static TextStyle labelMediumStyle = mainTheme.labelMedium!.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.w400,
  );
  static TextStyle labelSmallStyle = mainTheme.labelSmall!.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.normal,
  );


  static TextStyle titleLargeStyle = mainTheme.titleLarge!.copyWith(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );
  static TextStyle titleMediumStyle = mainTheme.titleMedium!.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.w400,
  );
  static TextStyle titleSmallStyle = mainTheme.titleSmall!.copyWith(
    fontSize: 14,
    fontWeight: FontWeight.normal,
  );

}