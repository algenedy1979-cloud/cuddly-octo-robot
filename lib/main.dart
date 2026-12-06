import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await MobileAds.instance.initialize();
  runApp(const MindVaultApp());
}
// ============================================================================
// 1. WORLD LANGUAGES & LOCALIZATION (Arabic Default RTL + 30 World Languages)
// ============================================================================

class LangMeta {
  final String code;
  final String nativeName;
  final String englishName;
  final bool isRtl;
  final String region;

  const LangMeta({
    required this.code,
    required this.nativeName,
    required this.englishName,
    required this.isRtl,
    required this.region,
  });
}

const List<LangMeta> kLanguages = [
  LangMeta(
      code: 'ar',
      nativeName: 'العربية',
      englishName: 'Arabic',
      isRtl: true,
      region: 'MENA'),
  LangMeta(
      code: 'en',
      nativeName: 'English',
      englishName: 'English',
      isRtl: false,
      region: 'Europe'),
  LangMeta(
      code: 'fr',
      nativeName: 'Français',
      englishName: 'French',
      isRtl: false,
      region: 'Europe'),
  LangMeta(
      code: 'es',
      nativeName: 'Español',
      englishName: 'Spanish',
      isRtl: false,
      region: 'Europe'),
  LangMeta(
      code: 'de',
      nativeName: 'Deutsch',
      englishName: 'German',
      isRtl: false,
      region: 'Europe'),
  LangMeta(
      code: 'it',
      nativeName: 'Italiano',
      englishName: 'Italian',
      isRtl: false,
      region: 'Europe'),
  LangMeta(
      code: 'pt',
      nativeName: 'Português',
      englishName: 'Portuguese',
      isRtl: false,
      region: 'Europe'),
  LangMeta(
      code: 'ru',
      nativeName: 'Русский',
      englishName: 'Russian',
      isRtl: false,
      region: 'Europe'),
  LangMeta(
      code: 'zh',
      nativeName: '中文',
      englishName: 'Chinese',
      isRtl: false,
      region: 'Asia'),
  LangMeta(
      code: 'ja',
      nativeName: '日本語',
      englishName: 'Japanese',
      isRtl: false,
      region: 'Asia'),
  LangMeta(
      code: 'ko',
      nativeName: '한국어',
      englishName: 'Korean',
      isRtl: false,
      region: 'Asia'),
  LangMeta(
      code: 'hi',
      nativeName: 'हिन्दी',
      englishName: 'Hindi',
      isRtl: false,
      region: 'Asia'),
  LangMeta(
      code: 'tr',
      nativeName: 'Türkçe',
      englishName: 'Turkish',
      isRtl: false,
      region: 'MENA'),
  LangMeta(
      code: 'fa',
      nativeName: 'فارسی',
      englishName: 'Persian',
      isRtl: true,
      region: 'MENA'),
  LangMeta(
      code: 'ur',
      nativeName: 'اردو',
      englishName: 'Urdu',
      isRtl: true,
      region: 'Asia'),
  LangMeta(
      code: 'id',
      nativeName: 'Bahasa Indonesia',
      englishName: 'Indonesian',
      isRtl: false,
      region: 'Asia'),
  LangMeta(
      code: 'ms',
      nativeName: 'Bahasa Melayu',
      englishName: 'Malay',
      isRtl: false,
      region: 'Asia'),
  LangMeta(
      code: 'vi',
      nativeName: 'Tiếng Việt',
      englishName: 'Vietnamese',
      isRtl: false,
      region: 'Asia'),
  LangMeta(
      code: 'th',
      nativeName: 'ไทย',
      englishName: 'Thai',
      isRtl: false,
      region: 'Asia'),
  LangMeta(
      code: 'bn',
      nativeName: 'বাংলা',
      englishName: 'Bengali',
      isRtl: false,
      region: 'Asia'),
  LangMeta(
      code: 'pl',
      nativeName: 'Polski',
      englishName: 'Polish',
      isRtl: false,
      region: 'Europe'),
  LangMeta(
      code: 'nl',
      nativeName: 'Nederlands',
      englishName: 'Dutch',
      isRtl: false,
      region: 'Europe'),
  LangMeta(
      code: 'sv',
      nativeName: 'Svenska',
      englishName: 'Swedish',
      isRtl: false,
      region: 'Europe'),
  LangMeta(
      code: 'el',
      nativeName: 'Ελληνικά',
      englishName: 'Greek',
      isRtl: false,
      region: 'Europe'),
  LangMeta(
      code: 'he',
      nativeName: 'עברית',
      englishName: 'Hebrew',
      isRtl: true,
      region: 'MENA'),
  LangMeta(
      code: 'sw',
      nativeName: 'Kiswahili',
      englishName: 'Swahili',
      isRtl: false,
      region: 'Africa'),
  LangMeta(
      code: 'uk',
      nativeName: 'Українська',
      englishName: 'Ukrainian',
      isRtl: false,
      region: 'Europe'),
  LangMeta(
      code: 'ro',
      nativeName: 'Română',
      englishName: 'Romanian',
      isRtl: false,
      region: 'Europe'),
  LangMeta(
      code: 'ha',
      nativeName: 'Hausa',
      englishName: 'Hausa',
      isRtl: false,
      region: 'Africa'),
  LangMeta(
      code: 'am',
      nativeName: 'አማርኛ',
      englishName: 'Amharic',
      isRtl: false,
      region: 'Africa'),
];

const Map<String, Map<String, String>> kUiStrings = {
  'ar': {
    'brand': 'خزنة العقل',
    'heroTitle': 'اختبر ذكاءك عبر ألغاز المنطق والرياضيات',
    'heroSub':
        'مستويات متدرجة وتحدي لا نهائي بكل لغات العالم مع نظام عملات وتلميحات ومكافآت.',
    'start': 'ابدأ اللعب',
    'continue': 'متابعة المستوى',
    'levels': 'المستويات',
    'endless': 'ساحة لا نهائية',
    'level': 'المستوى',
    'coins': 'عملة',
    'hint': 'تلميح',
    'hintActive': 'التلميح مفعّل',
    'watchAd': 'شاهد إعلاناً',
    'adBonus': '+50 عملة',
    'claim': 'استلام +50 عملة',
    'wait': 'المكافأة خلال',
    'check': 'تحقق من الإجابة',
    'next': 'المستوى التالي',
    'correct': 'ممتاز! إجابة صحيحة',
    'wrong': 'إجابة غير دقيقة — حاول مجدداً',
    'explanation': 'شرح الحل',
    'languages': 'لغات العالم',
    'searchLang': 'ابحث عن لغة...',
    'noCoins': 'رصيد العملات غير كافٍ',
    'watchAdHint': 'شاهد إعلاناً قصيراً لتحصل فوراً على +50 عملة.',
    'cancel': 'إلغاء',
    'streak': 'السلسلة',
    'typeNum': 'أو اكتب الرقم...',
    'adTitle': 'استراحة تنشيط الذهن',
    'adDesc': 'حل الألغاز اليومية يرفع سرعة البديهة وقوة الاستنتاج والتركيز.',
    'pSeq': 'ما الرقم الذي يكمل المتتالية التالية؟',
    'pMat': 'أي شكل هندسي يكمل المصفوفة ٣×٣؟',
    'pBal': 'بناءً على المعادلات المتوازنة، ما القيمة المطلوبة؟',
    'pCip': 'استنتج قيمة كل رمز ثم احسب الناتج:',
    'pOdd': 'أي شكل يختلف عن القاعدة المشتركة للبقية؟',
    'pRot': 'أي شكل يطابق الشكل الهدف بعد تدويره؟',
    'catSeq': 'متتالية رقمية',
    'catMat': 'مصفوفة الأنماط',
    'catBal': 'ميزان المنطق',
    'catCip': 'فك الشيفرات',
    'catSpa': 'الذكاء المكاني',
    'catRid': 'لغز ذكاء',
  },
  'en': {
    'brand': 'MindVault',
    'heroTitle': 'Train Your Mind Across Logic & Math Frontiers',
    'heroSub':
        'Progressive intelligence levels and an endless generator in 30 world languages.',
    'start': 'Start Playing',
    'continue': 'Continue Level',
    'levels': 'Levels',
    'endless': 'Endless Arena',
    'level': 'Level',
    'coins': 'Coins',
    'hint': 'Hint',
    'hintActive': 'Hint Active',
    'watchAd': 'Watch Ad',
    'adBonus': '+50 Coins',
    'claim': 'Claim +50 Coins',
    'wait': 'Ready in',
    'check': 'Check Answer',
    'next': 'Next Level',
    'correct': 'Brilliant! Correct Answer',
    'wrong': 'Not quite right — try again',
    'explanation': 'Solution Insight',
    'languages': 'World Languages',
    'searchLang': 'Search language...',
    'noCoins': 'Not enough coins',
    'watchAdHint': 'Watch a quick 5-second ad to earn +50 coins immediately.',
    'cancel': 'Cancel',
    'streak': 'Streak',
    'typeNum': 'Or enter number...',
    'adTitle': 'Brain Studio Spotlight',
    'adDesc':
        'Daily logic puzzles sharpen pattern recognition and deductive speed.',
    'pSeq': 'What number completes the sequence?',
    'pMat': 'Which geometric tile completes the 3×3 matrix?',
    'pBal': 'Based on the balanced equations, what is the target value?',
    'pCip': 'Deduce each symbol value and solve the final equation:',
    'pOdd': 'Which figure breaks the underlying rule?',
    'pRot': 'Which figure matches the target shape after rotation?',
    'catSeq': 'Number Sequence',
    'catMat': 'Pattern Matrix',
    'catBal': 'Logic Scale',
    'catCip': 'Symbol Cipher',
    'catSpa': 'Spatial Logic',
    'catRid': 'Logic Riddle',
  },
  'fr': {
    'brand': 'MindVault',
    'heroTitle': 'Entraînez votre esprit dans toutes les langues',
    'start': 'Commencer',
    'levels': 'Niveaux',
    'endless': 'Arène Infinie',
    'level': 'Niveau',
    'coins': 'Pièces',
    'hint': 'Indice',
    'watchAd': 'Voir pub',
    'adBonus': '+50 Pièces',
    'claim': 'Réclamer +50',
    'wait': 'Prêt dans',
    'check': 'Vérifier',
    'next': 'Niveau suivant',
    'correct': 'Bravo ! Bonne réponse',
    'wrong': 'Incorrect — réessayez',
    'languages': 'Langues du monde',
    'pSeq': 'Quel nombre complète la suite ?',
    'pMat': 'Quelle figure complète la matrice 3×3 ?',
  },
  'es': {
    'brand': 'MindVault',
    'heroTitle': 'Entrena tu mente en todos los idiomas',
    'start': 'Jugar ahora',
    'levels': 'Niveles',
    'endless': 'Arena Infinita',
    'level': 'Nivel',
    'coins': 'Monedas',
    'hint': 'Pista',
    'watchAd': 'Ver anuncio',
    'adBonus': '+50 Monedas',
    'claim': 'Reclamar +50',
    'wait': 'Listo en',
    'check': 'Comprobar',
    'next': 'Siguiente nivel',
    'correct': '¡Excelente! Correcto',
    'wrong': 'Incorrecto — intenta otra vez',
    'languages': 'Idiomas del mundo',
    'pSeq': '¿Qué número completa la secuencia?',
    'pMat': '¿Qué figura completa la matriz 3×3?',
  },
  'de': {
    'brand': 'MindVault',
    'start': 'Spiel starten',
    'levels': 'Level',
    'endless': 'Endlos',
    'level': 'Level',
    'coins': 'Münzen',
    'hint': 'Hinweis',
    'watchAd': 'Werbung',
    'adBonus': '+50 Münzen',
    'claim': '+50 einlösen',
    'check': 'Prüfen',
    'next': 'Nächstes Level',
    'correct': 'Richtig gelöst!',
    'languages': 'Weltsprachen',
  },
  'zh': {
    'brand': 'MindVault',
    'start': '开始游戏',
    'levels': '关卡',
    'endless': '无尽模式',
    'level': '关卡',
    'coins': '金币',
    'hint': '提示',
    'watchAd': '观看广告',
    'adBonus': '+50 金币',
    'claim': '领取 +50',
    'check': '提交答案',
    'next': '下一关',
    'correct': '回答正确！',
    'wrong': '回答有误，请再试一次',
    'languages': '世界语言',
    'pSeq': '哪一个数字可以补全这个数列？',
    'pMat': '哪一个图形可以补全 3×3 矩阵？',
  },
  'ja': {
    'brand': 'MindVault',
    'start': 'ゲーム開始',
    'levels': 'レベル',
    'endless': 'エンドレス',
    'level': 'レベル',
    'coins': 'コイン',
    'hint': 'ヒント',
    'watchAd': '広告を見る',
    'adBonus': '+50 コイン',
    'claim': '+50 獲得',
    'check': '確認',
    'next': '次のレベル',
    'correct': '正解です！',
    'languages': '世界の言語',
  },
  'tr': {
    'brand': 'MindVault',
    'start': 'Başla',
    'levels': 'Seviyeler',
    'endless': 'Sonsuz',
    'level': 'Seviye',
    'coins': 'Jeton',
    'hint': 'İpucu',
    'watchAd': 'Reklam İzle',
    'adBonus': '+50 Jeton',
    'claim': '+50 Al',
    'check': 'Kontrol Et',
    'next': 'Sonraki',
    'correct': 'Harika! Doğru',
    'languages': 'Dünya Dilleri',
  },
  'fa': {
    'brand': 'گنجینه ذهن',
    'start': 'شروع بازی',
    'levels': 'مراحل',
    'endless': 'بی‌پایان',
    'level': 'مرحله',
    'coins': 'سکه',
    'hint': 'راهنمایی',
    'watchAd': 'تماشای تبلیغ',
    'adBonus': '+۵۰ سکه',
    'claim': 'دریافت +۵۰ سکه',
    'check': 'بررسی پاسخ',
    'next': 'مرحله بعد',
    'correct': 'آفرین! پاسخ درست است',
    'languages': 'زبان‌های جهان',
  },
  'ur': {
    'brand': 'ذہنی خزانہ',
    'start': 'کھیل شروع کریں',
    'levels': 'مراحل',
    'endless': 'لامحدود',
    'level': 'مرحلہ',
    'coins': 'سکے',
    'hint': 'اشارہ',
    'watchAd': 'اشتہار دیکھیں',
    'adBonus': '+50 سکے',
    'claim': '+50 حاصل کریں',
    'check': 'چیک کریں',
    'next': 'اگلا مرحلہ',
    'correct': 'شاندار! درست جواب',
    'languages': 'عالمی زبانیں',
  },
  'ru': {
    'brand': 'MindVault',
    'start': 'Начать игру',
    'levels': 'Уровни',
    'endless': 'Бесконечно',
    'level': 'Уровень',
    'coins': 'Монеты',
    'hint': 'Подсказка',
    'watchAd': 'Реклама',
    'adBonus': '+50 монет',
    'claim': 'Забрать +50',
    'check': 'Проверить',
    'next': 'Следующий',
    'correct': 'Верно!',
    'languages': 'Языки мира',
  },
  'hi': {
    'brand': 'MindVault',
    'start': 'शुरू करें',
    'levels': 'स्तर',
    'endless': 'अनंत',
    'level': 'स्तर',
    'coins': 'सिक्के',
    'hint': 'संकेत',
    'watchAd': 'विज्ञापन देखें',
    'adBonus': '+50 सिक्के',
    'claim': '+50 लें',
    'check': 'जांचें',
    'next': 'अगला स्तर',
    'correct': 'सही उत्तर!',
    'languages': 'विश्व भाषाएँ',
  },
};

String tr(String langCode, String key) {
  return kUiStrings[langCode]?[key] ??
      kUiStrings['en']![key] ??
      kUiStrings['ar']![key] ??
      key;
}

String pickLoc(Map<String, String> map, String langCode) {
  return map[langCode] ?? map['en'] ?? map['ar'] ?? '';
}

// ============================================================================
// 2. PUZZLE DATA MODELS & CUSTOM PAINTERS
// ============================================================================

enum PuzzleCategory { sequence, matrix, balance, cipher, spatial, riddle }

enum ShapeType { circle, square, triangle, diamond, star }

enum FillMode { solid, outline, striped }

enum SymbolKind { circle, triangle, square, diamond, star }

class MatrixSpec {
  final ShapeType shape;
  final FillMode fill;
  final int count;
  final double rotationDeg;
  final Color color;

  const MatrixSpec({
    required this.shape,
    required this.fill,
    this.count = 1,
    this.rotationDeg = 0,
    required this.color,
  });
}

class SpatialSpec {
  final List<double> armsDeg;
  final int dotIndex;
  final ShapeType centerShape;
  final double rotationDeg;
  final bool mirror;

  const SpatialSpec({
    required this.armsDeg,
    required this.dotIndex,
    required this.centerShape,
    this.rotationDeg = 0,
    this.mirror = false,
  });
}

class EquationItem {
  final List<SymbolKind> tokens;
  final String op;
  final String rightText;

  const EquationItem({
    required this.tokens,
    required this.op,
    required this.rightText,
  });
}

class PuzzleOption {
  final String id;
  final String? label;
  final Map<String, String>? localizedLabel;
  final MatrixSpec? matrixSpec;
  final SpatialSpec? spatialSpec;

  const PuzzleOption({
    required this.id,
    this.label,
    this.localizedLabel,
    this.matrixSpec,
    this.spatialSpec,
  });
}

class PuzzleDef {
  final int id;
  final int tier;
  final PuzzleCategory category;
  final Map<String, String>? customPrompt;
  final List<String>? sequenceItems;
  final List<MatrixSpec?>? matrixGrid;
  final List<EquationItem>? equations;
  final SpatialSpec? spatialTarget;
  final bool spatialRotationMode;
  final List<PuzzleOption> options;
  final String correctId;
  final int? numericAnswer;
  final Map<String, String> hint1;
  final Map<String, String> hint2;
  final Map<String, String> explanation;

  const PuzzleDef({
    required this.id,
    required this.tier,
    required this.category,
    this.customPrompt,
    this.sequenceItems,
    this.matrixGrid,
    this.equations,
    this.spatialTarget,
    this.spatialRotationMode = false,
    required this.options,
    required this.correctId,
    this.numericAnswer,
    required this.hint1,
    required this.hint2,
    required this.explanation,
  });
}

// ============================================================================
// 3. CUSTOM PAINTERS (Geometric Matrix, Spatial Figures, Symbol Tokens)
// ============================================================================

class MatrixCellPainter extends CustomPainter {
  final MatrixSpec spec;
  const MatrixCellPainter(this.spec);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    canvas.save();
    canvas.translate(w / 2, h / 2);
    canvas.rotate(spec.rotationDeg * math.pi / 180);
    canvas.translate(-w / 2, -h / 2);

    final positions = spec.count == 1
        ? [Offset(w * 0.5, h * 0.5)]
        : spec.count == 2
            ? [Offset(w * 0.34, h * 0.5), Offset(w * 0.66, h * 0.5)]
            : [
                Offset(w * 0.5, h * 0.3),
                Offset(w * 0.32, h * 0.66),
                Offset(w * 0.68, h * 0.66)
              ];

    final r = spec.count == 1
        ? w * 0.26
        : spec.count == 2
            ? w * 0.15
            : w * 0.13;

    final strokePaint = Paint()
      ..color = spec.color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.6
      ..strokeJoin = StrokeJoin.round;

    final fillPaint = Paint()
      ..color = spec.fill == FillMode.solid
          ? spec.color
          : spec.fill == FillMode.striped
              ? spec.color.withAlpha(65)
              : Colors.transparent
      ..style = PaintingStyle.fill;

    for (final c in positions) {
      final path = _buildShapePath(spec.shape, c, r);
      if (spec.fill != FillMode.outline) {
        canvas.drawPath(path, fillPaint);
      }
      if (spec.fill == FillMode.striped) {
        canvas.save();
        canvas.clipPath(path);
        for (double d = -r * 2; d <= r * 2; d += 5) {
          canvas.drawLine(
            Offset(c.dx + d - r, c.dy - r),
            Offset(c.dx + d + r, c.dy + r),
            Paint()
              ..color = spec.color
              ..strokeWidth = 1.6,
          );
        }
        canvas.restore();
      }
      canvas.drawPath(path, strokePaint);
    }

    canvas.restore();
  }

  Path _buildShapePath(ShapeType shape, Offset c, double r) {
    final path = Path();
    switch (shape) {
      case ShapeType.circle:
        path.addOval(Rect.fromCircle(center: c, radius: r));
        break;
      case ShapeType.square:
        path.addRRect(RRect.fromRectAndRadius(
          Rect.fromCenter(center: c, width: r * 1.7, height: r * 1.7),
          const Radius.circular(3),
        ));
        break;
      case ShapeType.triangle:
        path.moveTo(c.dx, c.dy - r);
        path.lineTo(c.dx + r * 0.88, c.dy + r * 0.65);
        path.lineTo(c.dx - r * 0.88, c.dy + r * 0.65);
        path.close();
        break;
      case ShapeType.diamond:
        path.moveTo(c.dx, c.dy - r);
        path.lineTo(c.dx + r * 0.8, c.dy);
        path.lineTo(c.dx, c.dy + r);
        path.lineTo(c.dx - r * 0.8, c.dy);
        path.close();
        break;
      case ShapeType.star:
        for (int i = 0; i < 10; i++) {
          final rad = i.isEven ? r : r * 0.45;
          final a = (math.pi / 5) * i - math.pi / 2;
          final pt = Offset(c.dx + rad * math.cos(a), c.dy + rad * math.sin(a));
          if (i == 0) {
            path.moveTo(pt.dx, pt.dy);
          } else {
            path.lineTo(pt.dx, pt.dy);
          }
        }
        path.close();
        break;
    }
    return path;
  }

  @override
  bool shouldRepaint(covariant MatrixCellPainter oldDelegate) => false;
}

class SpatialPainter extends CustomPainter {
  final SpatialSpec spec;
  const SpatialPainter(this.spec);

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final armLen = size.width * 0.34;

    canvas.save();
    canvas.translate(c.dx, c.dy);
    if (spec.mirror) canvas.scale(-1, 1);
    canvas.rotate(spec.rotationDeg * math.pi / 180);

    final linePaint = Paint()
      ..color = const Color(0xFF0F172A)
      ..strokeWidth = 3.2
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < spec.armsDeg.length; i++) {
      final rad = spec.armsDeg[i] * math.pi / 180;
      final end = Offset(armLen * math.cos(rad), armLen * math.sin(rad));
      canvas.drawLine(Offset.zero, end, linePaint);
      if (i == spec.dotIndex) {
        canvas.drawCircle(end, 5.5, Paint()..color = const Color(0xFFD97706));
        canvas.drawCircle(
          end,
          5.5,
          Paint()
            ..color = const Color(0xFF0F172A)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.8,
        );
      } else {
        canvas.drawRect(
          Rect.fromCenter(center: end, width: 7, height: 7),
          Paint()..color = const Color(0xFF0F172A),
        );
      }
    }

    canvas.drawCircle(Offset.zero, 8, Paint()..color = Colors.white);
    canvas.drawCircle(
      Offset.zero,
      8,
      Paint()
        ..color = const Color(0xFF0F172A)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.6,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant SpatialPainter oldDelegate) => false;
}

Widget buildSymbolBadge(SymbolKind kind, {double size = 24}) {
  late Color col;
  late ShapeType shape;
  switch (kind) {
    case SymbolKind.circle:
      col = const Color(0xFF2563EB);
      shape = ShapeType.circle;
      break;
    case SymbolKind.triangle:
      col = const Color(0xFFD97706);
      shape = ShapeType.triangle;
      break;
    case SymbolKind.square:
      col = const Color(0xFF059669);
      shape = ShapeType.square;
      break;
    case SymbolKind.diamond:
      col = const Color(0xFFDC2626);
      shape = ShapeType.diamond;
      break;
    case SymbolKind.star:
      col = const Color(0xFF7C3AED);
      shape = ShapeType.star;
      break;
  }
  return SizedBox(
    width: size,
    height: size,
    child: CustomPaint(
      painter: MatrixCellPainter(
        MatrixSpec(shape: shape, fill: FillMode.solid, color: col),
      ),
    ),
  );
}

// ============================================================================
// 4. CRAFTED LEVELS DATA + ENDLESS GENERATOR
// ============================================================================

final List<PuzzleDef> kLevels = [
  const PuzzleDef(
    id: 1,
    tier: 1,
    category: PuzzleCategory.sequence,
    sequenceItems: ['3', '6', '12', '24', '48', '?'],
    options: [
      PuzzleOption(id: 'a', label: '72'),
      PuzzleOption(id: 'b', label: '96'),
      PuzzleOption(id: 'c', label: '64'),
      PuzzleOption(id: 'd', label: '84'),
    ],
    correctId: 'b',
    numericAnswer: 96,
    hint1: {
      'ar': 'انظر إلى النسبة بين كل رقم والذي يسبقه.',
      'en': 'Compare the ratio between consecutive terms.'
    },
    hint2: {
      'ar': 'كل حد يتضاعف بالضرب في ٢: ٤٨ × ٢ = ؟',
      'en': 'Each term doubles (× 2): 48 × 2 = ?'
    },
    explanation: {
      'ar': 'متتالية هندسية تتضاعف بالضرب في ٢: ٤٨ × ٢ = ٩٦.',
      'en': 'Geometric sequence multiplying by 2: 48 × 2 = 96.'
    },
  ),
  const PuzzleDef(
    id: 2,
    tier: 1,
    category: PuzzleCategory.cipher,
    equations: [
      EquationItem(
          tokens: [SymbolKind.circle, SymbolKind.circle],
          op: '+',
          rightText: '14'),
      EquationItem(
          tokens: [SymbolKind.circle, SymbolKind.triangle],
          op: '+',
          rightText: '19'),
      EquationItem(
          tokens: [SymbolKind.triangle, SymbolKind.square],
          op: '+',
          rightText: '20'),
      EquationItem(tokens: [SymbolKind.square], op: '+', rightText: '?'),
    ],
    options: [
      PuzzleOption(id: 'a', label: '7'),
      PuzzleOption(id: 'b', label: '12'),
      PuzzleOption(id: 'c', label: '8'),
      PuzzleOption(id: 'd', label: '11'),
    ],
    correctId: 'c',
    numericAnswer: 8,
    hint1: {
      'ar': 'ابدأ من المعادلة الأولى: دائرتان = ١٤.',
      'en': 'Start from row 1: two circles sum to 14.'
    },
    hint2: {
      'ar': 'الدائرة = ٧، المثلث = ١٢، المربع = ٢٠ - ١٢.',
      'en': 'Circle = 7, Triangle = 12, Square = 20 - 12.'
    },
    explanation: {
      'ar': 'الدائرة = ٧، المثلث = ١٢، والمربع = ٨.',
      'en': 'Circle = 7, Triangle = 12, Square = 8.'
    },
  ),
  const PuzzleDef(
    id: 3,
    tier: 1,
    category: PuzzleCategory.matrix,
    matrixGrid: [
      MatrixSpec(
          shape: ShapeType.circle,
          fill: FillMode.solid,
          color: Color(0xFF2563EB)),
      MatrixSpec(
          shape: ShapeType.square,
          fill: FillMode.solid,
          color: Color(0xFF2563EB)),
      MatrixSpec(
          shape: ShapeType.triangle,
          fill: FillMode.solid,
          color: Color(0xFF2563EB)),
      MatrixSpec(
          shape: ShapeType.circle,
          fill: FillMode.outline,
          color: Color(0xFFD97706)),
      MatrixSpec(
          shape: ShapeType.square,
          fill: FillMode.outline,
          color: Color(0xFFD97706)),
      MatrixSpec(
          shape: ShapeType.triangle,
          fill: FillMode.outline,
          color: Color(0xFFD97706)),
      MatrixSpec(
          shape: ShapeType.circle,
          fill: FillMode.striped,
          color: Color(0xFF059669)),
      MatrixSpec(
          shape: ShapeType.square,
          fill: FillMode.striped,
          color: Color(0xFF059669)),
      null,
    ],
    options: [
      PuzzleOption(
          id: 'a',
          matrixSpec: MatrixSpec(
              shape: ShapeType.triangle,
              fill: FillMode.solid,
              color: Color(0xFF059669))),
      PuzzleOption(
          id: 'b',
          matrixSpec: MatrixSpec(
              shape: ShapeType.triangle,
              fill: FillMode.striped,
              color: Color(0xFF059669))),
      PuzzleOption(
          id: 'c',
          matrixSpec: MatrixSpec(
              shape: ShapeType.circle,
              fill: FillMode.striped,
              color: Color(0xFF059669))),
      PuzzleOption(
          id: 'd',
          matrixSpec: MatrixSpec(
              shape: ShapeType.triangle,
              fill: FillMode.outline,
              color: Color(0xFF2563EB))),
    ],
    correctId: 'b',
    hint1: {
      'ar': 'كل عمود له نفس الشكل، وكل صف له نفس اللون والتعبئة.',
      'en': 'Each column shares a shape; each row shares fill and color.'
    },
    hint2: {
      'ar': 'العمود الثالث للمثلثات، والصف الثالث أخضر مخطط.',
      'en': 'Column 3 is triangles; Row 3 is striped green.'
    },
    explanation: {
      'ar':
          'الخلية الناقصة تجمع مثلث العمود الثالث مع الأخضر المخطط للصف الثالث.',
      'en': 'Combines Column 3 triangle with Row 3 striped green.'
    },
  ),
  const PuzzleDef(
    id: 4,
    tier: 1,
    category: PuzzleCategory.riddle,
    customPrompt: {
      'ar': 'إذا كان هناك ٣ تفاحات وأخذتَ منها تفاحتين، فكم تفاحة معك الآن؟',
      'en':
          'There are 3 apples and you take away 2. How many apples do YOU have?',
      'fr': 'Il y a 3 pommes et vous en prenez 2. Combien en avez-vous ?',
      'es': 'Hay 3 manzanas y tomas 2. ¿Cuántas tienes?',
    },
    options: [
      PuzzleOption(id: 'a', label: '1'),
      PuzzleOption(id: 'b', label: '2'),
      PuzzleOption(id: 'c', label: '3'),
      PuzzleOption(id: 'd', label: '5'),
    ],
    correctId: 'b',
    numericAnswer: 2,
    hint1: {
      'ar': 'اقرأ السؤال بدقة: كم تفاحة أصبحت في يدك؟',
      'en': 'Read carefully: how many apples are in YOUR hand?'
    },
    hint2: {
      'ar': 'أنت أخذت تفاحتين لنفسك، إذن تملك ما أخذته.',
      'en': 'You took 2 apples for yourself.'
    },
    explanation: {
      'ar': 'بما أنك أخذت تفاحتين، فمعك الآن تفاحتان (٢).',
      'en': 'You have the 2 apples you took.'
    },
  ),
  const PuzzleDef(
    id: 5,
    tier: 1,
    category: PuzzleCategory.spatial,
    options: [
      PuzzleOption(
          id: 'a',
          spatialSpec: SpatialSpec(
              armsDeg: [0, 90, 180],
              dotIndex: 1,
              centerShape: ShapeType.circle)),
      PuzzleOption(
          id: 'b',
          spatialSpec: SpatialSpec(
              armsDeg: [45, 135, 225],
              dotIndex: 1,
              centerShape: ShapeType.circle)),
      PuzzleOption(
          id: 'c',
          spatialSpec: SpatialSpec(
              armsDeg: [90, 180, 270],
              dotIndex: 1,
              centerShape: ShapeType.circle)),
      PuzzleOption(
          id: 'd',
          spatialSpec: SpatialSpec(
              armsDeg: [0, 90, 180, 270],
              dotIndex: 1,
              centerShape: ShapeType.circle)),
    ],
    correctId: 'd',
    hint1: {
      'ar': 'احسب عدد الأذرع في كل شكل.',
      'en': 'Count the arms extending from the center.'
    },
    hint2: {
      'ar': 'ثلاثة أشكال لها ٣ أذرع، وشكل واحد له ٤ أذرع.',
      'en': 'Three figures have 3 arms; one has 4 arms.'
    },
    explanation: {
      'ar': 'الشكل الرابع هو الوحيد بـ ٤ أذرع.',
      'en': 'The fourth figure is the only one with 4 arms.'
    },
  ),
  const PuzzleDef(
    id: 6,
    tier: 2,
    category: PuzzleCategory.balance,
    equations: [
      EquationItem(
          tokens: [SymbolKind.square, SymbolKind.square, SymbolKind.square],
          op: '+',
          rightText: '27'),
      EquationItem(
          tokens: [SymbolKind.square, SymbolKind.diamond],
          op: '+',
          rightText: '20'),
      EquationItem(
          tokens: [SymbolKind.diamond, SymbolKind.diamond],
          op: '+',
          rightText: '?'),
    ],
    options: [
      PuzzleOption(id: 'a', label: '18'),
      PuzzleOption(id: 'b', label: '22'),
      PuzzleOption(id: 'c', label: '24'),
      PuzzleOption(id: 'd', label: '16'),
    ],
    correctId: 'b',
    numericAnswer: 22,
    hint1: {
      'ar': 'اقسم ٢٧ على ٣ لإيجاد المربع.',
      'en': 'Divide 27 by 3 to find Square.'
    },
    hint2: {
      'ar': 'المربع = ٩، المعين = ١١، والمطلوب ١١ + ١١.',
      'en': 'Square = 9, Diamond = 11. Compute 11 + 11.'
    },
    explanation: {
      'ar': '٣ مربعات = ٢٧ ← المربع = ٩، المعين = ١١، معينان = ٢٢.',
      'en': 'Square = 9, Diamond = 11, Two Diamonds = 22.'
    },
  ),
  const PuzzleDef(
    id: 7,
    tier: 2,
    category: PuzzleCategory.sequence,
    sequenceItems: ['1', '1', '2', '3', '5', '8', '13', '?'],
    options: [
      PuzzleOption(id: 'a', label: '18'),
      PuzzleOption(id: 'b', label: '20'),
      PuzzleOption(id: 'c', label: '21'),
      PuzzleOption(id: 'd', label: '24'),
    ],
    correctId: 'c',
    numericAnswer: 21,
    hint1: {
      'ar': 'متتالية فيبوناتشي الشهيرة.',
      'en': 'This is the classic Fibonacci sequence.'
    },
    hint2: {
      'ar': 'اجمع آخر رقمين: ٨ + ١٣.',
      'en': 'Add the last two numbers: 8 + 13.'
    },
    explanation: {
      'ar': 'كل حد مجموع الحدين السابقين: ٨ + ١٣ = ٢١.',
      'en': '8 + 13 = 21.'
    },
  ),
  const PuzzleDef(
    id: 8,
    tier: 3,
    category: PuzzleCategory.riddle,
    customPrompt: {
      'ar':
          'عمر أب الآن ٤٠ عاماً وعمر ابنه ١٠ أعوام. بعد كم عام يصبح عمر الأب ضعف عمر ابنه؟',
      'en':
          'A father is 40 and his son is 10. In how many years will the father be twice as old as his son?',
      'fr':
          'Un père a 40 ans et son fils 10. Dans combien d’années aura-t-il le double ?',
      'es':
          'Un padre tiene 40 años y su hijo 10. ¿En cuántos años tendrá el doble?',
    },
    options: [
      PuzzleOption(id: 'a', label: '15'),
      PuzzleOption(id: 'b', label: '20'),
      PuzzleOption(id: 'c', label: '25'),
      PuzzleOption(id: 'd', label: '30'),
    ],
    correctId: 'b',
    numericAnswer: 20,
    hint1: {
      'ar': 'فارق العمر بينهما ثابت (٣٠ عاماً).',
      'en': 'The age gap stays constant (30 years).'
    },
    hint2: {
      'ar': 'عندما يصبح الابن ٣٠ عاماً يكون الأب ٦٠ عاماً.',
      'en': 'When the son is 30, the father is 60.'
    },
    explanation: {
      'ar': 'بعد ٢٠ عاماً يصبح الابن ٣٠ والأب ٦٠ (الضعف).',
      'en': 'In 20 years: son = 30, father = 60.'
    },
  ),
  const PuzzleDef(
    id: 9,
    tier: 3,
    category: PuzzleCategory.spatial,
    spatialRotationMode: true,
    spatialTarget: SpatialSpec(
        armsDeg: [0, 90, 225], dotIndex: 2, centerShape: ShapeType.square),
    options: [
      PuzzleOption(
          id: 'a',
          spatialSpec: SpatialSpec(
              armsDeg: [0, 90, 225],
              dotIndex: 2,
              centerShape: ShapeType.square,
              rotationDeg: 90)),
      PuzzleOption(
          id: 'b',
          spatialSpec: SpatialSpec(
              armsDeg: [0, 90, 225],
              dotIndex: 2,
              centerShape: ShapeType.square,
              rotationDeg: 90,
              mirror: true)),
      PuzzleOption(
          id: 'c',
          spatialSpec: SpatialSpec(
              armsDeg: [0, 90, 225],
              dotIndex: 0,
              centerShape: ShapeType.square,
              rotationDeg: 180)),
      PuzzleOption(
          id: 'd',
          spatialSpec: SpatialSpec(
              armsDeg: [0, 90, 225],
              dotIndex: 1,
              centerShape: ShapeType.square,
              rotationDeg: 90)),
    ],
    correctId: 'a',
    hint1: {
      'ar': 'تأكد من عدم انعكاس الشكل في المرآة وموضع النقطة الذهبية.',
      'en': 'Watch for mirror reflection and the gold dot position.'
    },
    hint2: {
      'ar': 'الخيار الأول هو دوران حقيقي بزاوية ٩٠° مع عقارب الساعة.',
      'en': 'Option A is a true 90° clockwise rotation.'
    },
    explanation: {
      'ar': 'الدوران يحافظ على موضع النقطة الذهبية دون انعكاس.',
      'en': 'True rotation preserves orientation without mirroring.'
    },
  ),
  const PuzzleDef(
    id: 10,
    tier: 4,
    category: PuzzleCategory.sequence,
    sequenceItems: ['2', '6', '12', '20', '30', '42', '?'],
    options: [
      PuzzleOption(id: 'a', label: '54'),
      PuzzleOption(id: 'b', label: '56'),
      PuzzleOption(id: 'c', label: '58'),
      PuzzleOption(id: 'd', label: '60'),
    ],
    correctId: 'b',
    numericAnswer: 56,
    hint1: {
      'ar': 'الفروق تتزايد: +٤، +٦، +٨، +١٠، +١٢...',
      'en': 'Differences grow: +4, +6, +8, +10, +12...'
    },
    hint2: {
      'ar': 'أضف ١٤ إلى ٤٢ أو احسب ٧ × ٨.',
      'en': 'Add 14 to 42, or 7 × 8.'
    },
    explanation: {'ar': '٤٢ + ١٤ = ٥٦.', 'en': '42 + 14 = 56.'},
  ),
];

PuzzleDef generateEndlessPuzzle(int streak) {
  final seed = streak + 1;
  if (seed % 2 == 1) {
    final step = 3 + (seed % 7);
    final start = 2 + (seed % 9);
    final seq = <int>[];
    int cur = start;
    for (int i = 0; i < 6; i++) {
      seq.add(cur);
      cur += step + i * 2;
    }
    final ans = seq[5];
    final opts = [ans, ans + 2, ans - 3, ans + step]..sort();
    return PuzzleDef(
      id: 1000 + streak,
      tier: 4,
      category: PuzzleCategory.sequence,
      sequenceItems: [...seq.take(5).map((e) => e.toString()), '?'],
      options:
          List.generate(4, (i) => PuzzleOption(id: 'e$i', label: '${opts[i]}')),
      correctId: 'e${opts.indexOf(ans)}',
      numericAnswer: ans,
      hint1: {
        'ar': 'احسب الفرق بين كل حدين متتاليين.',
        'en': 'Compute the difference between consecutive terms.'
      },
      hint2: {
        'ar': 'الزيادة تتزايد بمقدار +٢ في كل خطوة.',
        'en': 'The increment grows by +2 each step.'
      },
      explanation: {
        'ar': 'الإجابة الصحيحة هي $ans.',
        'en': 'The correct answer is $ans.'
      },
    );
  } else {
    final a = 4 + (seed % 8);
    final b = 3 + ((seed * 3) % 7);
    final c = 5 + ((seed * 5) % 6);
    final ans = b + c;
    final opts = [ans, ans + 2, ans - 1, ans + 4]..sort();
    return PuzzleDef(
      id: 1000 + streak,
      tier: 4,
      category: PuzzleCategory.cipher,
      equations: [
        EquationItem(
            tokens: const [SymbolKind.circle, SymbolKind.circle],
            op: '+',
            rightText: '${a * 2}'),
        EquationItem(
            tokens: const [SymbolKind.circle, SymbolKind.triangle],
            op: '+',
            rightText: '${a + b}'),
        EquationItem(
            tokens: const [SymbolKind.triangle, SymbolKind.square],
            op: '×',
            rightText: '${b * c}'),
        const EquationItem(
            tokens: [SymbolKind.triangle, SymbolKind.square],
            op: '+',
            rightText: '?'),
      ],
      options:
          List.generate(4, (i) => PuzzleOption(id: 'c$i', label: '${opts[i]}')),
      correctId: 'c${opts.indexOf(ans)}',
      numericAnswer: ans,
      hint1: {
        'ar': 'اقسم المعادلة الأولى على ٢ لإيجاد الدائرة.',
        'en': 'Halve the first equation to find Circle.'
      },
      hint2: {
        'ar': 'الدائرة = $a، المثلث = $b، المربع = $c.',
        'en': 'Circle = $a, Triangle = $b, Square = $c.'
      },
      explanation: {'ar': '$b + $c = $ans.', 'en': '$b + $c = $ans.'},
    );
  }
}

// ============================================================================
// 5. MAIN FLUTTER APPLICATION
// ============================================================================

class MindVaultApp extends StatefulWidget {
  const MindVaultApp({super.key});

  @override
  State<MindVaultApp> createState() => _MindVaultAppState();
}

class _MindVaultAppState extends State<MindVaultApp> {
  String _langCode = 'ar';
  int _coins = 100;
  int _unlockedLevel = 1;
  final Map<int, int> _stars = {}; // levelId -> 1..3
  int _endlessStreak = 0;

  LangMeta get _lang => kLanguages.firstWhere((l) => l.code == _langCode,
      orElse: () => kLanguages.first);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: tr(_langCode, 'brand'),
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0A192F),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFF59E0B),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      builder: (context, child) {
        return Directionality(
          textDirection: _lang.isRtl ? TextDirection.rtl : TextDirection.ltr,
          child: child!,
        );
      },
      home: GameHomeScreen(
        lang: _lang,
        coins: _coins,
        unlockedLevel: _unlockedLevel,
        stars: _stars,
        endlessStreak: _endlessStreak,
        onChangeLang: (code) => setState(() => _langCode = code),
        onAddCoins: (delta) => setState(() => _coins += delta),
        onSolveLevel: (levelId, earnedCoins, starsEarned) {
          setState(() {
            _coins += earnedCoins;
            final prev = _stars[levelId] ?? 0;
            if (starsEarned > prev) _stars[levelId] = starsEarned;
            if (levelId >= _unlockedLevel && levelId < kLevels.length) {
              _unlockedLevel = levelId + 1;
            }
          });
        },
        onSolveEndless: (earned) {
          setState(() {
            _coins += earned;
            _endlessStreak += 1;
          });
        },
      ),
    );
  }
}

class GameHomeScreen extends StatefulWidget {
  final LangMeta lang;
  final int coins;
  final int unlockedLevel;
  final Map<int, int> stars;
  final int endlessStreak;
  final ValueChanged<String> onChangeLang;
  final ValueChanged<int> onAddCoins;
  final void Function(int levelId, int coins, int stars) onSolveLevel;
  final ValueChanged<int> onSolveEndless;

  const GameHomeScreen({
    super.key,
    required this.lang,
    required this.coins,
    required this.unlockedLevel,
    required this.stars,
    required this.endlessStreak,
    required this.onChangeLang,
    required this.onAddCoins,
    required this.onSolveLevel,
    required this.onSolveEndless,
  });

  @override
  State<GameHomeScreen> createState() => _GameHomeScreenState();
}

class _GameHomeScreenState extends State<GameHomeScreen> {
  int _tabIndex = 0; // 0 = Home, 1 = Levels, 2 = Play, 3 = Endless
  int _activeLevelId = 1;
  late PuzzleDef _endlessPuzzle;

  @override
  void initState() {
    super.initState();
    _endlessPuzzle = generateEndlessPuzzle(widget.endlessStreak);
  }

  void _openWatchAdDialog() {
    SystemSound.play(SystemSoundType.click);
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => _RewardedAdDialog(
        langCode: widget.lang.code,
        onClaim: () {
          widget.onAddCoins(50);
          Navigator.of(ctx).pop();
        },
      ),
    );
  }

  void _openLanguagePicker() {
    SystemSound.play(SystemSoundType.click);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF112240),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => _LanguagePickerSheet(
        currentCode: widget.lang.code,
        onSelect: (code) {
          widget.onChangeLang(code);
          Navigator.of(ctx).pop();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final code = widget.lang.code;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A192F),
        elevation: 0,
        title: Text(
          tr(code, 'brand'),
          style:
              const TextStyle(fontWeight: FontWeight.w800, color: Colors.white),
        ),
        actions: [
          // Coins Display
          Container(
            margin: const EdgeInsets.symmetric(vertical: 10),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF112240),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFF334155)),
            ),
            child: Row(
              children: [
                const Icon(Icons.monetization_on,
                    color: Color(0xFFF59E0B), size: 18),
                const SizedBox(width: 5),
                Text(
                  '${widget.coins}',
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, color: Color(0xFFFCD34D)),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          // Watch Ad (+50) Button
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFF59E0B),
                foregroundColor: const Color(0xFF0A192F),
                padding: const EdgeInsets.symmetric(horizontal: 12),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
              onPressed: _openWatchAdDialog,
              icon: const Icon(Icons.ondemand_video, size: 18),
              label: Text(
                tr(code, 'adBonus'),
                style:
                    const TextStyle(fontWeight: FontWeight.w800, fontSize: 12),
              ),
            ),
          ),
          const SizedBox(width: 6),
          // Language Picker Button
          IconButton(
            onPressed: _openLanguagePicker,
            tooltip: tr(code, 'languages'),
            icon: const Icon(Icons.language, color: Color(0xFFF59E0B)),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: SafeArea(
        child: IndexedStack(
          index: _tabIndex,
          children: [
            _buildHomeView(code),
            _buildLevelsView(code),
            _PuzzlePlayArena(
              key: ValueKey('lvl-$_activeLevelId'),
              langCode: code,
              puzzle: kLevels.firstWhere((p) => p.id == _activeLevelId,
                  orElse: () => kLevels.first),
              coins: widget.coins,
              isEndless: false,
              streak: widget.endlessStreak,
              onSpendCoins: (cost) => widget.onAddCoins(-cost),
              onWatchAd: _openWatchAdDialog,
              onSolved: (reward, stars) =>
                  widget.onSolveLevel(_activeLevelId, reward, stars),
              onNext: () {
                if (_activeLevelId < kLevels.length) {
                  setState(() => _activeLevelId++);
                } else {
                  setState(() => _tabIndex = 1);
                }
              },
            ),
            _PuzzlePlayArena(
              key: ValueKey('endless-${widget.endlessStreak}'),
              langCode: code,
              puzzle: _endlessPuzzle,
              coins: widget.coins,
              isEndless: true,
              streak: widget.endlessStreak,
              onSpendCoins: (cost) => widget.onAddCoins(-cost),
              onWatchAd: _openWatchAdDialog,
              onSolved: (reward, _) => widget.onSolveEndless(reward),
              onNext: () {
                setState(() {
                  _endlessPuzzle = generateEndlessPuzzle(widget.endlessStreak);
                });
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF0F213D),
        indicatorColor: const Color(0xFFF59E0B).withAlpha(45),
        selectedIndex: _tabIndex > 2 ? 2 : _tabIndex,
        onDestinationSelected: (idx) {
          HapticFeedback.selectionClick();
          if (idx == 2) {
            setState(() => _tabIndex = 3);
          } else {
            setState(() => _tabIndex = idx);
          }
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home, color: Color(0xFFF59E0B)),
            label: tr(code, 'brand'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.grid_view_outlined),
            selectedIcon: const Icon(Icons.grid_view, color: Color(0xFFF59E0B)),
            label: tr(code, 'levels'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.all_inclusive),
            selectedIcon:
                const Icon(Icons.all_inclusive, color: Color(0xFF10B981)),
            label: tr(code, 'endless'),
          ),
        ],
      ),
    );
  }

  Widget _buildHomeView(String code) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: const Color(0xFF112240),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0xFF1E293B)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${kLanguages.length} ${tr(code, 'languages')}',
                style: const TextStyle(
                    color: Color(0xFFF59E0B),
                    fontWeight: FontWeight.bold,
                    fontSize: 13),
              ),
              const SizedBox(height: 12),
              Text(
                tr(code, 'heroTitle'),
                style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    height: 1.3),
              ),
              const SizedBox(height: 10),
              Text(
                tr(code, 'heroSub'),
                style: const TextStyle(
                    fontSize: 15, color: Color(0xFFCBD5E1), height: 1.5),
              ),
              const SizedBox(height: 24),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFFF59E0B),
                      foregroundColor: const Color(0xFF0A192F),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 22, vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () {
                      setState(() {
                        _activeLevelId = widget.unlockedLevel;
                        _tabIndex = 2;
                      });
                    },
                    icon: const Icon(Icons.play_arrow),
                    label: Text(
                      widget.stars.isNotEmpty
                          ? '${tr(code, 'continue')} ${widget.unlockedLevel}'
                          : tr(code, 'start'),
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Color(0xFF334155)),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 18, vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: _openWatchAdDialog,
                    icon: const Icon(Icons.ondemand_video,
                        color: Color(0xFFF59E0B)),
                    label:
                        Text('${tr(code, 'watchAd')} (${tr(code, 'adBonus')})'),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        // Quick World Language Bar
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xFF112240),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFF1E293B)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    tr(code, 'languages'),
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.white),
                  ),
                  TextButton(
                    onPressed: _openLanguagePicker,
                    child: Text('${kLanguages.length} →',
                        style: const TextStyle(color: Color(0xFFF59E0B))),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: kLanguages.take(10).map((l) {
                  final active = l.code == code;
                  return ChoiceChip(
                    label: Text(l.nativeName),
                    selected: active,
                    selectedColor: const Color(0xFFF59E0B),
                    backgroundColor: const Color(0xFF0A192F),
                    labelStyle: TextStyle(
                      color: active ? const Color(0xFF0A192F) : Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                    onSelected: (_) => widget.onChangeLang(l.code),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLevelsView(String code) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.3,
      ),
      itemCount: kLevels.length,
      itemBuilder: (ctx, idx) {
        final lvl = kLevels[idx];
        final stars = widget.stars[lvl.id] ?? 0;
        final solved = stars > 0;
        final unlocked = lvl.id <= widget.unlockedLevel || solved;
        return InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: unlocked
              ? () {
                  setState(() {
                    _activeLevelId = lvl.id;
                    _tabIndex = 2;
                  });
                }
              : null,
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: unlocked
                  ? (solved ? const Color(0xFF112240) : Colors.white)
                  : const Color(0xFF0D1C34),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: solved
                    ? const Color(0xFF10B981)
                    : unlocked
                        ? const Color(0xFFF59E0B)
                        : const Color(0xFF1E293B),
                width: unlocked && !solved ? 2 : 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${tr(code, 'level')} ${lvl.id}',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 16,
                        color: unlocked && !solved
                            ? const Color(0xFF0F172A)
                            : Colors.white,
                      ),
                    ),
                    Icon(
                      !unlocked
                          ? Icons.lock
                          : solved
                              ? Icons.check_circle
                              : Icons.play_circle_fill,
                      color: !unlocked
                          ? Colors.blueGrey
                          : solved
                              ? const Color(0xFF10B981)
                              : const Color(0xFFF59E0B),
                      size: 20,
                    ),
                  ],
                ),
                Row(
                  children: List.generate(
                    3,
                    (s) => Icon(
                      Icons.star,
                      size: 16,
                      color: stars >= s + 1
                          ? const Color(0xFFF59E0B)
                          : Colors.grey.withAlpha(80),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// Helper extension for neutral slate color
extension on Colors {
  static const Color slateGrey = Color(0xFF64748B);
}

// ============================================================================
// 6. ACTIVE PUZZLE ARENA WIDGET (Hints, Options, Custom Painters)
// ============================================================================

class _PuzzlePlayArena extends StatefulWidget {
  final String langCode;
  final PuzzleDef puzzle;
  final int coins;
  final bool isEndless;
  final int streak;
  final ValueChanged<int> onSpendCoins;
  final VoidCallback onWatchAd;
  final void Function(int reward, int stars) onSolved;
  final VoidCallback onNext;

  const _PuzzlePlayArena({
    super.key,
    required this.langCode,
    required this.puzzle,
    required this.coins,
    required this.isEndless,
    required this.streak,
    required this.onSpendCoins,
    required this.onWatchAd,
    required this.onSolved,
    required this.onNext,
  });

  @override
  State<_PuzzlePlayArena> createState() => _PuzzlePlayArenaState();
}

class _PuzzlePlayArenaState extends State<_PuzzlePlayArena> {
  String? _selectedId;
  final TextEditingController _numCtrl = TextEditingController();
  int _hintTier = 0;
  final Set<String> _eliminated = {};
  int _mistakes = 0;
  bool _solved = false;
  bool _wrongFlash = false;

  @override
  void dispose() {
    _numCtrl.dispose();
    super.dispose();
  }

  String _promptText() {
    if (widget.puzzle.customPrompt != null) {
      return pickLoc(widget.puzzle.customPrompt!, widget.langCode);
    }
    switch (widget.puzzle.category) {
      case PuzzleCategory.sequence:
        return tr(widget.langCode, 'pSeq');
      case PuzzleCategory.matrix:
        return tr(widget.langCode, 'pMat');
      case PuzzleCategory.balance:
        return tr(widget.langCode, 'pBal');
      case PuzzleCategory.cipher:
        return tr(widget.langCode, 'pCip');
      case PuzzleCategory.spatial:
        return widget.puzzle.spatialRotationMode
            ? tr(widget.langCode, 'pRot')
            : tr(widget.langCode, 'pOdd');
      case PuzzleCategory.riddle:
        return '';
    }
  }

  void _useHint() {
    if (_solved || _hintTier >= 2) return;
    final nextTier = _hintTier + 1;
    final cost = nextTier == 1 ? 20 : 35;
    if (widget.coins < cost) {
      HapticFeedback.heavyImpact();
      showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: Colors.white,
          title: Text(tr(widget.langCode, 'noCoins'),
              style: const TextStyle(
                  color: Color(0xFF0F172A), fontWeight: FontWeight.bold)),
          content: Text(tr(widget.langCode, 'watchAdHint'),
              style: const TextStyle(color: Color(0xFF334155))),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text(tr(widget.langCode, 'cancel'))),
            FilledButton(
              style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFFF59E0B),
                  foregroundColor: Colors.black),
              onPressed: () {
                Navigator.pop(ctx);
                widget.onWatchAd();
              },
              child: Text(
                  '${tr(widget.langCode, 'watchAd')} (${tr(widget.langCode, 'adBonus')})'),
            ),
          ],
        ),
      );
      return;
    }

    HapticFeedback.lightImpact();
    widget.onSpendCoins(cost);
    setState(() {
      _hintTier = nextTier;
      final wrongs = widget.puzzle.options
          .where((o) =>
              o.id != widget.puzzle.correctId && !_eliminated.contains(o.id))
          .map((o) => o.id)
          .toList();
      if (wrongs.isNotEmpty) {
        _eliminated.add(wrongs.first);
        if (_eliminated.contains(_selectedId)) _selectedId = null;
      }
    });
  }

  void _checkAnswer() {
    if (_solved) return;
    bool ok = false;
    if (_selectedId != null) {
      ok = _selectedId == widget.puzzle.correctId;
    } else if (widget.puzzle.numericAnswer != null &&
        int.tryParse(_numCtrl.text.trim()) == widget.puzzle.numericAnswer) {
      ok = true;
    } else {
      return;
    }

    if (ok) {
      HapticFeedback.mediumImpact();
      final stars = (_mistakes == 0 && _hintTier == 0)
          ? 3
          : (_mistakes <= 1 && _hintTier <= 1)
              ? 2
              : 1;
      final reward = widget.isEndless ? 15 : (stars == 3 ? 35 : 25);
      setState(() {
        _solved = true;
        _wrongFlash = false;
      });
      widget.onSolved(reward, stars);
    } else {
      HapticFeedback.vibrate();
      setState(() {
        _mistakes++;
        _wrongFlash = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final code = widget.langCode;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Header + Hint Button
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              widget.isEndless
                  ? '${tr(code, 'endless')} · ${tr(code, 'streak')} ${widget.streak}'
                  : '${tr(code, 'level')} ${widget.puzzle.id} / ${kLevels.length}',
              style: const TextStyle(
                  color: Color(0xFFF59E0B),
                  fontWeight: FontWeight.bold,
                  fontSize: 15),
            ),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: _hintTier >= 2 || _solved
                    ? const Color(0xFF1E293B)
                    : const Color(0xFF112240),
                foregroundColor: const Color(0xFFFCD34D),
                side: const BorderSide(color: Color(0xFFF59E0B)),
              ),
              onPressed: _hintTier >= 2 || _solved ? null : _useHint,
              icon: const Icon(Icons.lightbulb, size: 18),
              label: Text(
                _hintTier == 0
                    ? '${tr(code, 'hint')} (20)'
                    : _hintTier == 1
                        ? '${tr(code, 'hint')} 2 (35)'
                        : tr(code, 'hintActive'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),

        // White High-Contrast Puzzle Card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                _promptText(),
                style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF0F172A)),
              ),
              const SizedBox(height: 16),

              // Sequence View
              if (widget.puzzle.sequenceItems != null)
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  runSpacing: 8,
                  children: widget.puzzle.sequenceItems!.map((item) {
                    final isQ = item == '?';
                    return Container(
                      width: 48,
                      height: 48,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isQ
                            ? const Color(0xFFFFFBEB)
                            : const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isQ
                              ? const Color(0xFFF59E0B)
                              : const Color(0xFFCBD5E1),
                          width: 2,
                        ),
                      ),
                      child: Text(
                        item,
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 18,
                          color: isQ
                              ? const Color(0xFFD97706)
                              : const Color(0xFF0F172A),
                        ),
                      ),
                    );
                  }).toList(),
                ),

              // 3x3 Matrix View
              if (widget.puzzle.matrixGrid != null)
                Center(
                  child: SizedBox(
                    width: 240,
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: 9,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        mainAxisSpacing: 8,
                        crossAxisSpacing: 8,
                      ),
                      itemBuilder: (_, idx) {
                        final cell = widget.puzzle.matrixGrid![idx];
                        return Container(
                          decoration: BoxDecoration(
                            color: cell == null
                                ? const Color(0xFFFFFBEB)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: cell == null
                                  ? const Color(0xFFF59E0B)
                                  : const Color(0xFFCBD5E1),
                              width: 1.8,
                            ),
                          ),
                          child: cell == null
                              ? const Center(
                                  child: Text('?',
                                      style: TextStyle(
                                          fontSize: 22,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFFD97706))),
                                )
                              : Padding(
                                  padding: const EdgeInsets.all(6),
                                  child: CustomPaint(
                                      painter: MatrixCellPainter(cell)),
                                ),
                        );
                      },
                    ),
                  ),
                ),

              // Cipher / Balance Equations
              if (widget.puzzle.equations != null)
                Directionality(
                  textDirection: TextDirection.ltr,
                  child: Column(
                    children: widget.puzzle.equations!.map((eq) {
                      return Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 10),
                        decoration: BoxDecoration(
                          color: eq.rightText == '?'
                              ? const Color(0xFFFFFBEB)
                              : const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: const Color(0xFFE2E8F0)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            for (int i = 0; i < eq.tokens.length; i++) ...[
                              buildSymbolBadge(eq.tokens[i], size: 24),
                              if (i < eq.tokens.length - 1)
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 6),
                                  child: Text(eq.op,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18,
                                          color: Color(0xFF475569))),
                                ),
                            ],
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 8),
                              child: Text('=',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 18,
                                      color: Color(0xFF475569))),
                            ),
                            Text(
                              eq.rightText,
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 19,
                                color: eq.rightText == '?'
                                    ? const Color(0xFFD97706)
                                    : const Color(0xFF0F172A),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),

              // Spatial Target
              if (widget.puzzle.spatialTarget != null)
                Center(
                  child: Container(
                    width: 90,
                    height: 90,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(12),
                      border:
                          Border.all(color: const Color(0xFFCBD5E1), width: 2),
                    ),
                    child: CustomPaint(
                        painter: SpatialPainter(widget.puzzle.spatialTarget!)),
                  ),
                ),

              // Hints Display
              if (_hintTier >= 1) ...[
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFFBEB),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFFCD34D)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        pickLoc(widget.puzzle.hint1, code),
                        style: const TextStyle(
                            color: Color(0xFF78350F),
                            fontWeight: FontWeight.w600),
                      ),
                      if (_hintTier >= 2) ...[
                        const Divider(color: Color(0xFFFDE68A)),
                        Text(
                          pickLoc(widget.puzzle.hint2, code),
                          style: const TextStyle(
                              color: Color(0xFF78350F),
                              fontWeight: FontWeight.w800),
                        ),
                      ],
                    ],
                  ),
                ),
              ],

              const SizedBox(height: 18),

              // Options Grid
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: widget.puzzle.options.any(
                        (o) => o.matrixSpec != null || o.spatialSpec != null)
                    ? 1.4
                    : 2.5,
                children: widget.puzzle.options.map((opt) {
                  final elim = _eliminated.contains(opt.id);
                  final selected = _selectedId == opt.id;
                  final isWinner = _solved && opt.id == widget.puzzle.correctId;
                  return InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: elim || _solved
                        ? null
                        : () {
                            HapticFeedback.selectionClick();
                            setState(() {
                              _selectedId = opt.id;
                              _numCtrl.clear();
                              _wrongFlash = false;
                            });
                          },
                    child: Container(
                      alignment: Alignment.center,
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: elim
                            ? const Color(0xFFF1F5F9)
                            : isWinner
                                ? const Color(0xFFECFDF5)
                                : selected
                                    ? const Color(0xFFFFFBEB)
                                    : Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isWinner
                              ? const Color(0xFF10B981)
                              : selected
                                  ? const Color(0xFFF59E0B)
                                  : const Color(0xFFCBD5E1),
                          width: selected || isWinner ? 2.2 : 1.4,
                        ),
                      ),
                      child: Opacity(
                        opacity: elim ? 0.3 : 1.0,
                        child: opt.matrixSpec != null
                            ? SizedBox(
                                width: 54,
                                height: 54,
                                child: CustomPaint(
                                    painter:
                                        MatrixCellPainter(opt.matrixSpec!)))
                            : opt.spatialSpec != null
                                ? SizedBox(
                                    width: 60,
                                    height: 60,
                                    child: CustomPaint(
                                        painter:
                                            SpatialPainter(opt.spatialSpec!)))
                                : Text(
                                    opt.localizedLabel != null
                                        ? pickLoc(opt.localizedLabel!, code)
                                        : (opt.label ?? ''),
                                    style: const TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFF0F172A),
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                      ),
                    ),
                  );
                }).toList(),
              ),

              if (widget.puzzle.numericAnswer != null && !_solved) ...[
                const SizedBox(height: 12),
                TextField(
                  controller: _numCtrl,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(
                      color: Color(0xFF0F172A), fontWeight: FontWeight.bold),
                  onChanged: (_) => setState(() {
                    _selectedId = null;
                    _wrongFlash = false;
                  }),
                  decoration: InputDecoration(
                    hintText: tr(code, 'typeNum'),
                    hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
                    filled: true,
                    fillColor: const Color(0xFFF8FAFC),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ],

              if (_wrongFlash) ...[
                const SizedBox(height: 12),
                Text(
                  tr(code, 'wrong'),
                  style: const TextStyle(
                      color: Color(0xFFDC2626), fontWeight: FontWeight.bold),
                ),
              ],

              if (_solved) ...[
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFECFDF5),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFF10B981)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tr(code, 'correct'),
                        style: const TextStyle(
                            color: Color(0xFF065F46),
                            fontWeight: FontWeight.w800,
                            fontSize: 16),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${tr(code, 'explanation')}: ${pickLoc(widget.puzzle.explanation, code)}',
                        style: const TextStyle(color: Color(0xFF064E3B)),
                      ),
                    ],
                  ),
                ),
              ],

              const SizedBox(height: 16),
              if (!_solved)
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF0F172A),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed:
                      (_selectedId == null && _numCtrl.text.trim().isEmpty)
                          ? null
                          : _checkAnswer,
                  child: Text(tr(code, 'check'),
                      style: const TextStyle(
                          fontWeight: FontWeight.w800, fontSize: 16)),
                )
              else
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF059669),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: widget.onNext,
                  child: Text(tr(code, 'next'),
                      style: const TextStyle(
                          fontWeight: FontWeight.w800, fontSize: 16)),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// 7. REAL ADMOB REWARDED INTERSTITIAL AD (+50 Coins)
// ============================================================================

class _RewardedAdDialog extends StatefulWidget {
  final String langCode;
  final VoidCallback onClaim;

  const _RewardedAdDialog({required this.langCode, required this.onClaim});

  @override
  State<_RewardedAdDialog> createState() => _RewardedAdDialogState();
}

class _RewardedAdDialogState extends State<_RewardedAdDialog> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadAndShowAd();
  }

  void _loadAndShowAd() {
    RewardedInterstitialAd.load(
      adUnitId: 'ca-app-pub-6809088871916727/9587669143',
      request: const AdRequest(),
      rewardedInterstitialAdLoadCallback: RewardedInterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          ad.fullScreenContentCallback = FullScreenContentCallback(
            onAdDismissedFullScreenContent: (ad) {
              ad.dispose();
              if (mounted) Navigator.of(context).pop();
            },
            onAdFailedToShowFullScreenContent: (ad, err) {
              ad.dispose();
              if (mounted) Navigator.of(context).pop();
            },
          );
          ad.show(
            onUserEarnedReward: (ad, reward) {
              widget.onClaim();
            },
          );
        },
        onAdFailedToLoad: (err) {
          if (mounted) {
            setState(() => _isLoading = false);
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_isLoading) ...[
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Text(tr(widget.langCode, 'wait'),
                style: const TextStyle(fontWeight: FontWeight.bold)),
          ] else ...[
            const Icon(Icons.wifi_off, size: 40, color: Colors.grey),
            const SizedBox(height: 12),
            const Text('No ad available right now',
                textAlign: TextAlign.center),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        ],
      ),
    );
  }
}
// ============================================================================
// 8. WORLD LANGUAGE PICKER SHEET
// ============================================================================

class _LanguagePickerSheet extends StatefulWidget {
  final String currentCode;
  final ValueChanged<String> onSelect;

  const _LanguagePickerSheet(
      {required this.currentCode, required this.onSelect});

  @override
  State<_LanguagePickerSheet> createState() => _LanguagePickerSheetState();
}

class _LanguagePickerSheetState extends State<_LanguagePickerSheet> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final filtered = kLanguages.where((l) {
      if (_query.trim().isEmpty) return true;
      final q = _query.toLowerCase();
      return l.nativeName.toLowerCase().contains(q) ||
          l.englishName.toLowerCase().contains(q) ||
          l.code.toLowerCase().contains(q);
    }).toList();

    return DraggableScrollableSheet(
      initialChildSize: 0.72,
      maxChildSize: 0.9,
      minChildSize: 0.4,
      expand: false,
      builder: (_, scrollCtrl) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              tr(widget.currentCode, 'languages'),
              style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: Colors.white),
            ),
            const SizedBox(height: 12),
            TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: tr(widget.currentCode, 'searchLang'),
                filled: true,
                fillColor: const Color(0xFF0A192F),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                controller: scrollCtrl,
                itemCount: filtered.length,
                itemBuilder: (_, idx) {
                  final l = filtered[idx];
                  final selected = l.code == widget.currentCode;
                  return ListTile(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    tileColor:
                        selected ? const Color(0xFFF59E0B).withAlpha(35) : null,
                    title: Text(l.nativeName,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, color: Colors.white)),
                    subtitle: Text(
                        '${l.englishName} · ${l.isRtl ? 'RTL' : 'LTR'}',
                        style: const TextStyle(color: Color(0xFF94A3B8))),
                    trailing: selected
                        ? const Icon(Icons.check_circle,
                            color: Color(0xFFF59E0B))
                        : null,
                    onTap: () => widget.onSelect(l.code),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AdMobBannerWidget extends StatefulWidget {
  const _AdMobBannerWidget();

  @override
  State<_AdMobBannerWidget> createState() => _AdMobBannerWidgetState();
}

class _AdMobBannerWidgetState extends State<_AdMobBannerWidget> {
  BannerAd? _bannerAd;
  bool _isLoaded = false;

  @override
  void initState() {
    super.initState();
    _bannerAd = BannerAd(
      adUnitId: 'ca-app-pub-6809088871916727/6045231149',
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) {
          if (mounted) setState(() => _isLoaded = true);
        },
        onAdFailedToLoad: (ad, err) {
          ad.dispose();
        },
      ),
    )..load();
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isLoaded || _bannerAd == null) {
      return const SizedBox.shrink();
    }
    return Container(
      color: const Color(0xFF0A192F),
      height: _bannerAd!.size.height.toDouble(),
      width: double.infinity,
      child: AdWidget(ad: _bannerAd!),
    );
  }
}
