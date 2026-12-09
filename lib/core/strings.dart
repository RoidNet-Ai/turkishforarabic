import 'bidi.dart';
import 'strings_more.dart';

/// UI strings. Locale tables hold every user-visible string (no hardcoded UI text).
const kLocales = ['en', 'ar'];
const localeNames = {'en': 'English', 'ar': 'العربية'};

class S {
  S(this.code);
  final String code;
  bool get rtl => code == 'ar';
  String t(String k) {
    final v = _tables[code]?[k] ?? _tables['en']![k] ?? k;
    return rtl ? isolate(v) : v;
  }

  /// Arabic text that may contain Turkish words, made safe to read.
  String a(String v) => rtl ? isolate(v) : v;
  String f(String k, Map<String, Object> v) {
    var s = _tables[code]?[k] ?? _tables['en']![k] ?? k;
    v.forEach((a, b) {
      final formMap = code == 'ar' ? arCountForms[k] : null;
      final forms = formMap == null ? null : formMap[a];
      final n = forms == null ? null : (b is int ? b : int.tryParse('$b'));
      if (forms != null && n != null) {
        var form = n == 1
            ? forms[0]
            : n == 2
                ? forms[1]
                : (n >= 3 && n <= 10)
                    ? forms[2]
                    : forms[3];
        if (n == 2 && forms.length > 4 && _arObliqueContext(s, '{$a}')) {
          form = forms[4];
        }
        s = s.replaceAll('{$a}', form.replaceAll('N', '$n'));
        return;
      }
      final x = '$b';
      s = s.replaceAll(
        '{$a}',
        rtl && RegExp('[A-Za-zÇĞİÖŞÜçğıöşü]').hasMatch(x)
            ? '\u2066$x\u2069'
            : x,
      );
    });
    return rtl ? isolate(s) : s;
  }

  /// Arabic prepositions that put a following dual into the oblique form
  /// (في يومين / من درسين / نحو دقيقتين, not يومان/درسان/دقيقتان).
  static const Set<String> _arPrepositions = {
    'في', 'من', 'إلى', 'الى', 'على', 'عن', 'ب', 'ل', 'خلال', 'نحو', 'مع',
    'حتى', 'مذ', 'منذ', 'بعد', 'قبل', 'بين', 'لدى', 'ضمن',
    // construct (idafa) heads also govern the genitive: سلسلة يومين
    'سلسلة', 'مراجعة',
  };

  /// True when [placeholder] in [value] directly follows an Arabic
  /// preposition, so a dual count form must use its oblique variant.
  static bool _arObliqueContext(String value, String placeholder) {
    final i = value.indexOf(placeholder);
    if (i <= 0) return false;
    final before = value.substring(0, i).trimRight();
    final sp = before.lastIndexOf(' ');
    final word = sp < 0 ? before : before.substring(sp + 1);
    return _arPrepositions.contains(word);
  }

  /// Arabic count phrases per key+arg: [one, two, few (3-10), many (11+),
  /// oblique two].
  static const arCountForms = <String, Map<String, List<String>>>{
    'hero_lessons': {
      'total': ['درس واحد', 'درسان', 'N دروس', 'N درسًا', 'درسين']
    },
    'pw_free4': {
      'n': ['موضوع واحد', 'موضوعان', 'N مواضيع', 'N موضوعًا', 'موضوعين']
    },
    'pw_free5': {
      'n': ['جولة واحدة', 'جولتان', 'N جولات', 'N جولة', 'جولتين']
    },
  };

  static Set<String> debugKeys(String l) => _tables[l]!.keys.toSet();

  static final _tables = <String, Map<String, String>>{
    'en': {..._en, ...moreEn},
    'ar': {..._ar, ...moreAr},
  };

  static const _en = {
    'app_name': 'Turkish for Arabic Speakers',
    'tab_learn': 'Learn',
    'tab_practice': 'Practice',
    'tab_stats': 'Progress',
    'tab_info': 'Info',
    'tab_settings': 'Settings',
    'all': 'All',
    'hero_lessons': '{done} of {total} lessons opened',
    'hero_continue': 'Continue lessons',
    'sec0': 'Sounds',
    'sec1': 'Lessons',
    'sec2': 'Dialogues',
    'sec3': 'Words',
    'tp_greet': 'Greetings',
    'tp_num': 'Numbers',
    'tp_fam': 'Family',
    'tp_food': 'Food',
    'tp_place': 'Places',
    'tp_verb': 'Verbs',
    'tp_adj': 'Adjectives',
    'tp_time': 'Time',
    'tp_colour': 'Colours',
    'tp_q': 'Questions',
    'tp_thing': 'Things',
    'tp_health': 'Health',
    'tp_travel': 'Travel',
    'tp_work': 'Work and study',
    'tp_verb2': 'More verbs',
    'tp_link2': 'Linking words',
    'tp_daily': 'Daily life',
    'tp_feel': 'Feelings',
    'tp_city': 'In the city',
    'tp_nature': 'Nature and weather',
    'sounds_intro': 'Turkish is written phonetically: each letter has one sound. These are the 29 letters with the closest Arabic sound and the differences to watch.',
    'n_words': '{n} words',
    'own_note': 'Content is original and written from the author\'s own knowledge. Grammar and pronunciation notes have not been checked by a Turkish teacher yet, so spot-check before relying on them.',
    'topic': 'Topic',
    'mode': 'Choose a mode',
    'mode0': 'Turkish word to meaning (choose)',
    'mode1': 'Meaning to Turkish word (choose)',
    'mode2': 'Meaning to Turkish word (type it)',
    'mode3': 'Grammar quiz (choose)',
    'q0': 'What does this word mean?',
    'q1': 'Which Turkish word means this?',
    'q2': 'Write the Turkish word for:',
    'q3': 'Choose the right form:',
    'type_word': 'Type the Turkish word',
    'sr_note': 'Each round starts with the items due for review, then new ones. Right answers move an item to a longer gap (1, 3, 7, 21 days). A wrong answer sends it back to the start. Typed answers ignore capitals and accents, so "cay" is accepted for "çay".',
    'check': 'Check',
    'right': 'Correct',
    'wrong': 'Not quite. Answer: {a}',
    'next': 'Next',
    'finish': 'Finish',
    'score': 'Score: {r} / {n}',
    'progress': 'Question {i} of {n}',
    'stats_h': 'Your progress',
    'stat_row': 'Seen {s} of {t}. Due now: {d}. Mastered: {m}.',
    'pro_title': 'Go Pro',
    'pro_sub': 'Unlock every lesson.',
    'pro_locked': 'Lessons {n} and later are Pro',
    'pro_go': 'See Pro plans',
    'pro_thanks': 'Thank you! Pro is on.',
    'pro_failed': 'Purchase did not go through.',
    'pro_restored': 'Purchases restored.',
    'pro_none': 'No purchases to restore.',
    'pro_none_yet': 'Plans are not available right now.',
    'pro_restore': 'Restore purchases',
    'weekly': 'Weekly',
    'monthly': 'Monthly',
    'yearly': 'Yearly',
    'lifetime': 'Lifetime',
    'roundn': 'Questions per round',
    'defaults_note':
        'Ten questions a round is a starting value. Change it here.',
    'language': 'Language',
    'privacy': 'Privacy',
    'privacy_note': 'Everything stays on this phone, including your progress. No account and no sign-up.',
    'disclaimer': 'Original learning content from the author\'s own knowledge, not yet reviewed by a Turkish teacher. Independent app, not affiliated with any government, school or exam body.',
    'ar_note': 'The Arabic text has not yet been reviewed by a native speaker.',
    'info_title': 'About this app',
    'i1_t': 'How it works',
    'i1_b': 'Start with Sounds, then the Lessons in order. Practice the words and grammar in the Practice tab. Dialogues show the words in short conversations.',
    'i2_t': 'Spaced repetition',
    'i2_b': 'Items sit in five boxes. A right answer moves an item up a box and delays the next review (same day, then 1, 3, 7 and 21 days). A wrong answer sends it back to the first box.',
    'i3_t': 'In this version',
    'i3_b': 'Two packs. A1: 29 letters, 10 lessons, 6 dialogues, 126 words and 24 grammar questions. A2-B1: 6 notes, 6 lessons, 3 dialogues, 2 reading texts, 87 words and 24 grammar questions. More languages and more content are planned. No audio yet.',
  };

  static const _ar = {
    'app_name': 'تعلم التركية للعرب من الصفر',
    'tab_learn': 'تعلّم',
    'tab_practice': 'تدريب',
    'tab_stats': 'التقدم',
    'tab_info': 'معلومات',
    'tab_settings': 'الإعدادات',
    'all': 'الكل',
    'hero_lessons': 'فتحت {done} من {total} درس',
    'hero_continue': 'تابع الدروس',
    'sec0': 'الأصوات',
    'sec1': 'الدروس',
    'sec2': 'الحوارات',
    'sec3': 'الكلمات',
    'tp_greet': 'التحيات',
    'tp_num': 'الأرقام',
    'tp_fam': 'العائلة',
    'tp_food': 'الطعام',
    'tp_place': 'الأماكن',
    'tp_verb': 'الأفعال',
    'tp_adj': 'الصفات',
    'tp_time': 'الوقت',
    'tp_colour': 'الألوان',
    'tp_q': 'الأسئلة',
    'tp_thing': 'أشياء',
    'tp_health': 'الصحة',
    'tp_travel': 'السفر',
    'tp_work': 'العمل والدراسة',
    'tp_verb2': 'أفعال إضافية',
    'tp_link2': 'أدوات الربط',
    'tp_daily': 'الحياة اليومية',
    'tp_feel': 'المشاعر',
    'tp_city': 'في المدينة',
    'tp_nature': 'الطبيعة والطقس',
    'sounds_intro': 'تُكتب التركية كما تُنطق: لكل حرف صوت واحد. هذه الحروف التسعة والعشرون مع أقرب صوت عربي والفروق المهمة.',
    'n_words': '{n} كلمة',
    'own_note': 'المحتوى أصلي ومكتوب من معرفة المؤلف. لم يراجع معلم تركية ملاحظات القواعد والنطق بعد، فتحقق منها قبل الاعتماد عليها.',
    'topic': 'الموضوع',
    'mode': 'اختر نمطاً',
    'mode0': 'من الكلمة التركية إلى المعنى (اختيار)',
    'mode1': 'من المعنى إلى الكلمة التركية (اختيار)',
    'mode2': 'من المعنى إلى الكلمة التركية (كتابة)',
    'mode3': 'اختبار القواعد (اختيار)',
    'q0': 'ما معنى هذه الكلمة؟',
    'q1': 'أي كلمة تركية تعني هذا؟',
    'q2': 'اكتب الكلمة التركية لـ:',
    'q3': 'اختر الصيغة الصحيحة:',
    'type_word': 'اكتب الكلمة التركية',
    'sr_note': 'تبدأ كل جولة بالعناصر المستحقة للمراجعة ثم الجديدة. الإجابة الصحيحة تنقل العنصر إلى فاصل أطول (1 و3 و7 و21 يوماً) والخاطئة تعيده إلى البداية. الإجابات المكتوبة تتجاهل الحروف الكبيرة والتشكيل التركي فتُقبل cay بدل çay.',
    'check': 'تحقق',
    'right': 'صحيح',
    'wrong': 'ليس تماماً. الإجابة: {a}',
    'next': 'التالي',
    'finish': 'إنهاء',
    'score': 'النتيجة: {r} / {n}',
    'progress': 'السؤال {i} من {n}',
    'stats_h': 'تقدمك',
    'stat_row': 'شوهد {s} من {t}. المستحق الآن: {d}. المتقن: {m}.',
    'pro_title': 'Pro',
    'pro_sub': 'افتح كل الدروس.',
    'pro_locked': 'الدروس من {n} فصاعدًا في Pro',
    'pro_go': 'عرض الخطط',
    'pro_thanks': 'شكراً لك! تم تفعيل Pro.',
    'pro_failed': 'لم تكتمل عملية الشراء.',
    'pro_restored': 'تمت استعادة المشتريات.',
    'pro_none': 'لا توجد مشتريات لاستعادتها.',
    'pro_none_yet': 'الخطط غير متاحة الآن.',
    'pro_restore': 'استعادة المشتريات',
    'weekly': 'أسبوعي',
    'monthly': 'شهري',
    'yearly': 'سنوي',
    'lifetime': 'مدى الحياة',
    'roundn': 'عدد الأسئلة في الجولة',
    'defaults_note': 'عشرة أسئلة في الجولة قيمة مبدئية. غيّرها هنا.',
    'language': 'اللغة',
    'privacy': 'الخصوصية',
    'privacy_note':
        'كل شيء يبقى على هذا الهاتف بما في ذلك تقدمك. بلا حساب وبلا تسجيل.',
    'disclaimer': 'محتوى تعليمي أصلي من معرفة المؤلف ولم يراجعه معلم تركية بعد. تطبيق مستقل غير تابع لأي حكومة أو مدرسة أو جهة امتحانات.',
    'ar_note': 'النص العربي لم يراجعه بعد متحدث أصلي.',
    'info_title': 'عن التطبيق',
    'i1_t': 'كيف يعمل',
    'i1_b': 'ابدأ بالأصوات ثم الدروس بالترتيب. تدرّب على الكلمات والقواعد في تبويب التدريب. تعرض الحوارات الكلمات في محادثات قصيرة.',
    'i2_t': 'التكرار المتباعد',
    'i2_b': 'تقع العناصر في خمسة صناديق. الإجابة الصحيحة ترفع العنصر صندوقاً ويتأخر الاستعراض التالي (في اليوم نفسه، ثم بعد 1، 3، 7، 21 يومًا). والخاطئة تنزل به إلى الصندوق الأول.',
    'i3_t': 'في هذه النسخة',
    'i3_b': 'حزمتان. A1: 29 حرفاً و10 دروس و6 حوارات و126 كلمة و24 سؤال قواعد. A2-B1: 6 ملاحظات و6 دروس و3 حوارات ونصان للقراءة و87 كلمة و24 سؤال قواعد. ستُضاف لغات ومحتوى آخر. لا صوت بعد.',
  };
}
