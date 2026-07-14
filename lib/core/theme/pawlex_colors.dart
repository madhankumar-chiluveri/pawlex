import 'package:flutter/material.dart';

class PawlexColors {
  // ---- PRIMARY · Pine Teal (brand, primary actions) ------
  static const Color teal50 = Color(0xFFF2F9F9);
  static const Color teal100 = Color(0xFFE1F2F2);
  static const Color teal200 = Color(0xFFBDE0E0);
  static const Color teal300 = Color(0xFF8CCECE);
  static const Color teal400 = Color(0xFF56B4B5);
  static const Color teal500 = Color(0xFF0F9B9C); // brand reference
  static const Color teal600 = Color(0xFF0C8081); // hover on solid
  static const Color teal700 = Color(0xFF0A6566); // solid fill (white text safe)
  static const Color teal800 = Color(0xFF084E50);
  static const Color teal900 = Color(0xFF063A3C);
  static const Color teal950 = Color(0xFF032223);

  // ---- ACCENT · Marigold (warmth, highlights, LIVE session) ------
  static const Color gold50 = Color(0xFFFFFDF5);
  static const Color gold100 = Color(0xFFFFFBE8);
  static const Color gold200 = Color(0xFFFFF6C7);
  static const Color gold300 = Color(0xFFFEEDB0);
  static const Color gold400 = Color(0xFFFEE18F);
  static const Color gold500 = Color(0xFFFDD16D); // accent reference
  static const Color gold600 = Color(0xFFE8BD56);
  static const Color gold700 = Color(0xFFCE9E3A);
  static const Color gold800 = Color(0xFFB28124);
  static const Color gold900 = Color(0xFF966710);
  static const Color gold950 = Color(0xFF7A4F00);

  // ---- NEUTRALS · warm-tinted (very low chroma) ------
  static const Color warm0 = Color(0xFFFFFFFF);          // pure white
  static const Color warm50 = Color(0xFFFAF9F6);         // card surface
  static const Color warm100 = Color(0xFFF5F3ED);        // subtle fill
  static const Color warm150 = Color(0xFFECEAE3);
  static const Color warm200 = Color(0xFFE3E0D8);        // hairline / border
  static const Color warm300 = Color(0xFFD6D1C5);        // strong border
  static const Color warm400 = Color(0xFFBDB7A9);        // disabled text
  static const Color warm500 = Color(0xFF9E9786);        // muted text
  static const Color warm600 = Color(0xFF7F7869);        // secondary text
  static const Color warm700 = Color(0xFF6B6456);
  static const Color warm800 = Color(0xFF524C41);
  static const Color warm900 = Color(0xFF38342D);        // primary text
  static const Color warm950 = Color(0xFF1F1D19);        // ink / headings

  // ---- SEMANTIC · success / warning / danger / info ------
  static const Color success50 = Color(0xFFF1F9F6);
  static const Color success100 = Color(0xFFDCEFE6);
  static const Color success500 = Color(0xFF26A874);
  static const Color success600 = Color(0xFF1E8D5F);
  static const Color success700 = Color(0xFF17714B);

  static const Color warning50 = Color(0xFFFCF8EC);
  static const Color warning100 = Color(0xFFF9EED4);
  static const Color warning500 = Color(0xFFCC9933);
  static const Color warning600 = Color(0xFFB18123);
  static const Color warning700 = Color(0xFF926715);

  static const Color danger50 = Color(0xFFFAF2F2);
  static const Color danger100 = Color(0xFFF3DCDD);
  static const Color danger500 = Color(0xFFB82830);
  static const Color danger600 = Color(0xFF9A1B22);
  static const Color danger700 = Color(0xFF7C1016);

  static const Color info50 = Color(0xFFF2F7FA);
  static const Color info100 = Color(0xFFDCEAF3);
  static const Color info500 = Color(0xFF2881B5);
  static const Color info600 = Color(0xFF1C6B99);
  static const Color info700 = Color(0xFF13547C);

  // ============================ SEMANTIC ROLES ============================
  static const Color bgApp = Color(0xFFF5F5F3);          // App Canvas: lighter/brighter than design system's default for clarity
  static const Color bgSurface = Color(0xFFFFFFFF);      // Cards: pure white
  static const Color bgSurface2 = warm100;               // Nested
  static const Color bgElevated = Color(0xFFFFFFFF);

  static const Color textStrong = warm950;
  static const Color text = warm900;
  static const Color textSecondary = warm600;
  static const Color textMuted = warm500;
  static const Color textDisabled = warm400;
  static const Color textOnBrand = warm0;
  static const Color textOnAccent = warm950;

  static const Color border = warm200;
  static const Color borderStrong = warm300;
  static const Color divider = warm150;

  static const Color brand = teal700;
  static const Color brandHover = teal800;
  static const Color brandActive = teal950;
  static const Color brandSubtle = teal50;
  static const Color brandSubtle2 = teal100;
  static const Color brandText = teal700;

  static const Color accent = gold500;
  static const Color accentHover = gold600;
  static const Color accentSubtle = gold50;
  static const Color accentText = gold800;
}
