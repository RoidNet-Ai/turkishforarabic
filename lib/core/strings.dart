import 'bidi.dart';
import 'strings_extra.dart';
import 'strings_more.dart';

/// UI strings. Locale tables hold every user-visible string (no hardcoded UI text).
const kLocales = ['en', 'ar', 'tr'];
const localeNames = {'en': 'English', 'ar': 'العربية', 'tr': 'Türkçe'};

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
    // verbs governing the accusative: أنجزت درسين
    'أنجزت',
  };

  /// True when [placeholder] in [value] directly follows an Arabic
  /// preposition, so a dual count form must use its oblique variant.
  static bool _arObliqueContext(String value, String placeholder) {
    final i = value.indexOf(placeholder);
    if (i <= 0) return false;
    final before = value.substring(0, i).trimRight();
    final sp = before.lastIndexOf(' ');
    var word = sp < 0 ? before : before.substring(sp + 1);
    // Strip attached punctuation (e.g. 'سلسلة:' before the placeholder).
    word = word.replaceAll(RegExp(r'[:،.!؟?;]+$'), '');
    return _arPrepositions.contains(word);
  }

  /// Arabic count phrases per key+arg: [one, two, few (3-10), many (11+),
  /// oblique two].
  static const arCountForms = <String, Map<String, List<String>>>{
    'hero_lessons': {
      'done': ['درسًا واحدًا', 'درسين', 'N دروس', 'N درسًا', 'درسين'],
      'total': ['درس واحد', 'درسان', 'N دروس', 'N درسًا', 'درسين']
    },
    'pw_free4': {
      'n': ['موضوع واحد', 'موضوعان', 'N مواضيع', 'N موضوعًا', 'موضوعين']
    },
    'pw_free5': {
      'n': ['جولة واحدة', 'جولتان', 'N جولات', 'N جولة', 'جولتين']
    },
    'n_lessons': {
      'n': ['درس واحد', 'درسان', 'N دروس', 'N درسًا', 'درسين']
    },
    'pw_free2': {
      'n': ['درس واحد', 'درسين', 'N دروس', 'N درسًا', 'درسين']
    },
    'pw_free3': {
      'n': ['درس واحد', 'درسين', 'N دروس', 'N درسًا', 'درسين']
    },
    'pw_free7': {
      'n': ['درس واحد', 'درسين', 'N دروس', 'N درسًا', 'درسين']
    },
    'ad_unlocked_q': {
      'n': ['سؤال واحد', 'سؤالين', 'N أسئلة', 'N سؤالًا', 'سؤالين']
    },
    'ad_unlocked_item': {
      'n': ['عنصر واحد', 'عنصرين', 'N عناصر', 'N عنصرًا', 'عنصرين']
    },
    'add_items': {
      'n': ['درس واحد', 'درسين', 'N دروس', 'N درسًا', 'درسين']
    },
  };

  static Set<String> debugKeys(String l) => _tables[l]!.keys.toSet();

  /// The whole table, for the shared completeness guard. Test-facing only.
  static Map<String, Map<String, String>> get debugTables => _tables;

  static final _tables = <String, Map<String, String>>{
    'en': {..._en, ...moreEn, ...extraEn},
    'ar': {..._ar, ...moreAr, ...extraAr},
    'tr': {..._tr, ...moreTr, ...extraTr},
  };

  static const _en = {
    'app_name': 'Turkish for Arabic Speakers',
    'tab_learn': 'Learn',
    'tab_practice': 'Practice',
    'tab_stats': 'Progress',
    'tab_info': 'Info',
    'tab_settings': 'Settings',
    'all': 'All',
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
    'check': 'Check',
    'right': 'Correct',
    'wrong': 'Not quite. Answer: {a}',
    'next': 'Next',
    'finish': 'Finish',
    'score': 'Score: {r} / {n}',
    'progress': 'Question {i} of {n}',
    'stats_h': 'Your progress',
    'stat_row': 'Seen {s} of {t}. Due now: {d}. Mastered: {m}.',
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
    'language': 'Language',
    'privacy': 'Privacy',
    'disclaimer': 'Original learning content from the author\'s own knowledge, not yet reviewed by a Turkish teacher. Independent app, not affiliated with any government, school or exam body.',
    'info_title': 'About this app',
    'i1_t': 'How it works',
    'i1_b': 'Start with Sounds, then the Lessons in order. Practice the words and grammar in the Practice tab. Dialogues show the words in short conversations.',
    'i2_t': 'Spaced repetition',
    'i2_b': 'Items sit in five boxes. A right answer moves an item up a box and delays the next review (same day, then 1, 3, 7 and 21 days). A wrong answer sends it back to the first box.',
  };

  static const _ar = {
    'app_name': 'تعلم التركية للعرب من الصفر',
    'tab_learn': 'تعلّم',
    'tab_practice': 'تدريب',
    'tab_stats': 'التقدم',
    'tab_info': 'معلومات',
    'tab_settings': 'الإعدادات',
    'all': 'الكل',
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
    'check': 'تحقق',
    'right': 'صحيح',
    'wrong': 'ليس تماماً. الإجابة: {a}',
    'next': 'التالي',
    'finish': 'إنهاء',
    'score': 'النتيجة: {r} / {n}',
    'progress': 'السؤال {i} من {n}',
    'stats_h': 'تقدمك',
    'stat_row': 'شوهد {s} من {t}. المستحق الآن: {d}. المتقن: {m}.',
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
    'language': 'اللغة',
    'privacy': 'الخصوصية',
    'disclaimer': 'محتوى تعليمي أصلي من معرفة المؤلف ولم يراجعه معلم تركية بعد. تطبيق مستقل غير تابع لأي حكومة أو مدرسة أو جهة امتحانات.',
    'info_title': 'عن التطبيق',
    'i1_t': 'كيف يعمل',
    'i1_b': 'ابدأ بالأصوات ثم الدروس بالترتيب. تدرّب على الكلمات والقواعد في تبويب التدريب. تعرض الحوارات الكلمات في محادثات قصيرة.',
    'i2_t': 'التكرار المتباعد',
    'i2_b': 'تقع العناصر في خمسة صناديق. الإجابة الصحيحة ترفع العنصر صندوقاً ويتأخر الاستعراض التالي (في اليوم نفسه، ثم بعد 1، 3، 7، 21 يومًا). والخاطئة تنزل به إلى الصندوق الأول.',
  };

  static const _tr = {
    'app_name': 'Araplar için Türkçe',
    'tab_learn': 'Öğren',
    'tab_practice': 'Alıştırma',
    'tab_stats': 'İlerleme',
    'tab_info': 'Bilgi',
    'tab_settings': 'Ayarlar',
    'all': 'Tümü',
    'hero_continue': 'Derslere devam et',
    'sec0': 'Sesler',
    'sec1': 'Dersler',
    'sec2': 'Diyaloglar',
    'sec3': 'Kelimeler',
    'tp_greet': 'Selamlaşma',
    'tp_num': 'Sayılar',
    'tp_fam': 'Aile',
    'tp_food': 'Yemek',
    'tp_place': 'Yerler',
    'tp_verb': 'Fiiller',
    'tp_adj': 'Sıfatlar',
    'tp_time': 'Zaman',
    'tp_colour': 'Renkler',
    'tp_q': 'Soru kelimeleri',
    'tp_thing': 'Nesneler',
    'tp_health': 'Sağlık',
    'tp_travel': 'Yolculuk',
    'tp_work': 'İş ve eğitim',
    'tp_verb2': 'Daha çok fiil',
    'tp_link2': 'Bağlaçlar',
    'tp_daily': 'Günlük hayat',
    'tp_feel': 'Duygular',
    'tp_city': 'Şehirde',
    'tp_nature': 'Doğa ve hava',
    'sounds_intro': 'Türkçe yazıldığı gibi okunur: her harfin tek bir sesi vardır. Bunlar, Arapçadaki en yakın sesiyle birlikte 29 harf ve dikkat edilecek farklar.',
    'n_words': '{n} kelime',
    'topic': 'Konu',
    'mode': 'Bir mod seç',
    'mode0': 'Türkçe kelimeden anlamına (seçmeli)',
    'mode1': 'Anlamdan Türkçe kelimeye (seçmeli)',
    'mode2': 'Anlamdan Türkçe kelimeye (yazarak)',
    'mode3': 'Dil bilgisi testi (seçmeli)',
    'q0': 'Bu kelime ne demek?',
    'q1': 'Bu anlam hangi Türkçe kelime?',
    'q2': 'Şunun Türkçesini yaz:',
    'q3': 'Doğru biçimi seç:',
    'type_word': 'Türkçe kelimeyi yaz',
    'check': 'Kontrol et',
    'right': 'Doğru',
    'wrong': 'Olmadı. Cevap: {a}',
    'next': 'Sonraki',
    'finish': 'Bitir',
    'score': 'Puan: {r} / {n}',
    'progress': 'Soru {i} / {n}',
    'stats_h': 'İlerlemen',
    'stat_row': 'Görülen {s} / {t}. Şimdi tekrar: {d}. Öğrenilen: {m}.',
    'pro_go': 'Pro planları gör',
    'pro_thanks': 'Teşekkürler! Pro açık.',
    'pro_failed': 'Satın alma tamamlanmadı.',
    'pro_restored': 'Satın alımlar geri yüklendi.',
    'pro_none': 'Geri yüklenecek satın alım yok.',
    'pro_none_yet': 'Planlar şu anda kullanılamıyor.',
    'pro_restore': 'Satın alımları geri yükle',
    'weekly': 'Haftalık',
    'monthly': 'Aylık',
    'yearly': 'Yıllık',
    'lifetime': 'Ömür boyu',
    'roundn': 'Bir turdaki soru sayısı',
    'language': 'Dil',
    'privacy': 'Gizlilik',
    'disclaimer': 'Özgün öğrenme içeriği, yazarın kendi bilgisine dayanır; henüz bir Türkçe öğretmeni tarafından incelenmedi. Bağımsız uygulama; hiçbir kurum, okul veya sınav kuruluyla bağlantılı değildir.',
    'info_title': 'Bu uygulama hakkında',
    'i1_t': 'Nasıl çalışır',
    'i1_b': 'Sesler ile başla, sonra dersleri sırayla izle. Kelimeleri ve dil bilgisini Alıştırma sekmesinde çalış. Diyaloglar kelimeleri kısa konuşmalarda gösterir.',
    'i2_t': 'Aralıklı tekrar',
    'i2_b': 'Öğeler beş kutuda durur. Doğru cevap öğeyi bir üst kutuya taşır ve sonraki tekrarı öteler (aynı gün, sonra 1, 3, 7 ve 21 gün). Yanlış cevap öğeyi ilk kutuya geri gönderir.',
  };
}
