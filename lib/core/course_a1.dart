import 'model.dart';

/// Course 1: Turkish from zero, for Arabic speakers.
/// Sounds and reading first, then the sentence, the cases, then the verb.

const a1Letters = <Letter>[
    Letter(
      'A',
      'a',
      'Open "a", like the a in "father".',
      'فتحة مفتوحة مثل الألف في "ساد"، بفم مفتوح.',
      'ana',
      'أم',
      'mother',
    ),
    Letter('B', 'b', 'Like the "b" in "book".', 'مثل حرف ب.', 'baba', 'أب', 'father'),
    Letter(
      'C',
      'c',
      'The "j" in "jam". Never a "k".',
      'مثل حرف ج في "جمل" (وليس الجيم المصرية).',
      'cam',
      'زجاج',
      'glass',
    ),
    Letter(
      'Ç',
      'ç',
      '"ch" as in "church", as in "chair".',
      'صوت "تش" مثل "church". لا يوجد له حرف في العربية: انطق ت ثم ش بسرعة.',
      'çay',
      'شاي',
      'tea',
    ),
    Letter('D', 'd', 'Like the "d" in "door".', 'مثل حرف د.', 'deniz', 'بحر', 'sea'),
    Letter(
      'E',
      'e',
      'Like the "e" in "bed", short and open.',
      'مثل "e" في "bed"، بين الفتحة والكسرة.',
      'el',
      'يد',
      'hand',
    ),
    Letter('F', 'f', 'Like the "f" in "fish".', 'مثل حرف ف.', 'fil', 'فيل', 'elephant'),
    Letter(
      'G',
      'g',
      'Always hard, like the "g" in "go", even before e and i.',
      'دائماً شديدة مثل الجيم المصرية أو "g" في "go"، حتى قبل e وi.',
      'gece',
      'ليل',
      'night',
    ),
    Letter(
      'Ğ',
      'ğ',
      '"Soft g". Never starts a word. It lengthens the vowel before it and is not pronounced as a consonant.',
      '"غ ناعمة". لا تبدأ بها كلمة. تُطيل الحرف المتحرك قبلها ولا تُنطق كحرف غين.',
      'dağ',
      'جبل',
      'mountain',
    ),
    Letter(
      'H',
      'h',
      'Like the "h" in "hello", always pronounced, even at the end of a syllable.',
      'مثل حرف ه وتُنطق دائماً حتى في آخر المقطع.',
      'hava',
      'هواء، طقس',
      'air, weather',
    ),
    Letter(
      'I',
      'ı',
      'A short vowel with the tongue pulled back and the lips not rounded, close to the "i" in "bit" but further back.',
      'لا مقابل له في العربية. حركة قصيرة اللسان فيها إلى الخلف والشفتان غير مستديرتين، بين الكسرة والضمة.',
      'ışık',
      'ضوء',
      'light',
    ),
    Letter(
      'İ',
      'i',
      'The "i" in "sit". Note the dot: İ is a different letter from I.',
      '"i" قصيرة مثل الكسرة. انتبه للنقطة: İ حرف مختلف عن I.',
      'iki',
      'اثنان',
      'two',
    ),
    Letter(
      'J',
      'j',
      'Like the "s" in "measure", the French j. Rare, mostly in loan words.',
      'مثل "j" الفرنسية أو الحرف الفارسي ژ. نادر وأكثره في الكلمات المستعارة.',
      'garaj',
      'مرآب',
      'garage',
    ),
    Letter(
      'K',
      'k',
      'Like the "k" in "kite". Before e, i, ö, ü it is a little softer.',
      'مثل حرف ك. قبل e وi وö وü تكون أنعم قليلاً.',
      'kedi',
      'قط',
      'cat',
    ),
    Letter(
      'L',
      'l',
      'Like the "l" in "lamp".',
      'مثل حرف ل.',
      'lale',
      'زهرة التوليب',
      'tulip',
    ),
    Letter('M', 'm', 'Like the "m" in "moon".', 'مثل حرف م.', 'masa', 'طاولة', 'table'),
    Letter('N', 'n', 'Like the "n" in "night".', 'مثل حرف ن.', 'ne', 'ماذا', 'what'),
    Letter(
      'O',
      'o',
      'Rounded "o", like the "o" in "more" but shorter.',
      '"o" مستديرة مثل ضمة قصيرة مع استدارة الشفتين.',
      'okul',
      'مدرسة',
      'school',
    ),
    Letter(
      'Ö',
      'ö',
      'Not in English. Say "e" with the lips rounded, as in German ö.',
      'غير موجودة في العربية. انطق "o" مع تقديم اللسان كما في ö الألمانية.',
      'göz',
      'عين',
      'eye',
    ),
    Letter(
      'P',
      'p',
      'Like the "p" in "pen", with a small puff of air.',
      'غير موجودة في العربية. مثل ب لكن بلا اهتزاز في الأحبال الصوتية وبنفَس خفيف.',
      'para',
      'مال',
      'money',
    ),
    Letter(
      'R',
      'r',
      'A light tap of the tongue, like the Scottish r.',
      'مثل حرف ر بنقرة خفيفة من اللسان.',
      'renk',
      'لون',
      'colour',
    ),
    Letter('S', 's', 'Like the "s" in "sun".', 'مثل حرف س.', 'su', 'ماء', 'water'),
    Letter('Ş', 'ş', 'Like the "sh" in "ship".', 'مثل حرف ش.', 'şeker', 'سكر', 'sugar'),
    Letter(
      'T',
      't',
      'Like the "t" in "top".',
      'مثل حرف ت (وليس ط المفخمة).',
      'tuz',
      'ملح',
      'salt',
    ),
    Letter(
      'U',
      'u',
      'Rounded "u", like the "oo" in "boot" but shorter.',
      '"u" مستديرة مثل الضمة الطويلة.',
      'uzun',
      'طويل',
      'long',
    ),
    Letter(
      'Ü',
      'ü',
      'Not in English. Shape the lips as for "oo" but say "ee" with the tongue, as in German ü.',
      'غير موجودة في العربية. استدر الشفتين كما لحرف و وانطق ي باللسان.',
      'üç',
      'ثلاثة',
      'three',
    ),
    Letter(
      'V',
      'v',
      'Like the "v" in "van".',
      'مثل "v" الإنجليزية (ڤ)، بين ف وو.',
      'vapur',
      'باخرة',
      'ferry',
    ),
    Letter(
      'Y',
      'y',
      'Like the "y" in "yes".',
      'حرف ي الساكن مثل "y" في "yes".',
      'yol',
      'طريق',
      'road',
    ),
    Letter('Z', 'z', 'Like the "z" in "zoo".', 'مثل حرف ز.', 'zaman', 'وقت', 'time'),
];

final a1Lessons = parseLessons('''
=== lesson
title|Read Turkish in ten minutes|اقرأ التركية في عشر دقائق
unit|1|الأصوات والقراءة|Sounds and reading
en|Turkish has 29 letters: the 26 you know, without q, w and x, plus ç, ğ, ı, ö, ş and ü. Each letter keeps one sound, and every vowel is written, so a word is read exactly as it is spelled.
en|Three letters are the ones learners miss. c is the "j" in jam (cam = glass). ç is "ch" (çay = tea). ğ is never a consonant: it lengthens the vowel before it (dağ = mountain, said "daa").
en|ı is not i. It is a short vowel with the tongue pulled back, between the "i" in bit and the "u" in put (ışık = light). j is the French j (garaj). y is "y" as in yes (yol = road).
en|Read every vowel you see, even in the middle of a word. Arabic drops short vowels; Turkish never does, so kitap is ki-tap, not "ktap".
ar|التركية ٢٩ حرفاً: الـ٢٦ المعروفة دون q وw وx، زائد ç وğ وı وö وş وü. لكل حرف صوت واحد، وتُكتب كل الحركات، فتُقرأ الكلمة كما تُكتب تماماً.
ar|ثلاثة حروف يخطئ فيها الناطق بالعربية: c هي الجيم (cam = زجاج)، وç هي «تش» (çay = شاي)، وğ ليست غيناً بل تُطيل الحركة قبلها (dağ = جبل، تُنطق «داا»).
ar|ı ليست i: حركة قصيرة باللسان مسحوباً إلى الخلف، بين الكسرة والضمة (ışık = ضوء). وj هي الجيم الفرنسية (garaj)، وy هي الياء (yol = طريق).
ar|انطق كل حركة تراها حتى في وسط الكلمة. العربية تحذف الحركات القصيرة، والتركية لا تحذفها أبداً: kitap هي «كي-تاب» لا «كْتاب».
ex|çay|شاي|tea
ex|dağ|جبل|mountain
ex|ışık|ضوء|light
ex|göz|عين|eye
ex|şeker|سكر|sugar
ex|yol|طريق|road
tip|Do not read c as k: cam is "jam" (glass). ş is "sh" and ç is "ch", so şimdi is "shimdi" and çok is "chok".|لا تقرأ c كافاً: cam هي «جام». وş هي ش، وç هي تش، فـşimdi «شِمْدي» وçok «تْشوك».
=== lesson
title|Vowel harmony|تناغم الحركات
unit|1|الأصوات والقراءة|Sounds and reading
en|Turkish adds endings to the end of a word, and the vowel of the ending copies the last vowel of the word. This is vowel harmony, and it is the engine of the whole language.
en|Two-way harmony chooses a or e: after a, ı, o, u the ending takes a; after e, i, ö, ü it takes e. kitap-lar (books), ev-ler (houses).
en|Four-way harmony chooses ı, i, u or ü: a and ı give ı; e and i give i; o and u give u; ö and ü give ü. kitap-ım (my book), ev-im (my house), okul-um (my school), göz-üm (my eye).
en|Learn the last vowel of a word and you know the vowel of every ending you will ever add to it.
ar|التركية تلحق اللواحق بآخر الكلمة، وحركة اللاحقة تقلّد آخر حركة في الكلمة. هذا هو تناغم الحركات، وهو محرّك اللغة كلها.
ar|التناغم الثنائي يختار a أو e: بعد a وı وo وu تأتي a، وبعد e وi وö وü تأتي e. kitap-lar (كتب)، ev-ler (بيوت).
ar|التناغم الرباعي يختار ı أو i أو u أو ü: بعد a وı تأتي ı، وبعد e وi تأتي i، وبعد o وu تأتي u، وبعد ö وü تأتي ü. kitap-ım (كتابي)، ev-im (بيتي)، okul-um (مدرستي)، göz-üm (عيني).
ar|اعرف آخر حركة في الكلمة تعرف حركة كل لاحقة ستضيفها إليها.
tb|-lar|-ler|after a, ı, o, u / after e, i, ö, ü
tb|-ım|-im|-um|-üm
tb|-da|-de|-ta|-te
ex|kitaplar|كتب|books
ex|evler|بيوت|houses
ex|okulum|مدرستي|my school
ex|gözüm|عيني|my eye
tip|A word keeps its harmony all the way through: İstanbul'da, not İstanbul'de.|الكلمة تحافظ على تناغمها حتى النهاية: İstanbul'da لا İstanbul'de.
=== lesson
title|Consonants that change|حروف تتغير
unit|1|الأصوات والقراءة|Sounds and reading
en|When a word ending in p, ç, t or k takes an ending that starts with a vowel, that last consonant softens: p becomes b, ç becomes c, t becomes d, k becomes ğ. kitap -> kitabı, ağaç -> ağacı, çocuk -> çocuğu.
en|The hard consonants p, ç, t, k, f, h, s, ş also change the locative: after them the ending is -ta/-te, after a vowel or a soft consonant it is -da/-de. kitapta (in the book), evde (at home), okulda (at school).
en|This is why Turkish sounds smooth: the word and its ending always agree in voice.
en|The change is written, so the word really changes shape: kitap today, kitabım tomorrow. Do not look for the old letter.
ar|إذا أخذت الكلمة المنتهية بـp أو ç أو t أو k لاحقة تبدأ بحركة، تلين الأخيرة: p تصير b، وç تصير c، وt تصير d، وk تصير ğ. kitap : kitabı، ağaç : ağacı، çocuk : çocuğu.
ar|الحروف الشديدة p وç وt وk وf وh وs وş تغيّر أيضاً لاحقة المكان: بعدها تأتي -ta/-te، وبعد حركة أو حرف رخو تأتي -da/-de. kitapta (في الكتاب)، evde (في البيت)، okulda (في المدرسة).
ar|لهذا تبدو التركية سلسة: الكلمة ولاحقتها تتفقان دائماً في الشدة والرخاوة.
ar|التغيّر مكتوب، فالكلمة تتغير حقاً: kitap اليوم وkitabım غداً. لا تبحث عن الحرف القديم.
tb|-da / -de|after a vowel or b c d g ğ j l m n r v y z|evde, okulda
tb|-ta / -te|after p ç t k f h s ş|kitapta, ağaçta
ex|kitabı|كتابه|his book
ex|ağaçta|في الشجرة|in the tree
ex|çocuğu|الطفل (مفعول)|the child (object)
ex|okulda|في المدرسة|at school
tip|Compare kitap and kitabı out loud. The b is not a mistake; it is the same word with an ending.|قارن kitap وkitabı بصوت عالٍ. الباء ليست خطأً بل الكلمة نفسها مع لاحقة.
=== lesson
title|Syllables and stress|المقاطع والنبر
unit|1|الأصوات والقراءة|Sounds and reading
en|Turkish words are read syllable by syllable and the stress normally falls on the last syllable: kitap (ki-TAP), geliyorum (ge-li-yo-RUM).
en|Place names and some old loan words keep an earlier stress: İSTANBUL, ANKARA, masa, pencere. A wrong stress never breaks understanding, so do not stop to think about it.
en|Long vowels in loan words are written with â, î and û and are still read long: kâğıt (paper), dinî (religious).
en|Read slowly and split the word: o-ku-yo-rum. Speed comes later, and it comes by itself.
ar|تُقرأ الكلمات التركية مقطعاً مقطعاً، والنبر يقع عادة على المقطع الأخير: kitap (كي-تاب)، geliyorum (ge-li-yo-RUM).
ar|أسماء الأماكن وبعض الكلمات القديمة المستعارة تحتفظ بنبر أبكر: İSTANBUL، ANKARA، masa، pencere. والنبر الخاطئ لا يمنع الفهم، فلا تتوقف عنده.
ar|الحركات الطويلة في الكلمات المستعارة تُكتب بـâ وî وû وتُنطق طويلة: kâğıt (ورق)، dinî (ديني).
ar|اقرأ ببطء وقسّم الكلمة: o-ku-yo-rum. السرعة تأتي لاحقاً ومن تلقاء نفسها.
ex|kitap|كتاب|book
ex|geliyorum|أنا قادم|I am coming
ex|kâğıt|ورق|paper
ex|pencere|نافذة|window
tip|Stress the last syllable of a normal word: okuYORum, gidiyoRUZ. Names keep their own stress.|انبر المقطع الأخير في الكلمات العادية: okuYORum، gidiyoRUZ. والأسماء تحتفظ بنبرها.
=== lesson
title|Pronouns and "I am"|الضمائر وفعل الكينونة
unit|2|أساسيات الجملة|The sentence
en|The pronouns are ben (I), sen (you), o (he, she, it), biz (we), siz (you plural and polite), onlar (they).
en|Turkish has no separate word for am, is, are in the present: a personal ending goes on the end of the word. iyi-yim (I am fine), iyi-sin, iyi, iyi-yiz, iyi-siniz, iyi-ler.
en|After a vowel the ending takes a y: iyi-yim, öğrenci-yim, hasta-yım. After a consonant it attaches directly: doktor-um, öğrenci-sin, hasta-sın.
en|For the negative, değil carries the endings: doktor değilim (I am not a doctor), iyi değilsin (you are not fine).
ar|الضمائر هي ben (أنا)، sen (أنت)، o (هو أو هي)، biz (نحن)، siz (أنتم وحضرتك)، onlar (هم).
ar|لا توجد في التركية كلمة منفصلة تقابل am أو is أو are في الحاضر: تُلحق لاحقة شخصية بآخر الكلمة. iyi-yim (أنا بخير)، iyi-sin، iyi، iyi-yiz، iyi-siniz، iyi-ler.
ar|بعد الحركة تأخذ اللاحقة y: iyi-yim، öğrenci-yim، hasta-yım. وبعد الساكن تلتصق مباشرة: doktor-um، öğrenci-sin، hasta-sın.
ar|في النفي تحمل değil اللواحق: doktor değilim (لست طبيباً)، iyi değilsin (لست بخير).
tb|ben|-im / -yim|I am
tb|sen|-sin|you are
tb|o|—|he, she, it is
tb|biz|-iz / -yiz|we are
tb|siz|-siniz|you are (plural)
tb|onlar|-ler / -lar|they are
ex|İyiyim.|أنا بخير.|I am fine.
ex|Öğrenciyim.|أنا طالب.|I am a student.
ex|Doktor değilim.|لست طبيباً.|I am not a doctor.
ex|Siz nasılsınız?|كيف حالكم؟|How are you?
tip|o takes no ending: o öğrenci (he is a student). Adding -dir (öğrencidir) only makes it formal and news-like.|الضمير o بلا لاحقة: o öğrenci (هو طالب). وإضافة -dir (öğrencidir) تجعله رسمياً كأسلوب الأخبار فقط.
=== lesson
title|No article, no gender|لا أداة تعريف ولا تأنيث
unit|2|أساسيات الجملة|The sentence
en|Turkish has no word for "a" or "the" and no masculine or feminine: kitap is a book or the book, o is he, she or it.
en|bir means one and also "a": bir kitap (a book). It is left out when you speak about something in general.
en|Because there is no gender, adjectives never change: iyi bir doktor is a good doctor, man or woman.
en|Arabic speakers look for the article first. In Turkish, look at the ending instead: the object ending -ı often carries the meaning of "the".
ar|لا كلمة في التركية لـ«a» أو «the» ولا مذكر ومؤنث: kitap تعني كتاباً أو الكتاب، وo تعني هو أو هي.
ar|bir تعني «واحد» و«أداة تنكير»: bir kitap (كتاب). وتُحذف عند الحديث عن شيء بشكل عام.
ar|لأنه لا يوجد تأنيث، لا تتغير الصفات أبداً: iyi bir doktor طبيب جيد رجلاً كان أو امرأة.
ar|الناطق بالعربية يبحث عن أداة التعريف أولاً. في التركية انظر إلى اللاحقة: لاحقة المفعول -ı كثيراً ما تحمل معنى «ال».
ex|bir kitap|كتاب|a book
ex|Kitap okuyorum.|أقرأ كتاباً.|I am reading a book.
ex|iyi bir doktor|طبيب جيد|a good doctor
ex|o|هو، هي|he, she
tip|Do not translate "the" as bir. bir means a or one; "the book" is usually just kitap, or kitabı as an object.|لا تترجم «ال» بـbir. bir تعني «واحد/أداة تنكير»، و«الكتاب» تكون kitap أو kitabı إذا كانت مفعولاً.
=== lesson
title|Plural -lar / -ler|الجمع
unit|2|أساسيات الجملة|The sentence
en|The plural ending is -lar or -ler, chosen by two-way harmony: kitap-lar, ev-ler, okul-lar, göz-ler.
en|After a number you do not add the plural: üç kitap (three books), iki ev (two houses). The number already says it.
en|The plural is used with "they": onlar öğrenci-ler (they are students).
en|Words that are masses stay singular: su (water), ekmek (bread), para (money).
ar|لاحقة الجمع -lar أو -ler بحسب التناغم الثنائي: kitap-lar، ev-ler، okul-lar، göz-ler.
ar|بعد العدد لا تُضاف لاحقة الجمع: üç kitap (ثلاثة كتب)، iki ev (بيتان). العدد كافٍ.
ar|وتُستعمل مع «هم»: onlar öğrenci-ler (هم طلاب).
ar|الكلمات التي تدل على كتلة تبقى مفردة: su (ماء)، ekmek (خبز)، para (مال).
ex|kitaplar|كتب|books
ex|üç kitap|ثلاثة كتب|three books
ex|evler|بيوت|houses
ex|çocuklar|أطفال|children
tip|Never say üç kitaplar. Number plus plural is the first mistake Arabic speakers make.|لا تقل üç kitaplar. العدد مع الجمع أول خطأ يقع فيه الناطق بالعربية.
=== lesson
title|Numbers and prices|الأرقام والأسعار
unit|2|أساسيات الجملة|The sentence
en|0 sıfır, 1 bir, 2 iki, 3 üç, 4 dört, 5 beş, 6 altı, 7 yedi, 8 sekiz, 9 dokuz, 10 on.
en|11 to 19 are on plus the unit: on bir, on iki, on üç. Then 20 yirmi, 30 otuz, 40 kırk, 50 elli, 60 altmış, 70 yetmiş, 80 seksen, 90 doksan.
en|Hundreds and thousands: yüz, iki yüz, bin, iki bin. Prices are read as the number plus lira: on beş lira.
en|The counted noun stays singular: iki çay (two teas), beş ekmek (five loaves).
ar|صفر sıfır، واحد bir، اثنان iki، ثلاثة üç، أربعة dört، خمسة beş، ستة altı، سبعة yedi، ثمانية sekiz، تسعة dokuz، عشرة on.
ar|من ١١ إلى ١٩ هي on مع الآحاد: on bir، on iki، on üç. ثم yirmi عشرون، otuz ثلاثون، kırk أربعون، elli خمسون، altmış ستون، yetmiş سبعون، seksen ثمانون، doksan تسعون.
ar|المئات والآلاف: yüz مئة، iki yüz مئتان، bin ألف، iki bin ألفان. والأسعار تُقرأ بالعدد مع lira: on beş lira.
ar|الاسم المعدود يبقى مفرداً: iki çay (شايان)، beş ekmek (خمسة أرغفة).
ex|beş lira|خمس ليرات|five lira
ex|on iki|اثنا عشر|twelve
ex|yirmi üç|ثلاثة وعشرون|twenty-three
ex|kaç para?|كم الثمن؟|how much?
tip|Turkish writes 1.500,50 for one thousand five hundred and a half: a dot for thousands, a comma for decimals.|التركية تكتب 1.500,50 لألف وخمسمئة ونصف: نقطة للآلاف وفاصلة للكسور.
=== lesson
title|Questions: mı and question words|الأسئلة
unit|2|أساسيات الجملة|The sentence
en|A yes-or-no question adds the particle mı, mi, mu or mü after the word you ask about, as a separate word: Geliyor musun? (Are you coming?)
en|The particle copies the last vowel of the word before it: mı (a, ı), mi (e, i), mu (o, u), mü (ö, ü).
en|Question words: ne (what), kim (who), nerede (where), nereye (where to), nereden (where from), ne zaman (when), nasıl (how), neden (why), kaç (how many).
en|With a question word the particle is not used: Ne yapıyorsun? (What are you doing?)
ar|السؤال بنعم أو لا يضيف أداة mı أو mi أو mu أو mü بعد الكلمة المسؤول عنها، كلمة منفصلة: Geliyor musun? (هل أنت قادم؟)
ar|الأداة تقلّد آخر حركة في الكلمة قبلها: mı بعد a وı، mi بعد e وi، mu بعد o وu، mü بعد ö وü.
ar|أدوات السؤال: ne ماذا، kim من، nerede أين، nereye إلى أين، nereden من أين، ne zaman متى، nasıl كيف، neden لماذا، kaç كم.
ar|مع أداة السؤال لا تُستخدم الأداة mı: Ne yapıyorsun? (ماذا تفعل؟)
ex|Geliyor musun?|هل أنت قادم؟|Are you coming?
ex|Ne yapıyorsun?|ماذا تفعل؟|What are you doing?
ex|Nerede?|أين؟|Where?
ex|Kaç yaşındasın?|كم عمرك؟|How old are you?
tip|mı is a separate word: geliyor musun, never geliyormusun.|أداة mı كلمة منفصلة: geliyor musun ولا تُكتب geliyormusun.
=== lesson
title|var and yok|يوجد ولا يوجد
unit|2|أساسيات الجملة|The sentence
en|var means there is or "have"; yok means there is not or "do not have". Together with a noun they make a whole sentence: Su var mı? (Is there water?)
en|"I have" is the owned thing with a possessive ending plus var: kitabım var (I have a book).
en|The negative of var is yok, never "var değil".
en|In the past: vardı (there was), yoktu (there was not).
ar|var تعني «يوجد» أو «عند»، وyok تعني «لا يوجد». مع اسم تصنعان جملة كاملة: Su var mı? (هل يوجد ماء؟)
ar|«عندي» هي الشيء المملوك مع لاحقة الملكية ثم var: kitabım var (عندي كتاب).
ar|نفي var هو yok، ولا يقال «var değil».
ar|في الماضي: vardı (كان يوجد)، yoktu (لم يكن يوجد).
ex|Su var mı?|هل يوجد ماء؟|Is there water?
ex|Kitabım var.|عندي كتاب.|I have a book.
ex|Param yok.|ليس عندي مال.|I have no money.
ex|Ekmek yok.|لا يوجد خبز.|There is no bread.
tip|Arabic "with me" is not used: say kitabım var, not "benimle kitap var".|لا تُستعمل «معي» العربية: قل kitabım var لا «benimle kitap var».
=== lesson
title|The object ending -ı|لاحقة المفعول
unit|3|الحالات|Cases
en|When the object is definite (the book, my book, that book), it takes -ı, -i, -u or -ü: Kitabı okudum (I read the book).
en|The vowel follows four-way harmony, and after a vowel the ending takes a y: masayı (the table), köpeği (the dog).
en|An indefinite object takes no ending: Kitap okudum (I read a book).
en|The softening from the sounds lesson applies here: kitap -> kitabı, ağaç -> ağacı, çocuk -> çocuğu.
ar|إذا كان المفعول معرّفاً (الكتاب، كتابي، ذلك الكتاب) أخذ -ı أو -i أو -u أو -ü: Kitabı okudum (قرأت الكتاب).
ar|الحركة بحسب التناغم الرباعي، وبعد حركة تُضاف y: masayı (الطاولة)، köpeği (الكلب).
ar|المفعول غير المعرّف لا يأخذ لاحقة: Kitap okudum (قرأت كتاباً).
ar|تليين الحروف من درس الأصوات يعمل هنا: kitap : kitabı، ağaç : ağacı، çocuk : çocuğu.
tb|-ı / -i / -u / -ü|definite object|kitabı, evi, okulu, gözü
tb|-yı / -yi / -yu / -yü|after a vowel|masayı, kapıyı
ex|Kitabı okudum.|قرأت الكتاب.|I read the book.
ex|Çayı içtim.|شربت الشاي.|I drank the tea.
ex|Elmayı yedim.|أكلت التفاحة.|I ate the apple.
ex|Kitap okudum.|قرأت كتاباً.|I read a book.
tip|"I read a book" is Kitap okudum; "I read the book" is Kitabı okudum. The ending carries the "the".|«قرأت كتاباً» هي Kitap okudum، و«قرأت الكتاب» هي Kitabı okudum. اللاحقة تحمل معنى «ال».
=== lesson
title|-a / -e: to, towards|إلى
unit|3|الحالات|Cases
en|The dative -a or -e marks the goal: to, into, towards. Eve gidiyorum (I am going home), okula gidiyorum (I am going to school).
en|Two-way harmony decides: a, ı, o, u take a; e, i, ö, ü take e. After a vowel add y: İstanbul'a, masaya.
en|Some verbs always take it: gitmek, gelmek, bakmak, başlamak.
en|Names take an apostrophe: Ankara'ya, Ali'ye.
ar|لاحقة الاتجاه -a أو -e تدل على الغاية: إلى، نحو. Eve gidiyorum (أذهب إلى البيت)، okula gidiyorum (أذهب إلى المدرسة).
ar|التناغم الثنائي يحكم: a وı وo وu تأخذ a، وe وi وö وü تأخذ e. وبعد حركة تُضاف y: İstanbul'a، masaya.
ar|بعض الأفعال تأخذها دائماً: gitmek وgelmek وbakmak وbaşlamak.
ar|الأسماء تأخذ فاصلة عليا: Ankara'ya، Ali'ye.
tb|-a|-e|okula, eve
tb|-ya|-ye|after a vowel: masaya, İstanbul'a
ex|Eve gidiyorum.|أذهب إلى البيت.|I am going home.
ex|Okula gidiyorum.|أذهب إلى المدرسة.|I am going to school.
ex|Sana söylüyorum.|أقول لك.|I am telling you.
ex|Ali'ye verdim.|أعطيت علياً.|I gave it to Ali.
tip|Eve is "to the house", evde is "in the house", evden is "from the house". One letter changes the direction.|Eve «إلى البيت»، وevde «في البيت»، وevden «من البيت». حرف واحد يغيّر الاتجاه.
=== lesson
title|-da / -de: in, at, on|في
unit|3|الحالات|Cases
en|The locative -da or -de means in, at or on: evde (at home), okulda (at school), masada (on the table).
en|It becomes -ta or -te after p, ç, t, k, f, h, s, ş: kitapta, ağaçta, sokakta.
en|With names the harmony follows the last vowel of the name: Ankara'da, İstanbul'da, İzmir'de.
en|Time expressions use it too: saat üçte (at three o'clock), ayda bir (once a month).
ar|لاحقة المكان -da أو -de تعني «في» أو «على»: evde (في البيت)، okulda (في المدرسة)، masada (على الطاولة).
ar|تصير -ta أو -te بعد p وç وt وk وf وh وs وş: kitapta، ağaçta، sokakta.
ar|مع الأسماء يتبع التناغم آخر حركة في الاسم: Ankara'da، İstanbul'da، İzmir'de.
ar|تُستعمل في الزمن أيضاً: saat üçte (الساعة الثالثة)، ayda bir (مرة في الشهر).
tb|-da|-de|evde, okulda
tb|-ta|-te|after a hard consonant: kitapta, sokakta
ex|Evdeyim.|أنا في البيت.|I am at home.
ex|Kitapta yazıyor.|مكتوب في الكتاب.|It is written in the book.
ex|Saat üçte.|الساعة الثالثة.|At three o'clock.
ex|İstanbul'da yaşıyorum.|أعيش في إسطنبول.|I live in Istanbul.
tip|İstanbul'da, not İstanbul'de: the vowel follows the last vowel of the name.|İstanbul'da لا İstanbul'de: الحركة تتبع آخر حركة في الاسم.
=== lesson
title|-dan / -den: from|من
unit|3|الحالات|Cases
en|The ablative -dan or -den means from, out of or through: evden (from home), okuldan (from school).
en|After a hard consonant it is -tan or -ten: kitaptan, ağaçtan.
en|It also marks the material and the cause: tahtadan (made of wood), yorgunluktan (from tiredness).
en|With önce and sonra it builds "before" and "after": yemekten sonra (after the meal), toplantıdan önce (before the meeting).
ar|لاحقة الابتداء -dan أو -den تعني «من» أو «من خلال»: evden (من البيت)، okuldan (من المدرسة).
ar|بعد حرف شديد تصير -tan أو -ten: kitaptan، ağaçtan.
ar|تدل أيضاً على المادة والسبب: tahtadan (من الخشب)، yorgunluktan (من التعب).
ar|مع önce وsonra تصنع «قبل» و«بعد»: yemekten sonra (بعد الطعام)، toplantıdan önce (قبل الاجتماع).
tb|-dan|-den|evden, okuldan
tb|-tan|-ten|after a hard consonant: kitaptan
ex|Evden geliyorum.|آتي من البيت.|I am coming from home.
ex|Yemekten sonra.|بعد الطعام.|After the meal.
ex|Tahtadan.|من الخشب.|Made of wood.
ex|Senden haber bekliyorum.|أنتظر خبراً منك.|I am waiting to hear from you.
tip|-dan önce and -dan sonra are the everyday way to say before and after.|‎-dan önce و-dan sonra هما الطريقة اليومية لقوl «قبل» و«بعد».
=== lesson
title|Possession: my, your, his|الملكية
unit|3|الحالات|Cases
en|Possession is an ending on the thing owned: kitab-ım (my book), kitab-ın (your book), kitab-ı (his or her book).
en|The full set: -ım, -ın, -ı, -ımız, -ınız, -ları, each in four vowel forms.
en|Words ending in a vowel take -m, -n and -sı: araba-m (my car), araba-n, araba-sı.
en|The buffer -s- appears only in the third person: araba-s-ı, kapı-s-ı, göz-ü.
ar|الملكية لاحقة على الشيء المملوك: kitab-ım (كتابي)، kitab-ın (كتابك)، kitab-ı (كتابه أو كتابها).
ar|المجموعة الكاملة: -ım و-ın و-ı و-ımız و-ınız و-ları، وكل واحدة بأربع صور حركية.
ar|الكلمات المنتهية بحركة تأخذ -m و-n و-sı: araba-m (سيارتي)، araba-n، araba-sı.
ar|حرف الـs الواصل يظهر في الغائب فقط: araba-s-ı، kapı-s-ı، göz-ü.
tb|benim|-ım / -im / -um / -üm|my
tb|senin|-ın / -in / -un / -ün|your
tb|onun|-ı / -i / -u / -ü / -sı|his, her
tb|bizim|-ımız / -imiz|our
tb|sizin|-ınız / -iniz|your (plural)
tb|onların|-ları / -leri|their
ex|Kitabım.|كتابي.|My book.
ex|Araban nerede?|أين سيارتك؟|Where is your car?
ex|Gözlerim.|عيوني.|My eyes.
ex|Adınız ne?|ما اسمكم؟|What is your name?
tip|Turkish marks the owner on both words: Ali-nin kitab-ı, with an ending on the name and on the thing owned.|العربية تقول «كتابي» بلاحقة واحدة. التركية تضيف المالك أيضاً: Ali-nin kitab-ı، لاحقة على الكلمتين.
=== lesson
title|Whose? The genitive -ın|الإضافة
unit|3|الحالات|Cases
en|The genitive -ın, -in, -un or -ün marks the owner: Ali'nin (Ali's), annenin (mother's), okulun (of the school).
en|Words ending in a vowel take -nın: arabanın (of the car), kapının (of the door).
en|The owner and the owned thing both take an ending, which is the compound: evin kapısı (the door of the house).
en|A chain can be long: Türkiye'nin en büyük şehrinin adı (the name of Turkey's biggest city).
ar|لاحقة الإضافة -ın أو -in أو -un أو -ün تدل على المالك: Ali'nin (لعلي)، annenin (للأم)، okulun (للمدرسة).
ar|الكلمات المنتهية بحركة تأخذ -nın: arabanın (للسيارة)، kapının (للباب).
ar|المالك والمملوك يأخذان لاحقة معاً، وهذا هو التركيب الإضافي: evin kapısı (باب البيت).
ar|السلسلة قد تطول: Türkiye'nin en büyük şehrinin adı (اسم أكبر مدينة في تركيا).
ex|Evin kapısı.|باب البيت.|The door of the house.
ex|Annemin adı Fatma.|اسم أمي فاطمة.|My mother's name is Fatma.
ex|Okulun bahçesi.|حديقة المدرسة.|The school's garden.
ex|Türkiye'nin başkenti Ankara.|عاصمة تركيا أنقرة.|The capital of Turkey is Ankara.
tip|Read a compound from the last word back: evin kapısı is "the door (kapısı) of the house (evin)".|اقرأ التركيب من آخر كلمة إلى أولها: evin kapısı هي «الباب (kapısı) تبع البيت (evin)».
=== lesson
title|Present continuous -yor|المضارع المستمر
unit|4|الأفعال|Verbs
en|The present continuous is stem + (ı/i/u/ü) + yor + personal ending: gel-iyor-um (I am coming), bak-ıyor-um (I am looking).
en|If the stem ends in a vowel, that vowel is dropped before -yor: oku -> okuyorum, bekle -> bekliyorum, başla -> başlıyorum.
en|Endings: -um, -sun, —, -uz, -sunuz, -lar. geliyorum, geliyorsun, geliyor, geliyoruz, geliyorsunuz, geliyorlar.
en|A few stems soften before the ending: git -> gidiyorum, et -> ediyorum, tat -> tadıyorum.
ar|المضارع المستمر هو الجذر زائد (ı/i/u/ü) زائد yor زائد لاحقة الشخص: gel-iyor-um (أنا قادم)، bak-ıyor-um (أنا أنظر).
ar|إذا انتهى الجذر بحركة تُحذف قبل yor: oku : okuyorum، bekle : bekliyorum، başla : başlıyorum.
ar|اللواحق: -um، -sun، —، -uz، -sunuz، -lar: geliyorum، geliyorsun، geliyor، geliyoruz، geliyorsunuz، geliyorlar.
ar|قليل من الجذور تلين قبل اللاحقة: git : gidiyorum، et : ediyorum، tat : tadıyorum.
tb|ben|geliyorum|I am coming
tb|sen|geliyorsun|you are coming
tb|o|geliyor|he, she, it is coming
tb|biz|geliyoruz|we are coming
tb|siz|geliyorsunuz|you are coming (plural)
tb|onlar|geliyorlar|they are coming
ex|Geliyorum.|أنا قادم.|I am coming.
ex|Kitap okuyorum.|أقرأ كتاباً.|I am reading a book.
ex|Ne yapıyorsun?|ماذا تفعل؟|What are you doing?
ex|Çalışıyoruz.|نحن نعمل.|We are working.
tip|yor never changes. The harmony lives in the vowel before it: geliyor, bakıyor, okuyor.|‎yor لا تتغير أبداً. التناغم في الحركة قبلها: geliyor، bakıyor، okuyor.
=== lesson
title|Negative -mıyor and questions|النفي والسؤال
unit|4|الأفعال|Verbs
en|The negative puts -mı, -mi, -mu or -mü before -yor: gel-m-iyor-um (I am not coming), oku-m-uyor-um (I am not reading).
en|The vowel of the negative follows four-way harmony and the yor stays.
en|Question: -yor mu plus the ending: Geliyor musun? (Are you coming?) Okuyor mu? (Is he reading?)
en|A negative question often sounds like an offer or surprise: Gelmiyor musun? (Aren't you coming?)
ar|النفي يضع -mı أو -mi أو -mu أو -mü قبل -yor: gel-m-iyor-um (لا آتي)، oku-m-uyor-um (لا أقرأ).
ar|حركة النفي تتبع التناغم الرباعي وyor تبقى.
ar|السؤال: -yor mu مع اللاحقة: Geliyor musun? (هل أنت قادم؟) Okuyor mu? (هل يقرأ؟)
ar|السؤال المنفي يفيد العرض أو التعجب غالباً: Gelmiyor musun? (ألا تأتي؟)
ex|Gelmiyorum.|أنا لا آتي.|I am not coming.
ex|Anlamıyorum.|لا أفهم.|I do not understand.
ex|Geliyor musun?|هل أنت قادم؟|Are you coming?
ex|Bilmiyorum.|لا أعرف.|I do not know.
tip|Learn anlamıyorum and bilmiyorum first: they are the two sentences a beginner needs most.|تعلّم anlamıyorum وbilmiyorum أولاً: هما الجملتان الأكثر حاجة للمبتدئ.
=== lesson
title|Imperative and polite requests|الأمر والطلب
unit|4|الأفعال|Verbs
en|The plain imperative is the bare stem: gel! (come), bak! (look), oku! (read).
en|Polite or plural adds -in, -ın, -un or -ün: gelin, bakın, okuyun. To one stranger use the plural: Lütfen oturun (please sit down).
en|Negative: -me or -ma: gelme (do not come), bakmayın (do not look).
en|Soften a request with lütfen, or with -abilir misiniz: Bir çay alabilir miyim? (May I have a tea?)
ar|الأمر المباشر هو جذر الفعل: gel! (تعال)، bak! (انظر)، oku! (اقرأ).
ar|صيغة التأدب أو الجمع تضيف -in أو -ın أو -un أو -ün: gelin، bakın، okuyun. وللغريب استخدم الجمع: Lütfen oturun (اجلس من فضلك).
ar|النفي: -me أو -ma: gelme (لا تأتِ)، bakmayın (لا تنظروا).
ar|لطّف الطلب بـlütfen أو بـ-abilir misiniz: Bir çay alabilir miyim? (هل يمكنني الحصول على شاي؟)
ex|Gel!|تعال!|Come!
ex|Lütfen oturun.|اجلسوا من فضلكم.|Please sit down.
ex|Bakın!|انظروا!|Look!
ex|Bir çay alabilir miyim?|هل يمكنني الحصول على شاي؟|May I have a tea?
tip|To a shopkeeper or a stranger always use the plural: verin, buyurun, oturun. The singular sounds like an order.|مع البائع أو الغريب استخدم الجمع دائماً: verin، buyurun، oturun. المفرد يبدو أمراً.
=== lesson
title|I want: -mek istiyorum|أريد
unit|4|الأفعال|Verbs
en|To say what you want, put the infinitive before istiyorum: gitmek istiyorum (I want to go), çay içmek istiyorum (I want to drink tea).
en|The infinitive is the dictionary form: -mek or -mak, chosen by two-way harmony.
en|The person is on istiyorum: istiyorsun, istiyor, istiyoruz, istiyorsunuz, istiyorlar.
en|For a thing, put the object directly: çay istiyorum (I want tea).
ar|لتقول ما تريده، ضع المصدر قبل istiyorum: gitmek istiyorum (أريد أن أذهب)، çay içmek istiyorum (أريد أن أشرب شاياً).
ar|المصدر هو صيغة القاموس: -mek أو -mak بحسب التناغم الثنائي.
ar|الضمير على istiyorum: istiyorsun، istiyor، istiyoruz، istiyorsunuz، istiyorlar.
ar|وللشيء ضع المفعول مباشرة: çay istiyorum (أريد شاياً).
ex|Gitmek istiyorum.|أريد أن أذهب.|I want to go.
ex|Çay içmek istiyorum.|أريد أن أشرب شاياً.|I want to drink tea.
ex|Ne istiyorsun?|ماذا تريد؟|What do you want?
ex|Türkçe öğrenmek istiyorum.|أريد أن أتعلم التركية.|I want to learn Turkish.
tip|The infinitive comes first: gitmek istiyorum, never istiyorum gitmek.|المصدر يأتي أولاً: gitmek istiyorum لا istiyorum gitmek.
=== lesson
title|I can: -abil / -ebil|أستطيع
unit|4|الأفعال|Verbs
en|Ability adds -abil or -ebil between the stem and the aorist ending -ir: gel-ebil-ir-im (I can come), oku-y-abil-ir-im (I can read).
en|The full forms: gelebilirim, gelebilirsin, gelebilir, gelebiliriz, gelebilirsiniz, gelebilirler.
en|Negative: -ama or -eme: gelemem (I cannot come), yapamam (I cannot do it), gidemem (I cannot go).
en|Ask permission with -abilir miyim: Girebilir miyim? (May I come in?)
ar|القدرة تضيف -abil أو -ebil بين الجذر ولاحقة المضارع الاعتيادي -ir: gel-ebil-ir-im (أستطيع المجيء)، oku-y-abil-ir-im (أستطيع القراءة).
ar|الصيغ الكاملة: gelebilirim، gelebilirsin، gelebilir، gelebiliriz، gelebilirsiniz، gelebilirler.
ar|النفي: -ama أو -eme: gelemem (لا أستطيع المجيء)، yapamam (لا أستطيع)، gidemem (لا أستطيع الذهاب).
ar|اطلب الإذن بـ-abilir miyim: Girebilir miyim? (هل يمكنني الدخول؟)
ex|Gelebilirim.|أستطيع المجيء.|I can come.
ex|Yapabilirsin.|تستطيع أن تفعل.|You can do it.
ex|Gelemem.|لا أستطيع المجيء.|I cannot come.
ex|Girebilir miyim?|هل يمكنني الدخول؟|May I come in?
tip|gelemem is one word for "I cannot come", and its vowels follow the stem: yapamam, gidemem, okuyamam.|‎gelemem كلمة واحدة لـ«لا أستطيع المجيء»، وحركاتها تتبع الجذر: yapamam، gidemem، okuyamam.
=== lesson
title|Past tense -dı|الماضي
unit|4|الأفعال|Verbs
en|The definite past adds -dı, -di, -du or -dü plus the personal ending: gel-dim (I came), oku-dum (I read), bak-tım (I looked).
en|After p, ç, t, k, f, h, s, ş the d becomes t: geldim but gittim, baktım.
en|Endings: -m, -n, —, -k, -nız, -lar: geldim, geldin, geldi, geldik, geldiniz, geldiler.
en|Negative: -me or -ma plus dı: gelmedim (I did not come), anlamadım (I did not understand).
ar|الماضي المحدد يضيف -dı أو -di أو -du أو -dü مع لاحقة الضمير: gel-dim (جئت)، oku-dum (قرأت)، bak-tım (نظرت).
ar|بعد p وç وt وk وf وh وs وş تصير d إلى t: geldim لكن gittim وbaktım.
ar|اللواحق: -m، -n، —، -k، -nız، -lar: geldim، geldin، geldi، geldik، geldiniz، geldiler.
ar|النفي: -me أو -ma مع dı: gelmedim (لم آتِ)، anlamadım (لم أفهم).
ex|Dün geldim.|جئت أمس.|I came yesterday.
ex|Ne yaptın?|ماذا فعلت؟|What did you do?
ex|Anlamadım.|لم أفهم.|I did not understand.
ex|Gittiler.|ذهبوا.|They went.
tip|Learn anlamadım early: it is the most useful sentence in a first conversation.|تعلّم anlamadım مبكراً: هي أنفع جملة في أول محادثة.
=== lesson
title|Future -acak|المستقبل
unit|4|الأفعال|Verbs
en|The future adds -acak or -ecek: gel-eceğ-im (I will come), oku-y-acağ-ım (I will read).
en|Before a vowel the k becomes ğ: geleceğim, okuyacağım, yapacaksın.
en|Endings: -ım, -sın, —, -ız, -sınız, -lar: geleceğim, geleceksin, gelecek, geleceğiz, geleceksiniz, gelecekler.
en|Negative: -ma or -me: gelmeyeceğim (I will not come).
ar|المستقبل يضيف -acak أو -ecek: gel-eceğ-im (سآتي)، oku-y-acağ-ım (سأقرأ).
ar|قبل الحركة تصير k إلى ğ: geleceğim، okuyacağım، yapacaksın.
ar|اللواحق: -ım، -sın، —، -ız، -sınız، -lar: geleceğim، geleceksin، gelecek، geleceğiz، geleceksiniz، gelecekler.
ar|النفي: -ma أو -me: gelmeyeceğim (لن آتي).
ex|Yarın geleceğim.|سآتي غداً.|I will come tomorrow.
ex|Ne yapacaksın?|ماذا ستفعل؟|What will you do?
ex|Görüşürüz.|نتلاقى.|See you.
ex|Yarın çalışacağım.|سأعمل غداً.|I will work tomorrow.
tip|The k only becomes ğ before a vowel: gelecek (he will come) keeps the k.|تصير k إلى ğ قبل الحركة فقط: gelecek (سيأتي) تحتفظ بالـk.
=== lesson
title|Connecting ideas|ربط الأفكار
unit|4|الأفعال|Verbs
en|The connectors you need first: ve (and), ama (but), çünkü (because), sonra (then), ondan sonra (after that), bu yüzden (therefore).
en|Two verbs can share a subject with -ip on the first: gidip alıyorum (I go and buy it).
en|Turkish puts the reason before the result: Hastayım, bu yüzden gelmiyorum (I am sick, therefore I am not coming).
en|For a beginner, ve, ama and çünkü cover most sentences you will need.
ar|أدوات الربط الأولى: ve (و)، ama (لكن)، çünkü (لأن)، sonra (ثم)، ondan sonra (بعد ذلك)، bu yüzden (لهذا).
ar|يمكن أن يشترك فعلان في فاعل واحد بإضافة -ip إلى الأول: gidip alıyorum (أذهب فأشتري).
ar|التركية تضع السبب قبل النتيجة: Hastayım, bu yüzden gelmiyorum (أنا مريض، لهذا لا آتي).
ar|للمبتدئ تكفي ve وama وçünkü في معظم الجمل.
ex|Çay ve kahve.|شاي وقهوة.|Tea and coffee.
ex|Geliyorum ama geç kalacağım.|آتي لكنني سأتأخر.|I am coming but I will be late.
ex|Çünkü hastayım.|لأنني مريض.|Because I am sick.
ex|Sonra gidiyoruz.|ثم نذهب.|Then we go.
tip|Turkish puts the verb last. Keep the reason before the result and the sentence stays simple.|التركية تضع الفعل آخراً. اجعل السبب قبل النتيجة تبقَ الجملة بسيطة.
''');

final a1Dialogs = parseDialogs('''
=== dialog
title|Meeting someone|لقاء شخص
note|The answer to hoş geldiniz is hoş bulduk. Use siz with strangers and -in forms until they invite you to use sen.|جواب hoş geldiniz هو hoş bulduk. استخدم siz مع الغرباء وصيغ -in حتى يدعوك إلى sen.
ln|Merhaba, hoş geldiniz!|مرحباً، أهلاً بك!|Hello, welcome!
ln|Hoş bulduk. Ben Ahmet.|أهلاً بك. أنا أحمد.|Thanks. I am Ahmet.
ln|Memnun oldum. Benim adım Zeynep.|تشرفت. اسمي زينب.|Nice to meet you. My name is Zeynep.
ln|Ben de memnun oldum. Nasılsınız?|وأنا تشرفت. كيف حالكم؟|Nice to meet you too. How are you?
ln|İyiyim, teşekkür ederim. Siz nasılsınız?|بخير، شكراً. وكيف حالكم؟|I am fine, thank you. And you?
ln|Ben de iyiyim. Türkçe öğreniyorum.|وأنا بخير. أتعلم التركية.|I am fine too. I am learning Turkish.
ln|Çok güzel! Yavaş konuşabilir misiniz?|جميل جداً! هل يمكنكم الكلام ببطء؟|Very good! Can you speak slowly?
=== dialog
title|At a café|في المقهى
note|Ordering is one word plus the number: bir çay, iki kahve. Add lütfen to be polite.|الطلب كلمة مع العدد: bir çay، iki kahve. أضف lütfen للتأدب.
ln|Buyurun, ne alırsınız?|تفضل، ماذا تأخذ؟|Welcome, what will you have?
ln|Bir çay alabilir miyim?|هل يمكنني الحصول على شاي؟|May I have a tea?
ln|Tabii. Şekerli mi, sade mi?|طبعاً. بسكر أم بدون؟|Of course. With sugar or plain?
ln|Sade lütfen. Bir de su.|بدون سكر من فضلك. وماء أيضاً.|Plain, please. And a water too.
ln|Başka bir şey?|شيء آخر؟|Anything else?
ln|Hayır, teşekkürler. Hesap ne kadar?|لا، شكراً. كم الحساب؟|No, thank you. How much is the bill?
ln|Yirmi beş lira.|خمس وعشرون ليرة.|Twenty-five lira.
=== dialog
title|Asking the way|السؤال عن الطريق
note|nereye is "where to", nerede is "where". Add -e/-a to the place you are going.|‎nereye تعني «إلى أين» وnerede «أين». أضف -e/-a إلى المكان الذي تقصده.
ln|Affedersiniz, otobüs durağı nerede?|عذراً، أين موقف الباص؟|Excuse me, where is the bus stop?
ln|Düz gidin, sonra sağa dönün.|امشِ مستقيماً ثم انعطف يميناً.|Go straight, then turn right.
ln|Çok uzak mı?|هل هو بعيد جداً؟|Is it very far?
ln|Hayır, beş dakika yürüyüş.|لا، خمس دقائق سيراً.|No, a five-minute walk.
ln|Sağda mı, solda mı?|على اليمين أم على اليسار؟|On the right or on the left?
ln|Sağda, eczanenin yanında.|على اليمين، بجانب الصيدلية.|On the right, next to the pharmacy.
ln|Teşekkür ederim!|شكراً لك!|Thank you!
=== dialog
title|At the shop|في الدكان
note|kaç lira? asks the price; kaç tane? asks how many pieces.|‎kaç lira؟ تسأل عن السعر، وkaç tane؟ عن عدد القطع.
ln|Günaydın, size nasıl yardımcı olabilirim?|صباح الخير، كيف يمكنني مساعدتك؟|Good morning, how can I help you?
ln|Bu elma kaç lira?|كم سعر هذا التفاح؟|How much are these apples?
ln|Kilosu on lira.|الكيلو بعشر ليرات.|Ten lira a kilo.
ln|İki kilo alabilir miyim?|هل يمكنني أخذ كيلوين؟|May I have two kilos?
ln|Tabii. Başka bir şey?|طبعاً. شيء آخر؟|Of course. Anything else?
ln|Bir kilo domates de.|وكيلو طماطم أيضاً.|A kilo of tomatoes too.
ln|Toplam otuz lira.|المجموع ثلاثون ليرة.|Thirty lira in total.
=== dialog
title|On the phone|في الهاتف
note|Alo is how every phone call starts in Turkish.|‎Alo هي بداية كل مكالمة في التركية.
ln|Alo?|آلو؟|Hello?
ln|Alo, merhaba. Ali orada mı?|آلو، مرحباً. هل علي موجود؟|Hello. Is Ali there?
ln|O şu anda yok. Kim arıyor?|هو غير موجود الآن. من المتكلم؟|He is not here right now. Who is calling?
ln|Ben Ahmet. Ne zaman gelir?|أنا أحمد. متى يعود؟|This is Ahmet. When will he be back?
ln|Bir saat sonra. Mesaj bırakmak ister misiniz?|بعد ساعة. هل تريد ترك رسالة؟|In an hour. Would you like to leave a message?
ln|Hayır, teşekkürler. Sonra ararım.|لا، شكراً. سأتصل لاحقاً.|No, thank you. I will call later.
=== dialog
title|At home|في البيت
note|Turkish says "there is tea" with var: çay var. There is no word for "we have" as a verb.|التركية تقول «يوجد شاي» بـvar: çay var. ولا فعل لـ«لدينا».
ln|Hoş geldin! Nasılsın?|أهلاً بك! كيف حالك؟|Welcome! How are you?
ln|İyiyim. Çok yorgunum.|بخير. أنا متعب جداً.|I am fine. I am very tired.
ln|Otur, çay var.|اجلس، يوجد شاي.|Sit down, there is tea.
ln|Teşekkür ederim. Bugün çok çalıştım.|شكراً. عملت كثيراً اليوم.|Thank you. I worked a lot today.
ln|Çocuklar nerede?|أين الأطفال؟|Where are the children?
ln|Okulda. Beşte gelecekler.|في المدرسة. سيأتون في الخامسة.|At school. They will come at five.
ln|Tamam, yemek hazırlayacağım.|حسناً، سأحضّر الطعام.|Okay, I will prepare the food.
=== dialog
title|At the class|في الصف
note|Öğretmen is the teacher; use siz with a teacher unless they say sen.|‎Öğretmen هو المعلم؛ استخدم siz مع المعلم إلا إذا طلب غير ذلك.
ln|Günaydın arkadaşlar!|صباح الخير يا أصدقاء!|Good morning, friends!
ln|Günaydın öğretmenim!|صباح الخير يا معلمي!|Good morning, teacher!
ln|Bugün hangi konu var?|ما موضوع اليوم؟|What is today's topic?
ln|Bugün fiiller var. Hazır mısınız?|اليوم الأفعال. هل أنتم مستعدون؟|Today it is verbs. Are you ready?
ln|Biraz zor, ama deneyeceğim.|صعب قليلاً، لكنني سأحاول.|A little hard, but I will try.
ln|Anlamadığınız zaman sorun, lütfen.|اسألوا عندما لا تفهمون، من فضلكم.|Ask when you do not understand, please.
=== dialog
title|Buying a ticket|شراء تذكرة
note|One ticket is bir bilet; two is iki bilet, with no plural ending.|تذكرة واحدة bir bilet، واثنتان iki bilet بلا لاحقة جمع.
ln|Nereye gitmek istiyorsunuz?|إلى أين تريدون الذهاب؟|Where do you want to go?
ln|Bursa'ya. İki bilet lütfen.|إلى بورصة. تذكرتان من فضلك.|To Bursa. Two tickets, please.
ln|Gidiş mi, gidiş dönüş mü?|ذهاب فقط أم ذهاب وعودة؟|One way or return?
ln|Gidiş dönüş.|ذهاب وعودة.|Return.
ln|Seksen lira. Saat kaçta?|ثمانون ليرة. في أي ساعة؟|Eighty lira. At what time?
ln|Bir sonraki otobüs ne zaman?|متى الباص التالي؟|When is the next bus?
ln|Saat üçte, peron beşten.|الساعة الثالثة، من الرصيف الخامس.|At three, from platform five.
=== dialog
title|At the pharmacy|في الصيدلية
note|Ağrı is pain, ağrı kesici is a painkiller. Reçete is a prescription.|‎Ağrı ألم، وağrı kesici مسكّن. وreçete وصفة طبية.
ln|Buyurun, ne lazım?|تفضل، ماذا تحتاج؟|Hello, what do you need?
ln|Başım ağrıyor. Ağrı kesici var mı?|رأسي يؤلمني. هل يوجد مسكّن؟|My head hurts. Do you have a painkiller?
ln|Reçeteniz var mı?|هل لديك وصفة؟|Do you have a prescription?
ln|Hayır, reçetesiz alabilir miyim?|لا، هل يمكنني أخذه بدون وصفة؟|No, can I get it without one?
ln|Evet, bu olur. Günde iki kere.|نعم، هذا مناسب. مرتين في اليوم.|Yes, this one works. Twice a day.
ln|Ne kadar?|كم الثمن؟|How much?
ln|Kırk lira. Geçmiş olsun!|أربعون ليرة. شفاك الله!|Forty lira. Get well soon!
=== dialog
title|Making plans|الاتفاق على موعد
note|The question "are you free?" is müsait misin?; "shall we meet" is buluşalım mı?|سؤال «هل أنت متفرغ؟» هو müsait misin؟، و«هل نتلاقى؟» buluşalım mı؟
ln|Yarın müsait misin?|هل أنت متفرغ غداً؟|Are you free tomorrow?
ln|Yarın çalışıyorum. Akşam olur mu?|أعمل غداً. هل يناسبك المساء؟|I am working tomorrow. Does the evening work?
ln|Olur. Saat yedide buluşalım mı?|يناسب. هل نتلاقى في السابعة؟|That works. Shall we meet at seven?
ln|Yedide biraz erken. Sekizde olur mu?|السابعة مبكرة قليلاً. هل تناسبك الثامنة؟|Seven is a bit early. Does eight work?
ln|Sekizde buluşuruz. Nerede?|نتلاقى في الثامنة. أين؟|We will meet at eight. Where?
ln|Kafede, her zamanki yerde.|في المقهى، في مكاننا المعتاد.|At the café, in our usual place.
ln|Tamam, görüşürüz!|حسناً، نتلاقى!|Okay, see you!
=== dialog
title|Saying goodbye|الوداع
note|Güle güle is said by the person staying; hoşça kal by the one leaving. Güle güle also means "enjoy it" for a purchase.|‎Güle güle يقولها الباقي، وhoşça kal يقوله المسافر. وتُقال güle güle أيضاً لمن اشترى شيئاً بمعنى «استمتع به».
ln|Ben gidiyorum. Geç oldu.|أنا ذاهب. تأخر الوقت.|I am going. It got late.
ln|Tamam, güle güle!|حسناً، في أمان الله!|Okay, goodbye!
ln|Hoşça kal. Yarın görüşürüz.|وداعاً. نتلاقى غداً.|Bye. See you tomorrow.
ln|Yarın görüşürüz. Dikkatli git.|نتلاقى غداً. انتبه في طريقك.|See you tomorrow. Travel safely.
ln|Teşekkür ederim. İyi geceler!|شكراً. تصبح على خير!|Thank you. Good night!
''');

final a1Words = parseWords('''
merhaba|مرحباً|hello|greet|Merhaba, ben Ahmet.|مرحباً، أنا أحمد.
günaydın|صباح الخير|good morning|greet|Günaydın, nasılsın?|صباح الخير، كيف حالك؟
iyi akşamlar|مساء الخير|good evening|greet|İyi akşamlar, hoş geldiniz.|مساء الخير، أهلاً بكم.
iyi geceler|تصبح على خير|good night|greet|İyi geceler, yarın görüşürüz.|تصبح على خير، نلتقي غداً.
hoş geldiniz|أهلاً وسهلاً|welcome|greet|Hoş geldiniz, buyurun.|أهلاً وسهلاً، تفضلوا.
hoş bulduk|أهلاً بك (جواب الترحيب)|thanks for the welcome|greet|Hoş bulduk, teşekkür ederiz.|شكراً على الترحيب.
nasılsın|كيف حالك|how are you|greet|Nasılsın, iyi misin?|كيف حالك، هل أنت بخير؟
iyiyim|أنا بخير|I am fine|greet|İyiyim, teşekkür ederim.|أنا بخير، شكراً.
teşekkür ederim|شكراً لك|thank you|greet|Yardımınız için teşekkür ederim.|شكراً لمساعدتكم.
rica ederim|عفواً، لا شكر على واجب|you are welcome|greet|Rica ederim, ne demek.|عفواً، لا داعي للشكر.
lütfen|من فضلك|please|greet|Bir çay lütfen.|شاي من فضلك.
özür dilerim|أعتذر|I am sorry|greet|Geciktim, özür dilerim.|تأخرت، أعتذر.
affedersiniz|عذراً (للاستئذان)|excuse me|greet|Affedersiniz, bir şey sorabilir miyim?|عذراً، هل يمكنني السؤال؟
selam|سلام|hi|greet|Selam, nasıl gidiyor?|سلام، كيف الأمور؟
görüşürüz|نتلاقى|see you|greet|Yarın görüşürüz.|نتلاقى غداً.
hoşça kal|وداعاً (لمن يذهب)|goodbye (to the one leaving)|greet|Hoşça kal, dikkatli git.|وداعاً، انتبه في طريقك.
güle güle|في أمان الله (لمن يبقى)|goodbye (to the one staying)|greet|Güle güle, yine gel.|في أمان الله، تعال مرة أخرى.
memnun oldum|تشرفت بمعرفتك|nice to meet you|greet|Memnun oldum, ben Zeynep.|تشرفت، أنا زينب.
ad|اسم|name|greet|Adınız ne?|ما اسمكم؟
evet|نعم|yes|greet|Evet, doğru.|نعم، صحيح.
hayır|لا|no|greet|Hayır, teşekkürler.|لا، شكراً.
tamam|حسناً|okay|greet|Tamam, yarın görüşürüz.|حسناً، نلتقي غداً.
belki|ربما|maybe|greet|Belki yarın gelirim.|ربما آتي غداً.
tabii|طبعاً|of course|greet|Tabii, buyurun.|طبعاً، تفضل.
bir dakika|لحظة واحدة|one moment|greet|Bir dakika, hemen geliyorum.|لحظة، سآتي فوراً.
sıfır|صفر|zero|num|Sıfır derece çok soğuk.|صفر درجة بردٌ شديد.
bir|واحد|one|num|Bir çay istiyorum.|أريد شاياً واحداً.
iki|اثنان|two|num|İki bilet lütfen.|تذكرتان من فضلك.
üç|ثلاثة|three|num|Üç gün sonra geliyorum.|سآتي بعد ثلاثة أيام.
dört|أربعة|four|num|Dört kişiyiz.|نحن أربعة أشخاص.
beş|خمسة|five|num|Beş dakika bekleyin.|انتظروا خمس دقائق.
altı|ستة|six|num|Saat altıda kalkıyorum.|أستيقظ في السادسة.
yedi|سبعة|seven|num|Yedi gün tatil var.|هناك سبعة أيام عطلة.
sekiz|ثمانية|eight|num|Sekizde başlıyoruz.|نبدأ في الثامنة.
dokuz|تسعة|nine|num|Dokuz lira kaldı.|بقي تسع ليرات.
on|عشرة|ten|num|On dakika yürüyorum.|أمشي عشر دقائق.
on bir|أحد عشر|eleven|num|On birde buluşalım.|نتلاقى في الحادية عشرة.
yirmi|عشرون|twenty|num|Yirmi lira yeter.|عشرون ليرة تكفي.
otuz|ثلاثون|thirty|num|Otuz yaşındayım.|عمري ثلاثون.
kırk|أربعون|forty|num|Kırk dakika sürdü.|استغرق أربعين دقيقة.
elli|خمسون|fifty|num|Elli lira ödedim.|دفعت خمسين ليرة.
yüz|مئة|hundred|num|Yüz kişi geldi.|جاء مئة شخص.
bin|ألف|thousand|num|Bin lira çok para.|ألف ليرة مال كثير.
milyon|مليون|million|num|Bir milyon insan yaşıyor.|مليون إنسان يعيشون هنا.
kaç|كم|how many|num|Kaç kardeşin var?|كم أخاً لديك؟
ilk|الأول|first|num|İlk ders kolay.|الدرس الأول سهل.
son|الأخير|last|num|Son otobüs saat onda.|آخر باص في العاشرة.
yarım|نصف|half|num|Yarım ekmek lütfen.|نصف رغيف من فضلك.
çeyrek|ربع|quarter|num|Çeyrek saat bekledim.|انتظرت ربع ساعة.
anne|أم|mother|fam|Annem çok iyi yemek yapar.|أمي تطبخ جيداً جداً.
baba|أب|father|fam|Babam öğretmen.|أبي معلم.
kardeş|أخ أو أخت|sibling|fam|İki kardeşim var.|لدي أخوان.
abi|أخ أكبر|older brother|fam|Abim İstanbul'da yaşıyor.|أخي الأكبر يعيش في إسطنبول.
abla|أخت أكبر|older sister|fam|Ablam doktor.|أختي الكبرى طبيبة.
oğul|ابن|son|fam|Oğlum okula gidiyor.|ابني يذهب إلى المدرسة.
kız|بنت، ابنة|girl, daughter|fam|Kızım çok akıllı.|ابنتي ذكية جداً.
çocuk|طفل|child|fam|Çocuklar bahçede oynuyor.|الأطفال يلعبون في الحديقة.
eş|زوج أو زوجة|spouse|fam|Eşim evde.|زوجتي في البيت.
dede|جد|grandfather|fam|Dedem köyde yaşıyor.|جدي يعيش في القرية.
nine|جدة|grandmother|fam|Ninemin adı Ayşe.|اسم جدتي عائشة.
torun|حفيد|grandchild|fam|Torunlarım çok tatlı.|أحفادي لطفاء جداً.
amca|عم|paternal uncle|fam|Amcam Ankara'da.|عمي في أنقرة.
hala|عمة|paternal aunt|fam|Halam bize geliyor.|عمتي تأتي إلينا.
dayı|خال|maternal uncle|fam|Dayım çiftçi.|خالي مزارع.
teyze|خالة|maternal aunt|fam|Teyzem çok konuşur.|خالتي تتكلم كثيراً.
yeğen|ابن الأخ أو الأخت|nephew, niece|fam|Yeğenim beş yaşında.|ابن أخي عمره خمس سنوات.
aile|عائلة|family|fam|Ailem kalabalık.|عائلتي كبيرة.
evli|متزوج|married|fam|Evli misiniz?|هل أنتم متزوجون؟
bekâr|أعزب|single|fam|Ben bekârım.|أنا أعزب.
arkadaş|صديق|friend|fam|Arkadaşım Türkçe öğreniyor.|صديقي يتعلم التركية.
komşu|جار|neighbour|fam|Komşum çok kibar.|جاري لطيف جداً.
misafir|ضيف|guest|fam|Bugün misafirler geliyor.|اليوم يأتي الضيوف.
insan|إنسان|person, human|fam|Bu insan kim?|من هذا الشخص؟
erkek|رجل|man|fam|Erkek kardeşim askerde.|أخي في الجيش.
kadın|امرأة|woman|fam|O kadın öğretmenim.|تلك المرأة معلمتي.
su|ماء|water|food|Bir bardak su lütfen.|كوب ماء من فضلك.
ekmek|خبز|bread|food|Taze ekmek var mı?|هل يوجد خبز طازج؟
çay|شاي|tea|food|Çayı şekersiz içiyorum.|أشرب الشاي بدون سكر.
kahve|قهوة|coffee|food|Türk kahvesi çok kuvvetli.|القهوة التركية قوية جداً.
süt|حليب|milk|food|Sütü buzdolabına koy.|ضع الحليب في الثلاجة.
peynir|جبن|cheese|food|Beyaz peynir severim.|أحب الجبن الأبيض.
yumurta|بيض|egg|food|İki yumurta haşladım.|سلقت بيضتين.
et|لحم|meat|food|Et pahalı oldu.|اللحم صار غالياً.
tavuk|دجاج|chicken|food|Tavuk çorbası ister misin?|أتريد شوربة دجاج؟
balık|سمك|fish|food|Balık taze mi?|هل السمك طازج؟
pilav|أرز مطبوخ|rice pilaf|food|Pilav çok lezzetli.|الأرز لذيذ جداً.
çorba|شوربة|soup|food|Mercimek çorbası var mı?|هل توجد شوربة عدس؟
salata|سلطة|salad|food|Salata yapıyorum.|أحضّر السلطة.
meyve|فاكهة|fruit|food|Meyve yemek sağlıklı.|أكل الفاكهة صحي.
elma|تفاحة|apple|food|Bu elma çok tatlı.|هذه التفاحة حلوة جداً.
domates|طماطم|tomato|food|Domates kaç lira?|كم سعر الطماطم؟
patates|بطاطا|potato|food|Patates kızartması sever misin?|أتحب البطاطا المقلية؟
soğan|بصل|onion|food|Soğan gözlerimi ağlatıyor.|البصل يبكيني.
şeker|سكر|sugar|food|Şeker kullanmıyorum.|لا أستخدم السكر.
tuz|ملح|salt|food|Biraz tuz lazım.|نحتاج قليلاً من الملح.
yemek|طعام|food, meal|food|Yemek hazır.|الطعام جاهز.
kahvaltı|فطور|breakfast|food|Kahvaltıda peynir yerim.|آكل الجبن في الفطور.
öğle yemeği|غداء|lunch|food|Öğle yemeğinde ne var?|ماذا يوجد في الغداء؟
akşam yemeği|عشاء|dinner|food|Akşam yemeği saat sekizde.|العشاء في الثامنة.
tatlı|حلويات، حلو|dessert, sweet|food|Tatlı ister misiniz?|أتريدون حلوى؟
lokanta|مطعم|restaurant|food|Bu lokanta çok meşhur.|هذا المطعم مشهور جداً.
hesap|الحساب|bill|food|Hesabı alabilir miyim?|هل يمكنني الحصول على الحساب؟
biraz|قليل|a little|food|Biraz daha çay lütfen.|قليلاً من الشاي من فضلك.
aç|جائع|hungry|food|Çok açım.|أنا جائع جداً.
tok|شبعان|full (not hungry)|food|Teşekkürler, tokum.|شكراً، أنا شبعان.
okul|مدرسة|school|place|Okul evime yakın.|المدرسة قريبة من بيتي.
ev|بيت|house, home|place|Evim küçük ama güzel.|بيتي صغير لكنه جميل.
iş|عمل|work, job|place|İşe gidiyorum.|أذهب إلى العمل.
hastane|مستشفى|hospital|place|Hastane nerede?|أين المستشفى؟
eczane|صيدلية|pharmacy|place|Eczane açık mı?|هل الصيدلية مفتوحة؟
market|سوق|market, supermarket|place|Markete gidiyorum.|أذهب إلى السوق.
çarşı|بازار|bazaar|place|Çarşı çok kalabalık.|البازار مزدحم جداً.
cami|مسجد|mosque|place|Cami çok eski.|المسجد قديم جداً.
park|حديقة عامة|park|place|Parkta yürüyorum.|أتمشى في الحديقة.
sokak|شارع|street|place|Bu sokak çok sessiz.|هذا الشارع هادئ جداً.
şehir|مدينة|city|place|Bu şehir çok büyük.|هذه المدينة كبيرة جداً.
köy|قرية|village|place|Köyde hava temiz.|الهواء في القرية نظيف.
otel|فندق|hotel|place|Otel merkezde.|الفندق في المركز.
havaalanı|مطار|airport|place|Havaalanına gitmem lazım.|عليّ الذهاب إلى المطار.
istasyon|محطة|station|place|Tren istasyonu nerede?|أين محطة القطار؟
otobüs durağı|موقف الباص|bus stop|place|Otobüs durağı uzak mı?|هل موقف الباص بعيد؟
dükkan|دكان|shop|place|Dükkan dokuzda açılıyor.|الدكان يفتح في التاسعة.
kütüphane|مكتبة|library|place|Kütüphane sessiz.|المكتبة هادئة.
ofis|مكتب|office|place|Ofisim üçüncü katta.|مكتبي في الطابق الثالث.
oda|غرفة|room|place|Oda çok karanlık.|الغرفة مظلمة جداً.
mutfak|مطبخ|kitchen|place|Mutfakta kim var?|من في المطبخ؟
banyo|حمام|bathroom|place|Banyo temiz.|الحمام نظيف.
bahçe|حديقة|garden|place|Bahçede çiçek var.|في الحديقة زهور.
yol|طريق|road, way|place|Yol uzun.|الطريق طويل.
köprü|جسر|bridge|place|Köprüden geçiyoruz.|نعبر الجسر.
deniz|بحر|sea|place|Deniz çok güzel.|البحر جميل جداً.
dağ|جبل|mountain|place|Dağa çıkıyoruz.|نصعد الجبل.
ülke|بلد|country|place|Hangi ülkeden geliyorsunuz?|من أي بلد أنتم؟
gitmek|أن يذهب|to go|verb|Yarın İstanbul'a gidiyorum.|غداً أذهب إلى إسطنبول.
gelmek|أن يأتي|to come|verb|Misafirler saat sekizde geliyor.|الضيوف يأتون في الثامنة.
yapmak|أن يفعل|to do, to make|verb|Ne yapıyorsun?|ماذا تفعل؟
okumak|أن يقرأ|to read|verb|Her akşam kitap okuyorum.|أقرأ كتاباً كل مساء.
yazmak|أن يكتب|to write|verb|Mektup yazıyorum.|أكتب رسالة.
almak|أن يأخذ، أن يشتري|to take, to buy|verb|Ekmek alıyorum.|أشتري خبزاً.
vermek|أن يعطي|to give|verb|Parayı adama verdim.|أعطيت المال للرجل.
kahvaltı yapmak|أن يتناول الفطور|to have breakfast|verb|Sabah kahvaltı yapıyorum.|أتناول الفطور صباحاً.
içmek|أن يشرب|to drink|verb|Su içmek istiyorum.|أريد أن أشرب ماء.
görmek|أن يرى|to see|verb|Seni görmek istiyorum.|أريد أن أراك.
bilmek|أن يعرف|to know|verb|Bunu biliyorum.|أعرف هذا.
anlamak|أن يفهم|to understand|verb|Türkçe anlıyorum.|أفهم التركية.
konuşmak|أن يتكلم|to speak|verb|Türkçe konuşuyor musunuz?|هل تتكلمون التركية؟
dinlemek|أن يستمع|to listen|verb|Müzik dinliyorum.|أستمع إلى الموسيقى.
söylemek|أن يقول|to say|verb|Adınızı söyler misiniz?|هل تقولون اسمكم؟
sormak|أن يسأل|to ask|verb|Bir şey sorabilir miyim?|هل يمكنني أن أسأل شيئاً؟
çalışmak|أن يعمل، أن يدرس|to work, to study|verb|Her gün çalışıyorum.|أعمل كل يوم.
öğrenmek|أن يتعلم|to learn|verb|Türkçe öğreniyorum.|أتعلم التركية.
öğretmek|أن يعلّم|to teach|verb|Bana Türkçe öğretiyor.|يعلّمني التركية.
sevmek|أن يحب|to love, to like|verb|Çayı çok seviyorum.|أحب الشاي كثيراً.
istemek|أن يريد|to want|verb|Bir bardak su istiyorum.|أريد كوب ماء.
beklemek|أن ينتظر|to wait|verb|Burada bekleyin lütfen.|انتظروا هنا من فضلكم.
oturmak|أن يجلس|to sit|verb|Buraya oturun.|اجلسوا هنا.
kalkmak|أن يقوم، أن يستيقظ|to get up|verb|Yedide kalkıyorum.|أستيقظ في السابعة.
uyumak|أن ينام|to sleep|verb|Erken uyuyorum.|أنام مبكراً.
açmak|أن يفتح|to open|verb|Kapıyı açar mısınız?|هل تفتحون الباب؟
kapatmak|أن يغلق|to close|verb|Pencereyi kapatıyorum.|أغلق النافذة.
bakmak|أن ينظر|to look|verb|Bana bakıyor.|ينظر إليّ.
bulmak|أن يجد|to find|verb|Yolu bulamıyorum.|لا أجد الطريق.
hissetmek|أن يشعر|to feel|verb|Kendimi iyi hissediyorum.|أشعر أنني بخير.
dinlenmek|أن يستريح|to rest|verb|Bugün dinleniyorum.|أرتاح اليوم.
hatırlamak|أن يتذكر|to remember|verb|Adını hatırlamıyorum.|لا أتذكر اسمك.
yürümek|أن يمشي|to walk|verb|Her sabah yürüyorum.|أمشي كل صباح.
koşmak|أن يجري|to run|verb|Çocuklar koşuyor.|الأطفال يجرون.
yüzmek|أن يسبح|to swim|verb|Denizde yüzüyorum.|أسبح في البحر.
pişirmek|أن يطبخ|to cook|verb|Yemek pişiriyorum.|أطبخ الطعام.
temizlemek|أن ينظف|to clean|verb|Odayı temizliyorum.|أنظف الغرفة.
yardım etmek|أن يساعد|to help|verb|Bana yardım eder misiniz?|هل تساعدونني؟
aramak|أن يتصل، أن يبحث|to call, to look for|verb|Seni arıyorum.|أتصل بك.
düşünmek|أن يفكر|to think|verb|Ne düşünüyorsun?|بماذا تفكر؟
büyük|كبير|big|adj|Bu ev çok büyük.|هذا البيت كبير جداً.
küçük|صغير|small|adj|Küçük bir oda istiyorum.|أريد غرفة صغيرة.
yeni|جديد|new|adj|Yeni bir telefon aldım.|اشتريت هاتفاً جديداً.
eski|قديم|old|adj|Bu eski bir kitap.|هذا كتاب قديم.
iyi|جيد|good|adj|Hava çok iyi.|الجو جيد جداً.
kötü|سيئ|bad|adj|Bu haber kötü.|هذا الخبر سيئ.
güzel|جميل|beautiful|adj|İstanbul çok güzel.|إسطنبول جميلة جداً.
çirkin|قبيح|ugly|adj|Renk biraz çirkin.|اللون قبيح قليلاً.
kolay|سهل|easy|adj|Türkçe kolay değil.|التركية ليست سهلة.
zor|صعب|difficult|adj|Bu soru zor.|هذا السؤال صعب.
sıcak|حار|hot|adj|Bugün hava çok sıcak.|الجو اليوم حار جداً.
soğuk|بارد|cold|adj|Su çok soğuk.|الماء بارد جداً.
uzun|طويل|long, tall|adj|Yol uzun.|الطريق طويل.
kısa|قصير|short|adj|Toplantı kısa sürdü.|الاجتماع كان قصيراً.
hızlı|سريع|fast|adj|Tren çok hızlı.|القطار سريع جداً.
yavaş|بطيء|slow|adj|Lütfen yavaş konuşun.|تكلموا ببطء من فضلكم.
temiz|نظيف|clean|adj|Oda temiz.|الغرفة نظيفة.
kirli|قذر|dirty|adj|Ellerim kirli.|يداي قذرتان.
pahalı|غالي|expensive|adj|Bu çok pahalı.|هذا غالٍ جداً.
ucuz|رخيص|cheap|adj|Bilet ucuz.|التذكرة رخيصة.
açık|مفتوح|open|adj|Dükkan açık.|الدكان مفتوح.
kapalı|مغلق|closed|adj|Bugün kapalı.|اليوم مغلق.
boş|فارغ|empty|adj|Salon boş.|الصالة فارغة.
dolu|ممتلئ|full|adj|Otobüs dolu.|الباص ممتلئ.
doğru|صحيح|correct|adj|Cevap doğru.|الجواب صحيح.
yanlış|خطأ|wrong|adj|Bu kelime yanlış.|هذه الكلمة خطأ.
hazır|جاهز|ready|adj|Yemek hazır.|الطعام جاهز.
meşgul|مشغول|busy|adj|Şu anda meşgulüm.|أنا مشغول الآن.
yorgun|متعب|tired|adj|Çok yorgunum.|أنا متعب جداً.
mutlu|سعيد|happy|adj|Bugün mutluyum.|أنا سعيد اليوم.
üzgün|حزين|sad|adj|Neden üzgünsün?|لماذا أنت حزين؟
anlaşılır|مفهوم|clear, understandable|adj|Ders anlaşılır.|الدرس مفهوم.
zaman|وقت|time|time|Zamanım yok.|ليس لدي وقت.
gün|يوم|day|time|İyi günler!|طاب يومكم!
hafta|أسبوع|week|time|Bir hafta sonra dönüyorum.|أعود بعد أسبوع.
ay|شهر|month|time|Gelecek ay taşınıyorum.|أنتقل الشهر القادم.
yıl|سنة|year|time|Üç yıl önce geldim.|جئت قبل ثلاث سنوات.
bugün|اليوم|today|time|Bugün hava güzel.|الجو جميل اليوم.
yarın|غداً|tomorrow|time|Yarın görüşürüz.|نتلاقى غداً.
dün|أمس|yesterday|time|Dün evdeydim.|كنت في البيت أمس.
şimdi|الآن|now|time|Şimdi gidiyorum.|أذهب الآن.
sonra|بعد ذلك|later, then|time|Sonra ararım.|أتصل لاحقاً.
önce|قبل|before|time|Yemekten önce ellerini yıka.|اغسل يديك قبل الطعام.
sabah|صباح|morning|time|Sabah erken kalkıyorum.|أستيقظ باكراً في الصباح.
öğlen|ظهراً|noon|time|Öğlen yemek yiyoruz.|نأكل ظهراً.
akşam|مساء|evening|time|Akşam eve gidiyorum.|أذهب إلى البيت مساءً.
gece|ليل|night|time|Gece çok sessiz.|الليل هادئ جداً.
saat|ساعة|hour, clock|time|Saat kaç?|كم الساعة؟
dakika|دقيقة|minute|time|Beş dakika lütfen.|خمس دقائق من فضلك.
hafta sonu|عطلة نهاية الأسبوع|weekend|time|Hafta sonu çalışmıyorum.|لا أعمل في عطلة نهاية الأسبوع.
pazartesi|الاثنين|Monday|time|Pazartesi işe başlıyorum.|أبدأ العمل يوم الاثنين.
salı|الثلاثاء|Tuesday|time|Salı günü dersim var.|لدي درس يوم الثلاثاء.
çarşamba|الأربعاء|Wednesday|time|Çarşamba buluşalım.|نتلاقى الأربعاء.
perşembe|الخميس|Thursday|time|Perşembe müsaitim.|أنا متفرغ الخميس.
cuma|الجمعة|Friday|time|Cuma günü tatil.|الجمعة عطلة.
cumartesi|السبت|Saturday|time|Cumartesi pazara gidiyoruz.|نذهب إلى السوق السبت.
pazar|الأحد|Sunday|time|Pazar günü dinleniyorum.|أرتاح يوم الأحد.
ocak|يناير|January|time|Ocak ayında kar yağıyor.|في يناير يثلج.
şubat|فبراير|February|time|Şubat kısa bir ay.|فبراير شهر قصير.
mart|مارس|March|time|Mart'ta hava değişiyor.|في مارس يتغير الجو.
nisan|أبريل|April|time|Nisan'da çiçekler açıyor.|في أبريل تتفتح الزهور.
mayıs|مايو|May|time|Mayıs çok güzel.|مايو جميل جداً.
haziran|يونيو|June|time|Haziran'da sıcak başlıyor.|في يونيو يبدأ الحر.
temmuz|يوليو|July|time|Temmuz'da denize gidiyoruz.|في يوليو نذهب إلى البحر.
ağustos|أغسطس|August|time|Ağustos çok sıcak.|أغسطس حار جداً.
eylül|سبتمبر|September|time|Eylül'de okul açılıyor.|في سبتمبر تفتح المدرسة.
ekim|أكتوبر|October|time|Ekim'de yağmur başlıyor.|في أكتوبر يبدأ المطر.
kasım|نوفمبر|November|time|Kasım soğuk.|نوفمبر بارد.
aralık|ديسمبر|December|time|Aralık'ta kar var.|في ديسمبر ثلج.
renk|لون|colour|colour|En sevdiğin renk ne?|ما لونك المفضل؟
beyaz|أبيض|white|colour|Beyaz gömlek giyiyorum.|ألبس قميصاً أبيض.
siyah|أسود|black|colour|Siyah çay seviyorum.|أحب الشاي الأسود.
kırmızı|أحمر|red|colour|Kırmızı araba güzel.|السيارة الحمراء جميلة.
mavi|أزرق|blue|colour|Gökyüzü mavi.|السماء زرقاء.
yeşil|أخضر|green|colour|Yeşil çay sağlıklı.|الشاي الأخضر صحي.
sarı|أصفر|yellow|colour|Sarı elma tatlı.|التفاح الأصفر حلو.
turuncu|برتقالي|orange|colour|Turuncu rengi severim.|أحب اللون البرتقالي.
mor|بنفسجي|purple|colour|Mor çiçekler açtı.|تفتحت زهور بنفسجية.
pembe|وردي|pink|colour|Pembe elbise aldı.|اشترت فستاناً وردياً.
kahverengi|بني|brown|colour|Kahverengi ayakkabı istiyorum.|أريد حذاءً بنياً.
gri|رمادي|grey|colour|Gri bulutlar var.|هناك سحب رمادية.
ne|ماذا|what|q|Ne istiyorsun?|ماذا تريد؟
kim|من|who|q|Bu kim?|من هذا؟
nerede|أين|where|q|Tuvalet nerede?|أين الحمام؟
nereye|إلى أين|where to|q|Nereye gidiyorsun?|إلى أين تذهب؟
nereden|من أين|where from|q|Nereden geliyorsunuz?|من أين أنتم؟
ne zaman|متى|when|q|Ne zaman geliyorsun?|متى تأتي؟
nasıl|كيف|how|q|Bu nasıl yapılır?|كيف يُفعل هذا؟
neden|لماذا|why|q|Neden gelmedin?|لماذا لم تأتِ؟
hangi|أي|which|q|Hangi otobüs gidiyor?|أي باص يذهب؟
kimin|لمن|whose|q|Bu kimin kitabı?|لمن هذا الكتاب؟
kaç yaşında|كم عمره|how old|q|Kaç yaşındasın?|كم عمرك؟
saat kaç|كم الساعة|what time is it|q|Affedersiniz, saat kaç?|عذراً، كم الساعة؟
var mı|هل يوجد|is there|q|Su var mı?|هل يوجد ماء؟
değil mi|أليس كذلك|isn't it|q|Hava güzel, değil mi?|الجو جميل، أليس كذلك؟
kitap|كتاب|book|thing|Kitabı masaya koydum.|وضعت الكتاب على الطاولة.
kalem|قلم|pen|thing|Kalemin var mı?|هل لديك قلم؟
masa|طاولة|table|thing|Masa büyük.|الطاولة كبيرة.
sandalye|كرسي|chair|thing|Sandalye rahat.|الكرسي مريح.
kapı|باب|door|thing|Kapı açık.|الباب مفتوح.
pencere|نافذة|window|thing|Pencereyi açabilir miyim?|هل يمكنني فتح النافذة؟
telefon|هاتف|phone|thing|Telefonum şarjda.|هاتفي في الشحن.
bilgisayar|حاسوب|computer|thing|Bilgisayar bozuk.|الحاسوب معطل.
anahtar|مفتاح|key|thing|Anahtarı kaybettim.|فقدت المفتاح.
para|مال|money|thing|Param yok.|ليس لدي مال.
çanta|حقيبة|bag|thing|Çantam ağır.|حقيبتي ثقيلة.
elbise|ملابس، فستان|clothes, dress|thing|Elbiseleri yıkadım.|غسلت الملابس.
ayakkabı|حذاء|shoe|thing|Ayakkabılar çok pahalı.|الأحذية غالية جداً.
gömlek|قميص|shirt|thing|Beyaz gömlek istiyorum.|أريد قميصاً أبيض.
bilet|تذكرة|ticket|thing|Bilet aldım.|اشتريت تذكرة.
resim|صورة|picture|thing|Bu resim güzel.|هذه الصورة جميلة.
kol saati|ساعة يد|wristwatch|thing|Kol saatim bozuk.|ساعة يدي معطلة.
cüzdan|محفظة|wallet|thing|Cüzdanım nerede?|أين محفظتي؟
gözlük|نظارة|glasses|thing|Gözlüğümü arıyorum.|أبحث عن نظارتي.
sabun|صابون|soap|thing|Sabun bitti.|انتهى الصابون.
havlu|منشفة|towel|thing|Temiz havlu var mı?|هل يوجد منشفة نظيفة؟
yastık|وسادة|pillow|thing|Yastık çok yumuşak.|الوسادة ناعمة جداً.
battaniye|بطانية|blanket|thing|Battaniye lazım.|نحتاج بطانية.
tabak|طبق|plate|thing|Tabağı masaya koy.|ضع الطبق على الطاولة.
bardak|كوب|glass, cup|thing|Bir bardak çay.|كوب شاي.
kaşık|ملعقة|spoon|thing|Kaşık var mı?|هل يوجد ملعقة؟
çatal|شوكة|fork|thing|Çatal ve bıçak lütfen.|شوكة وسكين من فضلك.
bıçak|سكين|knife|thing|Bıçak keskin.|السكين حاد.
defter|دفتر|notebook|thing|Deftere yazıyorum.|أكتب في الدفتر.
hediye|هدية|gift|thing|Bu hediye senin için.|هذه الهدية لك.
''');

final a1Quiz = parseQuiz('''
q|Which plural of kitap is correct?|ما جمع kitap الصحيح؟|kitaplar~kitaplear~kitablar~kitapeler|0|Two-way harmony after a: kitap-lar.|التناغم الثنائي بعد a: kitap-lar.
q|Choose the right form: ev ___ (houses).|اختر الصيغة الصحيحة: ev ___ (بيوت).|ler~lar~ları~lerin|0|After e, i, ö, ü the plural is -ler.|بعد e وi وö وü الجمع -ler.
q|My book|كتابي|kitabım~kitabın~kitabı~kitabımız|0|First person singular is -ım: kitab-ım.|ضمير المتكلم المفرد -ım: kitab-ım.
q|Your book (one person)|كتابك|kitabın~kitabım~kitabı~kitabınız|0|Second person singular is -ın: kitab-ın.|ضمير المخاطب المفرد -ın: kitab-ın.
q|His book|كتابه|kitabı~kitabım~kitabın~kitabılar|0|Third person is -ı: kitab-ı.|ضمير الغائب -ı: kitab-ı.
q|Our house|بيتنا|evimiz~evim~eviniz~evleri|0|First person plural is -imiz: ev-imiz.|ضمير المتكلم الجمع -imiz: ev-imiz.
q|Complete: Ben doktor ___.|أكمل: Ben doktor ___.|um~im~sin~ler|0|After a consonant: doktor-um.|بعد حرف ساكن: doktor-um.
q|Complete: Sen öğrenci ___.|أكمل: Sen öğrenci ___.|sin~im~yim~ler|0|Second person singular is -sin.|ضمير المخاطب المفرد -sin.
q|Complete: Biz iyi ___.|أكمل: Biz iyi ___.|yiz~siniz~im~ler|0|After a vowel the first person plural takes -yiz: iyi-yiz.|بعد حركة تُضاف -yiz: iyi-yiz.
q|"I am not a doctor"|«لست طبيباً»|Doktor değilim.~Doktor değilsin.~Doktor yokum.~Doktor değil.|0|The negative of a noun sentence uses değil with the personal ending: değilim.|نفي الجملة الاسمية بـdeğil مع لاحقة الضمير: değilim.
q|"There is no bread"|«لا يوجد خبز»|Ekmek yok.~Ekmek var değil.~Ekmek değil yok.~Yok ekmek var.|0|The negative of var is yok.|نفي var هو yok.
q|"I have a book"|«عندي كتاب»|Kitabım var.~Kitap var ben.~Benimle kitap var.~Kitabım yok.|0|Possessive ending plus var: kitab-ım var.|لاحقة الملكية مع var: kitab-ım var.
q|Choose the correct locative: kitap ___ (in the book).|اختر لاحقة المكان الصحيحة: kitap ___ (في الكتاب).|ta~da~te~de|0|After the hard consonant p the ending is -ta: kitap-ta.|بعد الحرف الشديد p تأتي -ta: kitap-ta.
q|Choose the correct locative: ev ___ (at home).|اختر لاحقة المكان الصحيحة: ev ___ (في البيت).|de~te~da~ta|0|After the soft consonant v the ending is -de: ev-de.|بعد الحرف الرخو v تأتي -de: ev-de.
q|Choose the correct locative: İstanbul ___.|اختر لاحقة المكان الصحيحة: İstanbul ___.|da~de~ta~te|0|The harmony follows the last vowel of the name, a: İstanbul-da.|التناغم يتبع آخر حركة في الاسم a: İstanbul-da.
q|"I am going home"|«أذهب إلى البيت»|Eve gidiyorum.~Evde gidiyorum.~Evden gidiyorum.~Ev gidiyorum.|0|The goal takes the dative -e: ev-e gidiyorum.|الغاية تأخذ -e: ev-e gidiyorum.
q|"I am coming from school"|«آتي من المدرسة»|Okuldan geliyorum.~Okula geliyorum.~Okulda geliyorum.~Okul geliyorum.|0|The source takes the ablative -dan: okul-dan.|المصدر يأخذ -dan: okul-dan.
q|"After the meal"|«بعد الطعام»|Yemekten sonra~Yemekte sonra~Yemeğe sonra~Yemek sonra|0|-dan sonra means after: yemek-ten sonra.|‎-dan sonra تعني «بعد»: yemek-ten sonra.
q|Softened form of ağaç with an ending|صيغة ağaç اللينة مع لاحقة|ağacı~ağaçı~ağaçcı~ağaşı|0|ç softens to c before a vowel: ağaç -> ağacı.|تتلين ç إلى c قبل الحركة: ağaç : ağacı.
q|Softened form of kitap with an ending|صيغة kitap اللينة مع لاحقة|kitabı~kitapı~kitabbi~kitab|0|p softens to b before a vowel: kitap -> kitabı.|تتلين p إلى b قبل الحركة: kitap : kitabı.
q|"I am reading a book"|«أقرأ كتاباً»|Kitap okuyorum.~Kitabı okuyorum.~Kitaba okuyorum.~Kitaptan okuyorum.|0|An indefinite object takes no ending.|المفعول غير المعرّف لا يأخذ لاحقة.
q|"I read the book"|«قرأت الكتاب»|Kitabı okudum.~Kitap okudum.~Kitaba okudum.~Kitaplar okudum.|0|A definite object takes -ı: kitab-ı.|المفعول المعرّف يأخذ -ı: kitab-ı.
q|Present continuous of gelmek, I|المضارع المستمر من gelmek مع «أنا»|geliyorum~geliyorsun~geliyor~geliyoruz|0|Stem + i + yor + um: gel-iyor-um.|الجذر + i + yor + um: gel-iyor-um.
q|Present continuous of okumak, I|المضارع المستمر من okumak مع «أنا»|okuyorum~okuiyorum~okuyorim~okumak|0|A stem ending in a vowel drops it before yor: oku-yor-um.|الجذر المنتهي بحركة يحذفها قبل yor: oku-yor-um.
q|"I am not coming"|«لا آتي»|Gelmiyorum.~Gelmiyor.~Gelmiyorsun.~Gelmemiyorum.|0|The negative is -m + i + yor + um: gel-m-iyor-um.|النفي -m + i + yor + um: gel-m-iyor-um.
q|"Are you coming?"|«هل أنت قادم؟»|Geliyor musun?~Geliyormusun?~Geliyor mu sen?~Geliyorsun mu?|0|The particle follows the verb as a separate word: geliyor musun.|الأداة تتبع الفعل كلمة منفصلة: geliyor musun.
q|Which question particle fits: Okuyor ___? (Is he reading?)|أي أداة سؤال تناسب: Okuyor ___؟|mu~mı~mi~mü|0|The last vowel is o, so the particle is mu.|آخر حركة هي o فتكون الأداة mu.
q|Which question particle fits: Geliyor ___? (Are you coming?)|أي أداة سؤال تناسب: Geliyor ___؟|musun~mısın~misin~müsün|0|The last vowel is i (geliyor), so mi, with the ending -sun: musun.|آخر حركة i (geliyor) فتكون mi مع اللاحقة -sun: musun.
q|"What are you doing?"|«ماذا تفعل؟»|Ne yapıyorsun?~Ne yapıyor musun?~Ne yapıyorsun mu?~Ne yapıyorsunuz sen?|0|With a question word the particle is not used.|مع أداة السؤال لا تُستخدم الأداة mı.
q|Past tense of gelmek, I|الماضي من gelmek مع «أنا»|geldim~gelttim~geldi~geliyordum|0|Stem + d + i + m: gel-dim.|الجذر + d + i + m: gel-dim.
q|Past tense of gitmek, I|الماضي من gitmek مع «أنا»|gittim~giddim~gitti~gittik|0|After the hard consonant t the d becomes t: git-ti-m.|بعد الحرف الشديد t تصير d إلى t: git-ti-m.
q|"I did not understand"|«لم أفهم»|Anlamadım.~Anlamıyorum.~Anlamadı.~Anlamayacağım.|0|Negative past: anla-ma-dı-m.|الماضي المنفي: anla-ma-dı-m.
q|Future of gelmek, I|المستقبل من gelmek مع «أنا»|geleceğim~geliceğim~gelicek~geliyorum|0|Stem + ecek + im, and k softens to ğ: gel-eceğ-im.|الجذر + ecek + im، وتلين k إلى ğ: gel-eceğ-im.
q|"I want to go"|«أريد أن أذهب»|Gitmek istiyorum.~İstiyorum gitmek.~Gidiyorum istiyorum.~Gitmek istiyorsun.|0|The infinitive comes before istiyorum.|المصدر يأتي قبل istiyorum.
q|"I can come"|«أستطيع المجيء»|Gelebilirim.~Gelebiliyorum.~Gelebilir.~Geleceğim.|0|Ability plus the aorist: gel-ebil-ir-im.|القدرة مع المضارع الاعتيادي: gel-ebil-ir-im.
q|"I cannot come"|«لا أستطيع المجيء»|Gelemem.~Gelemiyorum.~Gelememek.~Gelmem.|0|The negative ability: gel-eme-m.|القدرة المنفية: gel-eme-m.
q|"May I come in?"|«هل يمكنني الدخول؟»|Girebilir miyim?~Girebilir miyim sen?~Giriyor muyum?~Gireceğim mi?|0|Permission: -abilir miyim.|الاستئذان: -abilir miyim.
q|Polite "please sit down" to a stranger|«اجلس من فضلك» لغريب|Lütfen oturun.~Lütfen otur.~Oturun lütfen sen.~Oturma lütfen.|0|Use the plural form with strangers: oturun.|استخدم صيغة الجمع مع الغرباء: oturun.
q|Negative imperative "do not come"|الأمر المنفي «لا تأتِ»|Gelme.~Gelmem.~Gelmiyor.~Gelmez.|0|The negative imperative is the bare stem plus -me: gel-me.|الأمر المنفي هو الجذر مع -me: gel-me.
q|Which is "in the house"?|أيها يعني «في البيت»؟|evde~eve~evden~evi|0|-de marks the place: ev-de.|‎-de تدل على المكان: ev-de.
q|Which is "to the house"?|أيها يعني «إلى البيت»؟|eve~evde~evden~evi|0|-e marks the goal: ev-e.|‎-e تدل على الغاية: ev-e.
q|Which is "from the house"?|أيها يعني «من البيت»؟|evden~evde~eve~evi|0|-den marks the source: ev-den.|‎-den تدل على المصدر: ev-den.
q|"Whose book is this?"|«لمن هذا الكتاب؟»|Bu kimin kitabı?~Bu kim kitabı?~Bu kitap kimin?~Kim bu kitabı?|0|The owner takes the genitive and the owned thing takes the possessive: kim-in kitab-ı.|المالك يأخذ -in والمملوك يأخذ لاحقة الملكية: kim-in kitab-ı.
q|Compound "the door of the house"|التركيب «باب البيت»|Evin kapısı~Ev kapısı~Eve kapısı~Evin kapı|0|Both words take an ending: ev-in kapı-sı.|الكلمتان تأخذان لاحقة: ev-in kapı-sı.
q|"My mother's name"|«اسم أمي»|Annemin adı~Annem adı~Anneme adı~Annemin ad|0|The owner takes -in: annem-in ad-ı.|المالك يأخذ -in: annem-in ad-ı.
q|Which word means "and"?|أي كلمة تعني «و»؟|ve~ama~çünkü~sonra|0|ve means and.|‎ve تعني «و».
q|Which word means "but"?|أي كلمة تعني «لكن»؟|ama~ve~çünkü~çok|0|ama means but.|‎ama تعني «لكن».
q|Which word means "because"?|أي كلمة تعني «لأن»؟|çünkü~çok~sonra~ve|0|çünkü means because.|‎çünkü تعني «لأن».
q|Which is the correct question: "How are you?" to one person|أي سؤال صحيح: «كيف حالك؟» لشخص واحد|Nasılsın?~Nasılsınız?~Nasıl sen?~Nasılsın mı?|0|The singular second person is -sın: nasıl-sın.|المخاطب المفرد -sın: nasıl-sın.
q|Which is the correct question: "How are you?" to a group|أي سؤال صحيح: «كيف حالكم؟» لمجموعة|Nasılsınız?~Nasılsın?~Nasılsınız mı?~Nasıl siz?|0|The plural second person is -sınız: nasıl-sınız.|المخاطب الجمع -sınız: nasıl-sınız.
q|Which number is "on beş"?|أي عدد هو on beş؟|15~50~5~25|0|on beş is ten plus five: 15.|‎on beş هي عشرة وخمسة: 15.
q|Which number is "yirmi"?|أي عدد هو yirmi؟|20~12~2~200|0|yirmi is twenty.|‎yirmi هي عشرون.
q|"Three books"|«ثلاثة كتب»|üç kitap~üç kitaplar~üç kitabı~üç kitap lar|0|After a number the noun stays singular.|بعد العدد يبقى الاسم مفرداً.
q|Which letter sounds like the "j" in "jam"?|أي حرف يُقرأ كالجيم العربية؟|c~ç~ş~j|0|c is the "j" in "jam", as in cam.|‎c هي الجيم العربية كما في cam.
q|Which letter sounds like the "sh" in "ship"?|أي حرف يُقرأ كالشين العربية؟|ş~s~ç~z|0|ş is the "sh" in "ship", as in şeker.|‎ş هي الشين العربية كما في şeker.
q|Which letter is never pronounced as a consonant?|أي حرف لا يُنطق كحرف صحيح أبداً؟|ğ~g~y~h|0|ğ lengthens the vowel before it: dağ is said "daa".|‎ğ تُطيل الحركة قبلها: dağ تُنطق «داا».
q|"There is water"|«يوجد ماء»|Su var.~Su yok.~Su değil.~Var su?|0|var means there is.|‎var تعني «يوجد».
q|"There is no water"|«لا يوجد ماء»|Su yok.~Su var değil.~Su değil var.~Yok su var.|0|The negative of var is yok.|نفي var هو yok.
q|Which is the correct negative of "iyiyim"?|أي نفي صحيح لـiyiyim؟|İyi değilim.~İyi yokum.~İyi değil.~İyi olmuyorum.|0|değil carries the personal ending: değil-im.|‎değil تحمل لاحقة الضمير: değil-im.
q|Which sentence uses the plural correctly?|أي جملة تستخدم الجمع بشكل صحيح؟|Onlar öğrenciler.~Onlar öğrenci.~Onlar öğrencilar.~Onlar öğrenci ler.|0|With they the plural ending is used: öğrenci-ler.|مع «هم» تُستخدم لاحقة الجمع: öğrenci-ler.
q|"I am learning Turkish"|«أتعلم التركية»|Türkçe öğreniyorum.~Türkçe öğreniyorsun.~Türkçe öğreniyor.~Türkçe öğreniyoruz.|0|First person singular: öğren-iyor-um.|المتكلم المفرد: öğren-iyor-um.
q|"He is coming tomorrow"|«سيأتي غداً»|Yarın gelecek.~Yarın geleceğim.~Yarın geliyor gelecek.~Yarın gelecekler.|0|Third person singular takes no ending: gelecek.|الغائب المفرد بلا لاحقة: gelecek.
q|Which sentence puts the verb in the right place?|أي جملة تضع الفعل في موضعه الصحيح؟|Ben kitap okuyorum.~Ben okuyorum kitap.~Okuyorum ben kitap.~Kitap ben okuyorum.|0|Turkish puts the verb last: subject, object, verb.|التركية تضع الفعل آخراً: فاعل ثم مفعول ثم فعل.
q|"I am at home"|«أنا في البيت»|Evdeyim.~Evdeyim mi?~Ev var.~Eve gidiyorum.|0|The locative plus the personal ending: evde-yim.|لاحقة المكان مع لاحقة الضمير: evde-yim.
q|Which suffix makes "my car"?|أي لاحقة تصنع «سيارتي»؟|araba-m~araba-n~araba-sı~araba-lar|0|A word ending in a vowel takes -m for my: araba-m.|الكلمة المنتهية بحركة تأخذ -m للمتكلم: araba-m.
q|Which suffix makes "his car"?|أي لاحقة تصنع «سيارته»؟|araba-sı~araba-m~araba-n~araba-yı|0|The third person takes -sı after a vowel: araba-sı.|الغائب يأخذ -sı بعد الحركة: araba-sı.
q|"I drink tea every morning"|«أشرب الشاي كل صباح»|Her sabah çay içiyorum.~Her sabah çay içiyorsun.~Çay her sabah içmek.~Her sabah çay içiyor.|0|First person singular: iç-iyor-um.|المتكلم المفرد: iç-iyor-um.
q|"Please speak slowly"|«تكلم ببطء من فضلك»|Lütfen yavaş konuşun.~Lütfen yavaş konuş.~Yavaş konuşun lütfen sen.~Lütfen yavaş konuşuyor.|0|Polite request with the plural imperative: konuş-un.|الطلب المؤدب بصيغة الجمع: konuş-un.
q|"How much is this?"|«كم سعر هذا؟»|Bu ne kadar?~Bu kaç?~Bu ne?~Bu kim?|0|ne kadar asks the price or the amount.|‎ne kadar تسأل عن السعر أو المقدار.
q|"Where is the pharmacy?"|«أين الصيدلية؟»|Eczane nerede?~Eczane nereye?~Eczane nereden?~Eczane ne?|0|nerede asks where something is.|‎nerede تسأل عن المكان.
q|"Where are you going?"|«إلى أين تذهب؟»|Nereye gidiyorsun?~Nerede gidiyorsun?~Nereden gidiyorsun?~Ne gidiyorsun?|0|nereye asks the goal, and the verb takes -e: nereye gidiyorsun.|‎nereye تسأل عن الغاية، والفعل يأخذ -e: nereye gidiyorsun.
q|Which is the aorist (habitual) of gelmek, I?|أي صيغة هي المضارع الاعتيادي من gelmek مع «أنا»؟|gelirim~geliyorum~geleceğim~geldim|0|The aorist adds -ir: gel-ir-im.|المضارع الاعتيادي يضيف -ir: gel-ir-im.
q|Which sentence is a habit?|أي جملة تعبّر عن عادة؟|Her gün çay içerim.~Şimdi çay içiyorum.~Dün çay içtim.~Yarın çay içeceğim.|0|The aorist -ir marks habits.|المضارع الاعتيادي -ir يدل على العادة.
q|"I cannot understand"|«لا أستطيع الفهم»|Anlayamam.~Anlamıyorum.~Anlamadım.~Anlamayacağım.|0|The negative ability: anla-y-ama-m.|القدرة المنفية: anla-y-ama-m.
q|Which is correct: "two teas, please"|أي صيغة صحيحة: «شايان من فضلك»|İki çay lütfen.~İki çaylar lütfen.~İki çayı lütfen.~İki çay var lütfen.|0|The number already marks the plural.|العدد يدل على الجمع.
''');

/// Course 1, Turkish A1.
final a1 = Pack(
  'tr',
  'Turkish A1',
  'التركية A1',
  'Türkçe A1',
  'Original content written for this app, checked against TDK spelling.',
  a1Letters,
  a1Lessons,
  a1Dialogs,
  a1Words,
  a1Quiz,
);
