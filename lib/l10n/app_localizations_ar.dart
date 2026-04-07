// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'معالج المرحلة صفر';

  @override
  String get welcomeSubtitle =>
      'سد الفجوة بين الأفكار البشرية وأوامر الذكاء الاصطناعي.';

  @override
  String get startButton => 'ابدأ الإعداد';

  @override
  String get nextButton => 'التالي';

  @override
  String get backButton => 'رجوع';

  @override
  String get copyButton => 'نسخ إلى الحافظة';

  @override
  String get copiedMessage => 'تم النسخ إلى الحافظة!';

  @override
  String get resultTitle => 'اكتمل الإعداد!';

  @override
  String get resultSubtitle =>
      'انسخ القواعد التي تم إنشاؤها أدناه والصقها في ملف rules.txt أو .cursorrules في مشروعك.';

  @override
  String get q1Text => 'ما هو الحجم النهائي أو الرؤية الكاملة لهذا التطبيق؟';

  @override
  String get q1cA =>
      'مجرد نموذج أولي سريع أو MVP لاختبار الفكرة بسرعة. قد يتم التخلص منه لاحقًا.';

  @override
  String get q1cB =>
      'تطبيق أعمال أساسي قوي. سيحتوي على ميزات متعددة وسيتم صيانته بواسطة فريق.';

  @override
  String get q1cC =>
      'تطبيق مؤسسي ضخم ومعقد (مثل المعاملات البنكية أو الرعاية الصحية).';

  @override
  String get q2Text =>
      'إذا دخل المستخدم إلى نفق بلا إنترنت، ماذا يجب أن يفعل التطبيق؟';

  @override
  String get q2cA =>
      'يصبح التطبيق غير قابل للاستخدام. اعرض شاشة \"لا يوجد إنترنت\".';

  @override
  String get q2cB =>
      'يمكنهم عرض البيانات القديمة التي تم تحميلها مسبقًا (مثل قراءة رسائل البريد الإلكتروني القديمة)، ولكن لا يمكنهم إنشاء أي شيء جديد.';

  @override
  String get q2cC =>
      'يمكنهم استخدام التطبيق بشكل طبيعي! يمكنهم تعديل الأشياء ومزامنتها بذكاء مع السحابة لاحقًا عند عودة الإنترنت.';

  @override
  String get q3Text =>
      'هل يجب أن تتحدث الأشياء على الشاشة فورًا عندما يفعل شخص آخر شيئًا؟ (مثل الدردشة المباشرة، متتبع أوبر، أو أسهم البورصة؟)';

  @override
  String get q3cA =>
      'لا، يتم تحميل البيانات فقط عندما يفتح المستخدم الصفحة أو يقوم بالسحب للتحديث.';

  @override
  String get q3cB =>
      'نعم، يجب أن تكون مباشرة تماماً دون أن يلمس المستخدم أي شيء.';

  @override
  String get q4Text =>
      'هل ستقوم بإرسال رابط لمستخدم يفتح مباشرة صفحة معينة داخل التطبيق؟ (أو هل نبني نسخة ويب؟)';

  @override
  String get q4cA =>
      'لا، الأشخاص فقط يفتحون التطبيق ويبدأون من الشاشة الرئيسية.';

  @override
  String get q4cB => 'نعم، مشاركة الروابط (التوجيه العميق) مطلوبة.';

  @override
  String get q5Text => 'أين يتم حفظ بيانات المستخدمين في السحابة؟';

  @override
  String get q5cA =>
      'أحتاج إلى خلفية متكاملة وسهلة. لا أريد كتابة أكواد خادم مخصصة.';

  @override
  String get q5cB =>
      'قام فريق آخر ببناء خادم API لي. لدي روابط ويب (URLs) فقط.';

  @override
  String get q5cC => 'يبقى كل شيء على هاتف المستخدم. لا توجد سحابة.';

  @override
  String get q6Text => 'ما مدى تميز تصميم التطبيق؟';

  @override
  String get q6cA =>
      'نظيف، قياسي، ومألوف. فقط استخدم مكونات جوجل/أبل الافتراضية لتوفير الوقت.';

  @override
  String get q6cB =>
      'مخصص للغاية. لدينا ألوان علامتنا التجارية الفريدة، أشكال مخصصة، وملف تصميم Figma.';

  @override
  String get q7Text => 'من هم مستخدمو هذا التطبيق؟';

  @override
  String get q7cA => 'أشخاص يتحدثون لغة واحدة فقط (في الوقت الحالي).';

  @override
  String get q7cB =>
      'أشخاص من جميع أنحاء العالم. يجب أن يدعم لغات متعددة على الفور.';

  @override
  String get q8Text => 'هل يحتاج التطبيق إلى التحدث إلى العتاد المادي للهاتف؟';

  @override
  String get q8cA => 'لا، إنه يقرأ ويكتب النصوص والصور على الشاشة فقط.';

  @override
  String get q8cB => 'نعم، يستخدم الكاميرا، موقع GPS، البلوتوث، أو الميكروفون.';

  @override
  String get q9Text => 'ما مدى صرامتنها بخصوص الأخطاء البرمجية الآن؟';

  @override
  String get q9cA => 'تحرك بسرعة واكسر الأشياء. فقط ابنه حتى نتمكن من رؤيته.';

  @override
  String get q9cB =>
      'يجب أن تعمل العمليات الحسابية والمنطق الأساسي بشكل مثالي، لكن الأخطاء في واجهة المستخدم مقبولة.';

  @override
  String get q9cC => 'استقرار على مستوى البنوك. لا يمكن أن ينهار.';

  @override
  String progressText(int current, int total) {
    return 'السؤال $current من $total';
  }
}
