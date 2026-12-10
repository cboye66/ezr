import 'package:easyriz/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // ── English color names ───────────────────────────────────────────────────

  group('EasyRHelperFunctions.getColor — English names', () {
    test('green → Colors.green', () {
      expect(EasyRHelperFunctions.getColor('green'), Colors.green);
    });

    test('red → Colors.red', () {
      expect(EasyRHelperFunctions.getColor('red'), Colors.red);
    });

    test('blue → Colors.blue', () {
      expect(EasyRHelperFunctions.getColor('blue'), Colors.blue);
    });

    test('pink → Colors.pink', () {
      expect(EasyRHelperFunctions.getColor('pink'), Colors.pink);
    });

    test('grey → Colors.grey', () {
      expect(EasyRHelperFunctions.getColor('grey'), Colors.grey);
    });

    test('gray → Colors.grey (alias)', () {
      expect(EasyRHelperFunctions.getColor('gray'), Colors.grey);
    });

    test('purple → Colors.purple', () {
      expect(EasyRHelperFunctions.getColor('purple'), Colors.purple);
    });

    test('black → Colors.black', () {
      expect(EasyRHelperFunctions.getColor('black'), Colors.black);
    });

    test('white → Colors.white', () {
      expect(EasyRHelperFunctions.getColor('white'), Colors.white);
    });

    test('yellow → Colors.yellow', () {
      expect(EasyRHelperFunctions.getColor('yellow'), Colors.yellow);
    });

    test('orange → Colors.deepOrange', () {
      expect(EasyRHelperFunctions.getColor('orange'), Colors.deepOrange);
    });

    test('brown → Colors.brown', () {
      expect(EasyRHelperFunctions.getColor('brown'), Colors.brown);
    });

    test('teal → Colors.teal', () {
      expect(EasyRHelperFunctions.getColor('teal'), Colors.teal);
    });

    test('indigo → Colors.indigo', () {
      expect(EasyRHelperFunctions.getColor('indigo'), Colors.indigo);
    });

    test('navy → Color(0xFF003366)', () {
      expect(EasyRHelperFunctions.getColor('navy'), const Color(0xFF003366));
    });

    test('navy blue → same as navy', () {
      expect(EasyRHelperFunctions.getColor('navy blue'), const Color(0xFF003366));
    });

    test('dark blue → same as navy', () {
      expect(EasyRHelperFunctions.getColor('dark blue'), const Color(0xFF003366));
    });

    test('light blue → Colors.lightBlue', () {
      expect(EasyRHelperFunctions.getColor('light blue'), Colors.lightBlue);
    });

    test('sky blue → Colors.lightBlue', () {
      expect(EasyRHelperFunctions.getColor('sky blue'), Colors.lightBlue);
    });

    test('dark green → Colors.green.shade800', () {
      expect(EasyRHelperFunctions.getColor('dark green'), Colors.green.shade800);
    });

    test('light green → Colors.lightGreen', () {
      expect(EasyRHelperFunctions.getColor('light green'), Colors.lightGreen);
    });

    test('lime → Colors.lightGreen', () {
      expect(EasyRHelperFunctions.getColor('lime'), Colors.lightGreen);
    });

    test('maroon → Color(0xFF800000)', () {
      expect(EasyRHelperFunctions.getColor('maroon'), const Color(0xFF800000));
    });

    test('dark red → Color(0xFF800000)', () {
      expect(EasyRHelperFunctions.getColor('dark red'), const Color(0xFF800000));
    });

    test('gold → Color(0xFFFFD700)', () {
      expect(EasyRHelperFunctions.getColor('gold'), const Color(0xFFFFD700));
    });

    test('silver → Color(0xFFC0C0C0)', () {
      expect(EasyRHelperFunctions.getColor('silver'), const Color(0xFFC0C0C0));
    });

    test('beige → Color(0xFFF5F5DC)', () {
      expect(EasyRHelperFunctions.getColor('beige'), const Color(0xFFF5F5DC));
    });

    test('cream → Color(0xFFFFFDD0)', () {
      expect(EasyRHelperFunctions.getColor('cream'), const Color(0xFFFFFDD0));
    });

    test('violet → Colors.deepPurple', () {
      expect(EasyRHelperFunctions.getColor('violet'), Colors.deepPurple);
    });

    test('cyan → Colors.cyan', () {
      expect(EasyRHelperFunctions.getColor('cyan'), Colors.cyan);
    });

    test('magenta → Colors.pinkAccent', () {
      expect(EasyRHelperFunctions.getColor('magenta'), Colors.pinkAccent);
    });
  });

  // ── French color names ────────────────────────────────────────────────────

  group('EasyRHelperFunctions.getColor — French names', () {
    test('vert → Colors.green', () {
      expect(EasyRHelperFunctions.getColor('vert'), Colors.green);
    });

    test('rouge → Colors.red', () {
      expect(EasyRHelperFunctions.getColor('rouge'), Colors.red);
    });

    test('bleu → Colors.blue', () {
      expect(EasyRHelperFunctions.getColor('bleu'), Colors.blue);
    });

    test('rose → Colors.pink', () {
      expect(EasyRHelperFunctions.getColor('rose'), Colors.pink);
    });

    test('gris → Colors.grey', () {
      expect(EasyRHelperFunctions.getColor('gris'), Colors.grey);
    });

    test('noir → Colors.black', () {
      expect(EasyRHelperFunctions.getColor('noir'), Colors.black);
    });

    test('blanc → Colors.white', () {
      expect(EasyRHelperFunctions.getColor('blanc'), Colors.white);
    });

    test('jaune → Colors.yellow', () {
      expect(EasyRHelperFunctions.getColor('jaune'), Colors.yellow);
    });

    test('marron → Colors.brown', () {
      expect(EasyRHelperFunctions.getColor('marron'), Colors.brown);
    });

    test('or → Color(0xFFFFD700)', () {
      expect(EasyRHelperFunctions.getColor('or'), const Color(0xFFFFD700));
    });

    test('argent → Color(0xFFC0C0C0)', () {
      expect(EasyRHelperFunctions.getColor('argent'), const Color(0xFFC0C0C0));
    });

    test('turquoise → Colors.teal', () {
      expect(EasyRHelperFunctions.getColor('turquoise'), Colors.teal);
    });

    test('fuchsia → Colors.pinkAccent', () {
      expect(EasyRHelperFunctions.getColor('fuchsia'), Colors.pinkAccent);
    });

    test('bordeaux → Color(0xFF722F37)', () {
      expect(EasyRHelperFunctions.getColor('bordeaux'), const Color(0xFF722F37));
    });

    test('bleu marine → navy', () {
      expect(EasyRHelperFunctions.getColor('bleu marine'), const Color(0xFF003366));
    });

    test('bleu ciel → lightBlue', () {
      expect(EasyRHelperFunctions.getColor('bleu ciel'), Colors.lightBlue);
    });

    test('vert foncé (with accent) → dark green', () {
      // accent is stripped by _stripAccents before lookup
      expect(EasyRHelperFunctions.getColor('vert foncé'), Colors.green.shade800);
    });

    test('mauve → Colors.purple', () {
      expect(EasyRHelperFunctions.getColor('mauve'), Colors.purple);
    });

    test('kaki → Color(0xFF8B864E)', () {
      expect(EasyRHelperFunctions.getColor('kaki'), const Color(0xFF8B864E));
    });

    test('ecru → Color(0xFFF5F0E8)', () {
      expect(EasyRHelperFunctions.getColor('ecru'), const Color(0xFFF5F0E8));
    });
  });

  // ── Normalisation ─────────────────────────────────────────────────────────

  group('EasyRHelperFunctions.getColor — normalisation', () {
    test('uppercase input is normalised to lowercase', () {
      expect(EasyRHelperFunctions.getColor('GREEN'), Colors.green);
    });

    test('mixed case input works', () {
      expect(EasyRHelperFunctions.getColor('Red'), Colors.red);
    });

    test('leading/trailing spaces are trimmed', () {
      expect(EasyRHelperFunctions.getColor('  blue  '), Colors.blue);
    });

    test('separators: underscore collapses to space', () {
      // 'dark_blue' should collapse to 'dark blue' → navy
      expect(EasyRHelperFunctions.getColor('dark_blue'), const Color(0xFF003366));
    });

    test('separators: hyphen collapses to space', () {
      // 'light-blue' → 'light blue' → lightBlue
      expect(EasyRHelperFunctions.getColor('light-blue'), Colors.lightBlue);
    });

    test('accented é is stripped correctly', () {
      // foncé → fonce, works for both vert fonce and vert foncé
      expect(EasyRHelperFunctions.getColor('vert fonce'), Colors.green.shade800);
    });
  });

  // ── Unknown / null-ish ────────────────────────────────────────────────────

  group('EasyRHelperFunctions.getColor — unknown input', () {
    test('returns null for unrecognised colour name', () {
      expect(EasyRHelperFunctions.getColor('transparentblue'), isNull);
    });

    test('returns null for empty string', () {
      expect(EasyRHelperFunctions.getColor(''), isNull);
    });

    test('returns null for numeric string', () {
      expect(EasyRHelperFunctions.getColor('123'), isNull);
    });
  });
}
