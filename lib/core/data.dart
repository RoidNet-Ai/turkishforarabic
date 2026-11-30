/// Language packs. Each pack: sounds, graded lessons, dialogues, vocabulary and
/// a grammar quiz, explained in Arabic and English. Original content.
class Letter {
  const Letter(this.up, this.lo, this.en, this.ar, this.ex, this.exAr, this.exEn);
  final String up, lo, en, ar, ex, exAr, exEn;
}

class Lesson {
  const Lesson(this.titleEn, this.titleAr, this.en, this.ar, this.ex);
  final String titleEn, titleAr;
  final List<String> en, ar;
  final List<List<String>> ex; // [target, arabic, english]
}

class Dialog {
  const Dialog(this.titleEn, this.titleAr, this.lines);
  final String titleEn, titleAr;
  final List<List<String>> lines; // [target, arabic, english]
}

class Word {
  const Word(this.t, this.ar, this.en, this.topic);
  final String t, ar, en, topic;
}

class Gq {
  const Gq(this.stemEn, this.stemAr, this.opts, this.ok, this.explEn, this.explAr);
  final String stemEn, stemAr, explEn, explAr;
  final List<String> opts;
  final int ok;
}

class Pack {
  const Pack(this.id, this.nameEn, this.nameAr, this.sourceNote, this.letters, this.lessons,
      this.dialogues, this.words, this.quiz);
  final String id, nameEn, nameAr, sourceNote;
  final List<Letter> letters;
  final List<Lesson> lessons;
  final List<Dialog> dialogues;
  final List<Word> words;
  final List<Gq> quiz;
}

const packs = [turkish];

const turkish = Pack(
  'tr',
  'Turkish',
  'التركية',
  'Own knowledge, spot-check against a Turkish Language Association (TDK) source before release.',
  [
    Letter('A', 'a', 'Open "a", like the a in "father".', 'فتحة مفتوحة مثل الألف في "ساد"، بفم مفتوح.', 'ana', 'أم', 'mother'),
    Letter('B', 'b', 'Like Arabic ب.', 'مثل حرف ب.', 'baba', 'أب', 'father'),
    Letter('C', 'c', 'Like Arabic ج in "جمل" (not the Egyptian g).', 'مثل حرف ج في "جمل" (وليس الجيم المصرية).', 'cam', 'زجاج', 'glass'),
    Letter('Ç', 'ç', '"ch" as in "church". Arabic has no single letter for it: say ت + ش quickly.', 'صوت "تش" مثل "church". لا يوجد له حرف في العربية: انطق ت ثم ش بسرعة.', 'çay', 'شاي', 'tea'),
    Letter('D', 'd', 'Like Arabic د.', 'مثل حرف د.', 'deniz', 'بحر', 'sea'),
    Letter('E', 'e', 'Like "e" in "bed", between a fatha and a kasra.', 'مثل "e" في "bed"، بين الفتحة والكسرة.', 'el', 'يد', 'hand'),
    Letter('F', 'f', 'Like Arabic ف.', 'مثل حرف ف.', 'fil', 'فيل', 'elephant'),
    Letter('G', 'g', 'Always hard, like the Egyptian ج or "g" in "go", even before e and i.', 'دائماً شديدة مثل الجيم المصرية أو "g" في "go"، حتى قبل e وi.', 'gece', 'ليل', 'night'),
    Letter('Ğ', 'ğ', '"Soft g". Never starts a word. It lengthens the vowel before it and is not pronounced as a consonant.', '"غ ناعمة". لا تبدأ بها كلمة. تُطيل الحرف المتحرك قبلها ولا تُنطق كحرف غين.', 'dağ', 'جبل', 'mountain'),
    Letter('H', 'h', 'Like Arabic ه and always pronounced, even at the end of a syllable.', 'مثل حرف ه وتُنطق دائماً حتى في آخر المقطع.', 'hava', 'هواء، طقس', 'air, weather'),
    Letter('I', 'ı', 'No Arabic equivalent. A short vowel made with the tongue back and lips not rounded, between a kasra and a damma.', 'لا مقابل له في العربية. حركة قصيرة اللسان فيها إلى الخلف والشفتان غير مستديرتين، بين الكسرة والضمة.', 'ışık', 'ضوء', 'light'),
    Letter('İ', 'i', 'Short "i", like a kasra. Note the dot: İ is a different letter from I.', '"i" قصيرة مثل الكسرة. انتبه للنقطة: İ حرف مختلف عن I.', 'iki', 'اثنان', 'two'),
    Letter('J', 'j', 'Like the French "j" or Persian ژ. Rare, mostly in loan words.', 'مثل "j" الفرنسية أو الحرف الفارسي ژ. نادر وأكثره في الكلمات المستعارة.', 'garaj', 'مرآب', 'garage'),
    Letter('K', 'k', 'Like Arabic ك. Before e, i, ö, ü it is a little softer.', 'مثل حرف ك. قبل e وi وö وü تكون أنعم قليلاً.', 'kedi', 'قط', 'cat'),
    Letter('L', 'l', 'Like Arabic ل.', 'مثل حرف ل.', 'lale', 'زهرة التوليب', 'tulip'),
    Letter('M', 'm', 'Like Arabic م.', 'مثل حرف م.', 'masa', 'طاولة', 'table'),
    Letter('N', 'n', 'Like Arabic ن.', 'مثل حرف ن.', 'ne', 'ماذا', 'what'),
    Letter('O', 'o', 'Rounded "o", like a short damma with rounded lips.', '"o" مستديرة مثل ضمة قصيرة مع استدارة الشفتين.', 'okul', 'مدرسة', 'school'),
    Letter('Ö', 'ö', 'Not in Arabic. Say "o" with the tongue forward, as in German ö or French "eu".', 'غير موجودة في العربية. انطق "o" مع تقديم اللسان كما في ö الألمانية.', 'göz', 'عين', 'eye'),
    Letter('P', 'p', 'Not in Arabic. Like ب but with no voice, with a small puff of air.', 'غير موجودة في العربية. مثل ب لكن بلا اهتزاز في الأحبال الصوتية وبنفَس خفيف.', 'para', 'مال', 'money'),
    Letter('R', 'r', 'Like Arabic ر, a light tap of the tongue.', 'مثل حرف ر بنقرة خفيفة من اللسان.', 'renk', 'لون', 'colour'),
    Letter('S', 's', 'Like Arabic س.', 'مثل حرف س.', 'su', 'ماء', 'water'),
    Letter('Ş', 'ş', 'Like Arabic ش.', 'مثل حرف ش.', 'şeker', 'سكر', 'sugar'),
    Letter('T', 't', 'Like Arabic ت (not the heavy ط).', 'مثل حرف ت (وليس ط المفخمة).', 'tuz', 'ملح', 'salt'),
    Letter('U', 'u', 'Rounded "u", like a long damma.', '"u" مستديرة مثل الضمة الطويلة.', 'uzun', 'طويل', 'long'),
    Letter('Ü', 'ü', 'Not in Arabic. Shape the lips as for و but say ي with the tongue.', 'غير موجودة في العربية. استدر الشفتين كما لحرف و وانطق ي باللسان.', 'üç', 'ثلاثة', 'three'),
    Letter('V', 'v', 'Like English "v" (Arabic ڤ), between ف and و.', 'مثل "v" الإنجليزية (ڤ)، بين ف وو.', 'vapur', 'باخرة', 'ferry'),
    Letter('Y', 'y', 'The consonant ي, like "y" in "yes".', 'حرف ي الساكن مثل "y" في "yes".', 'yol', 'طريق', 'road'),
    Letter('Z', 'z', 'Like Arabic ز.', 'مثل حرف ز.', 'zaman', 'وقت', 'time'),
  ],
  [
    Lesson('Vowel harmony', 'تناغم الحركات', ['Turkish vowels are front (e, i, ö, ü) or back (a, ı, o, u). A suffix copies the group of the last vowel in the word.', 'The plural is -ler after front vowels and -lar after back vowels: ev, evler; kitap, kitaplar.', 'Arabic has no such rule. Think of it as the suffix "matching" the word like a rhyme.'], ['حركات التركية أمامية (e, i, ö, ü) أو خلفية (a, ı, o, u). تأخذ اللاحقة مجموعة آخر حركة في الكلمة.', 'الجمع -ler بعد الحركات الأمامية و-lar بعد الخلفية: ev، evler؛ kitap، kitaplar.', 'لا توجد قاعدة مشابهة في العربية. تخيّل أن اللاحقة "تتناغم" مع الكلمة.'], [['ev - evler', 'بيت - بيوت', 'house - houses'], ['kitap - kitaplar', 'كتاب - كتب', 'book - books'], ['göz - gözler', 'عين - عيون', 'eye - eyes']]),
    Lesson('Greetings and politeness', 'التحيات واللباقة', ['Merhaba is the everyday hello. Günaydın is good morning, iyi akşamlar is good evening, iyi geceler is good night.', 'Teşekkürler (or teşekkür ederim) is thank you. Lütfen is please. Rica ederim is you are welcome.', 'To ask how someone is: Nasılsın? (informal) or Nasılsınız? (polite or plural).'], ['Merhaba هي التحية اليومية. Günaydın صباح الخير، iyi akşamlar مساء الخير، iyi geceler تصبح على خير.', 'Teşekkürler أو teşekkür ederim تعني شكراً. Lütfen تعني من فضلك. Rica ederim تعني عفواً.', 'للسؤال عن الحال: Nasılsın؟ (غير رسمي) أو Nasılsınız؟ (رسمي أو للجمع).'], [['Merhaba, nasılsın?', 'مرحباً، كيف حالك؟', 'Hello, how are you?'], ['İyiyim, teşekkürler.', 'أنا بخير، شكراً.', 'I am fine, thanks.'], ['Lütfen, buyurun.', 'تفضل من فضلك.', 'Please, go ahead.']]),
    Lesson('Pronouns and "to be"', 'الضمائر وفعل الكينونة', ['Turkish has no word for "am, is, are" in the present. A suffix on the noun does the job, like an Arabic nominal sentence with no verb: أنا طالب.', 'Pronouns: ben (I), sen (you), o (he, she, it: no gender), biz (we), siz (you plural or polite), onlar (they).', 'Suffixes: -im, -sin, (none), -iz, -siniz, (-ler). The vowel follows harmony: öğrenciyim, doktorum, doktorsun.'], ['لا توجد كلمة لـ "هو، أنا، نحن" كفعل كينونة في المضارع. تؤدي لاحقة على الاسم هذا الدور، مثل الجملة الاسمية العربية: أنا طالب.', 'الضمائر: ben (أنا)، sen (أنتَ/أنتِ)، o (هو/هي: لا تأنيث)، biz (نحن)، siz (أنتم/حضرتك)، onlar (هم).', 'اللواحق: ‎-im, -sin، (بلا لاحقة)، ‎-iz, -siniz، (‎-ler). وتتبع الحركة التناغم: öğrenciyim، doktorum، doktorsun.'], [['Ben öğrenciyim.', 'أنا طالب.', 'I am a student.'], ['Sen doktorsun.', 'أنت طبيب.', 'You are a doctor.'], ['Biz Mısırlıyız.', 'نحن مصريون.', 'We are Egyptian.'], ['O öğretmen.', 'هو معلم.', 'He is a teacher.']]),
    Lesson('No articles, no gender', 'لا أداة تعريف ولا تأنيث', ['There is no word like Arabic ال. Kitap can mean "a book" or "the book" depending on context. Bir means "one" or "a".', 'Nouns have no gender and o covers he and she.', 'After a number the noun stays singular: iki kitap, not iki kitaplar.'], ['لا توجد كلمة مثل ال في العربية. كلمة kitap قد تعني "كتاب" أو "الكتاب" حسب السياق. وكلمة bir تعني "واحد" أو "أحد".', 'الأسماء بلا تأنيث وتذكير، وكلمة o تشمل هو وهي.', 'بعد العدد يبقى الاسم مفرداً: iki kitap وليس iki kitaplar.'], [['Bir kitap', 'كتاب (واحد)', 'a book'], ['Üç ev', 'ثلاثة بيوت', 'three houses'], ['O bir öğrenci.', 'هو/هي طالب/ة.', 'He or she is a student.']]),
    Lesson('Questions with mi', 'الأسئلة بأداة mi', ['A yes-no question adds the particle mi after the word you are asking about. It is written separately and follows vowel harmony: mi, mı, mu, mü.', 'Unlike Arabic هل at the start, mi comes after the word. The intonation stays flat.', 'With the "to be" suffix the suffix goes after mi: Öğrenci misin?'], ['يضاف إلى سؤال نعم/لا الأداة mi بعد الكلمة المسؤول عنها. تُكتب منفصلة وتتبع التناغم: mi, mı, mu, mü.', 'بخلاف هل في أول الجملة بالعربية، تأتي mi بعد الكلمة.', 'مع لاحقة الكينونة تأتي اللاحقة بعد mi: Öğrenci misin؟'], [['Sen öğrenci misin?', 'هل أنت طالب؟', 'Are you a student?'], ['Bu kitap mı?', 'هل هذا كتاب؟', 'Is this a book?'], ['Çay içiyor musun?', 'هل تشرب الشاي؟', 'Are you drinking tea?']]),
    Lesson('Present continuous -yor', 'المضارع المستمر', ['Take the verb stem (remove -mek or -mak) and add -iyor, -ıyor, -uyor or -üyor by harmony, then the person ending: okumak, okuyorum.', 'The person endings are on the end of the verb, unlike Arabic prefixes: -um, -sun, (none), -uz, -sunuz, -lar.', 'The verb comes last: subject, object, verb.'], ['خذ جذر الفعل (احذف -mek أو -mak) وأضف -iyor أو -ıyor أو -uyor أو -üyor حسب التناغم ثم ضمير الفاعل: okumak، okuyorum.', 'لواحق الفاعل في آخر الفعل بخلاف حروف المضارعة في أوله بالعربية: ‎-um, -sun، (بلا)، ‎-uz, -sunuz, -lar.', 'يأتي الفعل في آخر الجملة: فاعل ثم مفعول ثم فعل.'], [['Ben kitap okuyorum.', 'أنا أقرأ كتاباً.', 'I am reading a book.'], ['Sen ne yazıyorsun?', 'ماذا تكتب؟', 'What are you writing?'], ['Biz çay içiyoruz.', 'نحن نشرب الشاي.', 'We are drinking tea.']]),
    Lesson('Places: -de and -den', 'الأماكن: ‎-de و-den', ['-de/-da means "in, at": evde, okulda. -den/-dan means "from": evden, okuldan. They are attached to the end of the noun, like a suffix preposition.', 'After a hard consonant (ç, f, h, k, p, s, ş, t) the d becomes t: kitapta, Ankara\'da, uçaktan.', 'Names of places get an apostrophe: İstanbul\'da.'], ['‎-de/-da تعني "في": evde، okulda. و-den/-dan تعني "من": evden، okuldan. تلتصق بآخر الاسم مثل حرف جر لاحق.', 'بعد الحرف الصلب (ç, f, h, k, p, s, ş, t) تتحول d إلى t: kitapta، Ankara\'da، uçaktan.', 'تُفصل اللاحقة عن أسماء الأعلام بفاصلة علوية: İstanbul\'da.'], [['Ben evdeyim.', 'أنا في البيت.', 'I am at home.'], ['O okuldan geliyor.', 'هو يأتي من المدرسة.', 'He is coming from school.'], ['Kitap masada.', 'الكتاب على الطاولة.', 'The book is on the table.']]),
    Lesson('Possession', 'الملكية', ['Possessive suffixes attach to the noun, like Arabic ـي and ـك: ev, evim (my house), evin (your house), evi (his or her house).', 'Plural owners: evimiz (our house), eviniz (your house), evleri (their house).', 'Add the pronoun for emphasis: benim evim (my house, not yours).'], ['لواحق الملكية تلتصق بالاسم مثل ـي وـك في العربية: ev، evim (بيتي)، evin (بيتك)، evi (بيته).', 'لمالكين متعددين: evimiz (بيتنا)، eviniz (بيتكم)، evleri (بيتهم).', 'يُضاف الضمير للتوكيد: benim evim (بيتي أنا).'], [['Benim kitabım', 'كتابي', 'my book'], ['Senin adın ne?', 'ما اسمك؟', 'What is your name?'], ['Bizim evimiz', 'بيتنا', 'our house']]),
    Lesson('The object ending -i', 'حالة المفعول المحدد', ['A definite object takes an ending: -i, -ı, -u or -ü by harmony. After a vowel add y: arabayı.', 'An indefinite object takes no ending: Kitap okuyorum (I read books), Kitabı okuyorum (I read the book).', 'This does the job of Arabic ال with the object. Note k can soften to ğ before a vowel: kitap, kitabı.'], ['يأخذ المفعول المعرّف لاحقة -i أو -ı أو -u أو -ü حسب التناغم. وبعد الحركة نضيف y: arabayı.', 'المفعول النكرة بلا لاحقة: Kitap okuyorum (أقرأ كتباً)، Kitabı okuyorum (أقرأ الكتاب).', 'هذا يؤدي دور ال مع المفعول. وقد تتحول p إلى b قبل الحركة: kitap، kitabı.'], [['Çayı içiyorum.', 'أشرب الشاي (المعروف).', 'I am drinking the tea.'], ['Arabayı görüyorum.', 'أرى السيارة.', 'I see the car.'], ['Ekmek yiyorum.', 'آكل خبزاً.', 'I am eating bread.']]),
    Lesson('Var, yok and negation', 'Var وyok والنفي', ['Var means "there is" or "to have" and yok means "there is not": Evde su var. Evde süt yok.', 'To say "I have", put the owner with a possessive suffix: Benim kitabım var.', 'A verb is negated with -me or -ma before the tense: okumuyorum (I am not reading), gelmiyorum (I am not coming).'], ['Var تعني "يوجد" أو "لديه" وyok تعني "لا يوجد": Evde su var. Evde süt yok.', 'للتعبير عن الملك نضع اللاحقة على المملوك: Benim kitabım var.', 'يُنفى الفعل بإضافة -me أو -ma قبل الزمن: okumuyorum (لا أقرأ)، gelmiyorum (لا آتي).'], [['Evde ekmek var.', 'يوجد خبز في البيت.', 'There is bread at home.'], ['Param yok.', 'ليس معي مال.', 'I have no money.'], ['Kahve içmiyorum.', 'لا أشرب القهوة.', 'I am not drinking coffee.']]),
  ],
  [
    Dialog('Meeting someone', 'التعارف', [['Merhaba! Benim adım Ali.', 'مرحباً! اسمي علي.', 'Hello! My name is Ali.'], ['Merhaba Ali, ben Ayşe. Memnun oldum.', 'مرحباً يا علي، أنا عائشة. تشرفت بك.', 'Hello Ali, I am Ayşe. Nice to meet you.'], ['Ben de memnun oldum. Nerelisin?', 'وأنا أيضاً. من أين أنت؟', 'Nice to meet you too. Where are you from?'], ['Ben Mısırlıyım. Sen?', 'أنا مصري. وأنت؟', 'I am Egyptian. And you?'], ['Ben İstanbulluyum.', 'أنا من إسطنبول.', 'I am from Istanbul.']]),
    Dialog('At a café', 'في المقهى', [['Merhaba, buyurun.', 'مرحباً، تفضل.', 'Hello, how can I help?'], ['Bir çay ve bir su lütfen.', 'شاي وماء من فضلك.', 'One tea and one water please.'], ['Şeker ister misiniz?', 'هل تريد سكراً؟', 'Would you like sugar?'], ['Hayır, teşekkürler.', 'لا، شكراً.', 'No, thank you.'], ['Hesap lütfen.', 'الحساب من فضلك.', 'The bill please.']]),
    Dialog('Asking the way', 'السؤال عن الطريق', [['Affedersiniz, otogar nerede?', 'عفواً، أين محطة الحافلات؟', 'Excuse me, where is the bus station?'], ['Düz gidin, sonra sağa dönün.', 'امشِ مباشرة ثم انعطف يميناً.', 'Go straight, then turn right.'], ['Uzak mı?', 'هل هي بعيدة؟', 'Is it far?'], ['Hayır, çok yakın.', 'لا، قريبة جداً.', 'No, it is very close.'], ['Teşekkür ederim.', 'شكراً لك.', 'Thank you.']]),
    Dialog('Shopping', 'التسوق', [['Bu ne kadar?', 'بكم هذا؟', 'How much is this?'], ['On lira.', 'عشر ليرات.', 'Ten lira.'], ['Çok pahalı. Daha ucuz var mı?', 'غالٍ جداً. هل يوجد أرخص؟', 'Very expensive. Is there a cheaper one?'], ['Evet, bu sekiz lira.', 'نعم، هذا بثماني ليرات.', 'Yes, this one is eight lira.'], ['Tamam, bunu alıyorum.', 'حسناً، آخذ هذا.', 'OK, I will take this.']]),
    Dialog('At home', 'في البيت', [['Acıktım. Evde ekmek var mı?', 'جعت. هل يوجد خبز في البيت؟', 'I am hungry. Is there bread at home?'], ['Evet var, ama peynir yok.', 'نعم يوجد لكن لا يوجد جبن.', 'Yes there is, but there is no cheese.'], ['Süt var mı?', 'هل يوجد حليب؟', 'Is there milk?'], ['Evet, buzdolabında.', 'نعم في الثلاجة.', 'Yes, in the fridge.']]),
    Dialog('On the phone', 'على الهاتف', [['Alo, merhaba.', 'ألو، مرحباً.', 'Hello (on the phone).'], ['Merhaba, Mehmet orada mı?', 'مرحباً، هل محمد موجود؟', 'Hello, is Mehmet there?'], ['Hayır, şimdi evde değil.', 'لا، ليس في البيت الآن.', 'No, he is not at home now.'], ['Sonra ararım. Teşekkürler.', 'سأتصل لاحقاً. شكراً.', 'I will call later. Thanks.']]),
  ],
  [
    Word('merhaba', 'مرحباً', 'hello', 'greet'),
    Word('günaydın', 'صباح الخير', 'good morning', 'greet'),
    Word('iyi akşamlar', 'مساء الخير', 'good evening', 'greet'),
    Word('iyi geceler', 'تصبح على خير', 'good night', 'greet'),
    Word('teşekkürler', 'شكراً', 'thanks', 'greet'),
    Word('lütfen', 'من فضلك', 'please', 'greet'),
    Word('evet', 'نعم', 'yes', 'greet'),
    Word('hayır', 'لا', 'no', 'greet'),
    Word('hoş geldiniz', 'أهلاً بكم', 'welcome', 'greet'),
    Word('güle güle', 'مع السلامة', 'goodbye', 'greet'),
    Word('bir', 'واحد', 'one', 'num'),
    Word('iki', 'اثنان', 'two', 'num'),
    Word('üç', 'ثلاثة', 'three', 'num'),
    Word('dört', 'أربعة', 'four', 'num'),
    Word('beş', 'خمسة', 'five', 'num'),
    Word('altı', 'ستة', 'six', 'num'),
    Word('yedi', 'سبعة', 'seven', 'num'),
    Word('sekiz', 'ثمانية', 'eight', 'num'),
    Word('dokuz', 'تسعة', 'nine', 'num'),
    Word('on', 'عشرة', 'ten', 'num'),
    Word('anne', 'أم', 'mother', 'fam'),
    Word('baba', 'أب', 'father', 'fam'),
    Word('kardeş', 'أخ أو أخت', 'sibling', 'fam'),
    Word('abla', 'أخت كبرى', 'older sister', 'fam'),
    Word('ağabey', 'أخ أكبر', 'older brother', 'fam'),
    Word('çocuk', 'طفل', 'child', 'fam'),
    Word('arkadaş', 'صديق', 'friend', 'fam'),
    Word('aile', 'عائلة', 'family', 'fam'),
    Word('dede', 'جد', 'grandfather', 'fam'),
    Word('nine', 'جدة', 'grandmother', 'fam'),
    Word('su', 'ماء', 'water', 'food'),
    Word('ekmek', 'خبز', 'bread', 'food'),
    Word('süt', 'حليب', 'milk', 'food'),
    Word('çay', 'شاي', 'tea', 'food'),
    Word('kahve', 'قهوة', 'coffee', 'food'),
    Word('peynir', 'جبن', 'cheese', 'food'),
    Word('yumurta', 'بيض', 'egg', 'food'),
    Word('elma', 'تفاح', 'apple', 'food'),
    Word('et', 'لحم', 'meat', 'food'),
    Word('pirinç', 'أرز', 'rice', 'food'),
    Word('tuz', 'ملح', 'salt', 'food'),
    Word('şeker', 'سكر', 'sugar', 'food'),
    Word('balık', 'سمك', 'fish', 'food'),
    Word('tavuk', 'دجاج', 'chicken', 'food'),
    Word('çorba', 'شوربة', 'soup', 'food'),
    Word('meyve', 'فاكهة', 'fruit', 'food'),
    Word('ev', 'بيت', 'house', 'place'),
    Word('okul', 'مدرسة', 'school', 'place'),
    Word('hastane', 'مستشفى', 'hospital', 'place'),
    Word('market', 'سوبرماركت', 'supermarket', 'place'),
    Word('cami', 'مسجد', 'mosque', 'place'),
    Word('sokak', 'شارع', 'street', 'place'),
    Word('şehir', 'مدينة', 'city', 'place'),
    Word('köy', 'قرية', 'village', 'place'),
    Word('deniz', 'بحر', 'sea', 'place'),
    Word('dağ', 'جبل', 'mountain', 'place'),
    Word('otogar', 'محطة الحافلات', 'bus station', 'place'),
    Word('havaalanı', 'مطار', 'airport', 'place'),
    Word('gelmek', 'يأتي', 'to come', 'verb'),
    Word('gitmek', 'يذهب', 'to go', 'verb'),
    Word('yemek', 'يأكل', 'to eat', 'verb'),
    Word('içmek', 'يشرب', 'to drink', 'verb'),
    Word('okumak', 'يقرأ', 'to read', 'verb'),
    Word('yazmak', 'يكتب', 'to write', 'verb'),
    Word('görmek', 'يرى', 'to see', 'verb'),
    Word('almak', 'يأخذ أو يشتري', 'to take or buy', 'verb'),
    Word('vermek', 'يعطي', 'to give', 'verb'),
    Word('bilmek', 'يعرف', 'to know', 'verb'),
    Word('istemek', 'يريد', 'to want', 'verb'),
    Word('sevmek', 'يحب', 'to love or like', 'verb'),
    Word('konuşmak', 'يتكلم', 'to speak', 'verb'),
    Word('öğrenmek', 'يتعلم', 'to learn', 'verb'),
    Word('beklemek', 'ينتظر', 'to wait', 'verb'),
    Word('açmak', 'يفتح', 'to open', 'verb'),
    Word('kapatmak', 'يغلق', 'to close', 'verb'),
    Word('çalışmak', 'يعمل أو يدرس', 'to work or study', 'verb'),
    Word('uyumak', 'ينام', 'to sleep', 'verb'),
    Word('yürümek', 'يمشي', 'to walk', 'verb'),
    Word('büyük', 'كبير', 'big', 'adj'),
    Word('küçük', 'صغير', 'small', 'adj'),
    Word('güzel', 'جميل', 'beautiful', 'adj'),
    Word('iyi', 'جيد', 'good', 'adj'),
    Word('kötü', 'سيئ', 'bad', 'adj'),
    Word('yeni', 'جديد', 'new', 'adj'),
    Word('eski', 'قديم', 'old', 'adj'),
    Word('sıcak', 'ساخن', 'hot', 'adj'),
    Word('soğuk', 'بارد', 'cold', 'adj'),
    Word('uzun', 'طويل', 'long or tall', 'adj'),
    Word('kısa', 'قصير', 'short', 'adj'),
    Word('pahalı', 'غالٍ', 'expensive', 'adj'),
    Word('ucuz', 'رخيص', 'cheap', 'adj'),
    Word('kolay', 'سهل', 'easy', 'adj'),
    Word('zor', 'صعب', 'difficult', 'adj'),
    Word('bugün', 'اليوم', 'today', 'time'),
    Word('yarın', 'غداً', 'tomorrow', 'time'),
    Word('dün', 'أمس', 'yesterday', 'time'),
    Word('şimdi', 'الآن', 'now', 'time'),
    Word('sabah', 'صباح', 'morning', 'time'),
    Word('akşam', 'مساء', 'evening', 'time'),
    Word('gece', 'ليل', 'night', 'time'),
    Word('hafta', 'أسبوع', 'week', 'time'),
    Word('ay', 'شهر أو قمر', 'month or moon', 'time'),
    Word('yıl', 'سنة', 'year', 'time'),
    Word('saat', 'ساعة', 'hour or clock', 'time'),
    Word('kırmızı', 'أحمر', 'red', 'colour'),
    Word('mavi', 'أزرق', 'blue', 'colour'),
    Word('yeşil', 'أخضر', 'green', 'colour'),
    Word('sarı', 'أصفر', 'yellow', 'colour'),
    Word('beyaz', 'أبيض', 'white', 'colour'),
    Word('siyah', 'أسود', 'black', 'colour'),
    Word('ne', 'ماذا', 'what', 'q'),
    Word('kim', 'من', 'who', 'q'),
    Word('nerede', 'أين', 'where', 'q'),
    Word('nasıl', 'كيف', 'how', 'q'),
    Word('neden', 'لماذا', 'why', 'q'),
    Word('ne zaman', 'متى', 'when', 'q'),
    Word('kaç', 'كم (عدد)', 'how many', 'q'),
    Word('hangi', 'أي', 'which', 'q'),
    Word('kitap', 'كتاب', 'book', 'thing'),
    Word('masa', 'طاولة', 'table', 'thing'),
    Word('kapı', 'باب', 'door', 'thing'),
    Word('pencere', 'نافذة', 'window', 'thing'),
    Word('araba', 'سيارة', 'car', 'thing'),
    Word('telefon', 'هاتف', 'phone', 'thing'),
    Word('para', 'مال', 'money', 'thing'),
    Word('isim', 'اسم', 'name', 'thing'),
  ],
  [
    Gq('Ben öğrenci__ (I am a student)', 'Ben öğrenci__ (أنا طالب)', ['-yim', '-sin', '-ler', '-de'], 0, 'After a vowel the first-person suffix is -yim: öğrenciyim.', 'بعد الحركة تصبح لاحقة المتكلم ‎-yim: öğrenciyim.'),
    Gq('Sen doktor__ (you are a doctor)', 'Sen doktor__ (أنت طبيب)', ['-um', '-sun', '-uz', '-lar'], 1, 'The suffix for sen is -sun after o: doktorsun.', 'لاحقة sen بعد o هي ‎-sun: doktorsun.'),
    Gq('Plural of ev (house)', 'جمع ev (بيت)', ['evlers', 'evlar', 'evler', 'evlir'], 2, 'Front vowel e takes -ler: evler.', 'الحركة الأمامية e تأخذ ‎-ler: evler.'),
    Gq('Plural of kitap (book)', 'جمع kitap (كتاب)', ['kitaplir', 'kitapsa', 'kitapler', 'kitaplar'], 3, 'Back vowel a takes -lar: kitaplar.', 'الحركة الخلفية a تأخذ ‎-lar: kitaplar.'),
    Gq('Question: Sen öğrenci __?', 'سؤال: Sen öğrenci __؟', ['misin', 'musun', 'mi', 'mı'], 0, 'With the to-be suffix: öğrenci misin?', 'مع لاحقة الكينونة: öğrenci misin؟'),
    Gq('Question: Bu kitap __? (Is this a book?)', 'سؤال: Bu kitap __؟ (هل هذا كتاب؟)', ['mü', 'mı', 'mi', 'mu'], 1, 'The last vowel a is back and unrounded, so mı.', 'آخر حركة a خلفية غير مستديرة لذا mı.'),
    Gq('Ben kitap oku__ (I am reading a book)', 'Ben kitap oku__ (أنا أقرأ كتاباً)', ['-yorsun', '-yoruz', '-yorum', '-yor'], 2, 'Stem oku + yor + um: okuyorum.', 'الجذر oku + yor + um: okuyorum.'),
    Gq('Biz çay iç__ (we are drinking tea)', 'Biz çay iç__ (نحن نشرب الشاي)', ['-iyorsun', '-iyorlar', '-iyorum', '-iyoruz'], 3, 'Stem iç + iyor + uz: içiyoruz.', 'الجذر iç + iyor + uz: içiyoruz.'),
    Gq('Ben ev__ (I am at home)', 'Ben ev__ (أنا في البيت)', ['-de', '-i', '-ler', '-den'], 0, 'Locative -de after front vowel e: evde.', 'حالة المكان ‎-de بعد e: evde.'),
    Gq('O okul__ geliyor (he comes from school)', 'O okul__ geliyor (هو يأتي من المدرسة)', ['-lar', '-dan', '-da', '-u'], 1, 'Ablative -dan after back vowel u: okuldan.', 'حالة المصدر ‎-dan بعد u: okuldan.'),
    Gq('Kitap masa__ (the book is on the table)', 'Kitap masa__ (الكتاب على الطاولة)', ['-ya', '-yı', '-da', '-dan'], 2, 'Locative -da after a: masada.', 'حالة المكان ‎-da بعد a: masada.'),
    Gq('Uçak__ geliyorum (I come by plane)', 'Uçak__ geliyorum (آتي بالطائرة)', ['-dan', '-ta', '-ı', '-tan'], 3, 'After hard k use -tan: uçaktan (from the plane).', 'بعد k الصلبة نستخدم ‎-tan: uçaktan (من الطائرة).'),
    Gq('my book', 'كتابي', ['kitabım', 'kitabı', 'kitabımız', 'kitabın'], 0, '-ım marks my: kitabım.', '‎-ım تدل على ملكية المتكلم: kitabım.'),
    Gq('our house', 'بيتنا', ['evim', 'evimiz', 'evleri', 'eviniz'], 1, '-imiz marks our: evimiz.', '‎-imiz تدل على ملكية "نا": evimiz.'),
    Gq('your name (sen)', 'اسمك (أنتَ)', ['adımız', 'adım', 'adın', 'adı'], 2, '-ın marks your: adın.', '‎-ın تدل على ملكية المخاطب: adın.'),
    Gq('I see the car (definite)', 'أرى السيارة (معرّفة)', ['Arabaya görüyorum', 'Arabada görüyorum', 'Araba görüyorum', 'Arabayı görüyorum'], 3, 'A definite object after a vowel: araba + yı.', 'المفعول المعرّف بعد الحركة: araba + yı.'),
    Gq('I drink the tea (definite)', 'أشرب الشاي (معرّف)', ['Çayı içiyorum', 'Çay içiyorum', 'Çaya içiyorum', 'Çayda içiyorum'], 0, 'Definite object takes -ı: çayı.', 'المفعول المعرّف يأخذ ‎-ı: çayı.'),
    Gq('There is no milk at home', 'لا يوجد حليب في البيت', ['Evde süt var', 'Evde süt yok', 'Evde süt değil', 'Evde süt mi'], 1, 'Yok means there is not.', 'كلمة yok تعني لا يوجد.'),
    Gq('I do not read', 'أنا لا أقرأ', ['Okurum', 'Okuyorum', 'Okumuyorum', 'Okumak'], 2, 'Insert -mu- before -yor: okumuyorum.', 'نضيف ‎-mu- قبل ‎-yor: okumuyorum.'),
    Gq('I do not come', 'أنا لا آتي', ['Geliyorum', 'Gelirim', 'Gelme', 'Gelmiyorum'], 3, 'Insert -mi-: gelmiyorum.', 'نضيف ‎-mi-: gelmiyorum.'),
    Gq('Which is the word order of a Turkish sentence?', 'ما ترتيب الجملة التركية؟', ['Subject, object, verb', 'Verb, subject, object', 'Subject, verb, object', 'Object, verb, subject'], 0, 'The verb comes last: Ben kitap okuyorum.', 'يأتي الفعل في الآخر: Ben kitap okuyorum.'),
    Gq('What does "o" mean?', 'ماذا تعني "o"؟', ['he only', 'he, she or it', 'she only', 'they'], 1, 'Turkish has no gender: o covers he, she and it.', 'لا تأنيث في التركية: o تعني هو وهي.'),
    Gq('Which sound has no Arabic letter?', 'أي صوت ليس له حرف في العربية؟', ['m', 's', 'ç', 'z'], 2, 'ç is like ch in church. Arabic has no single letter for it.', 'ç مثل ch في church. لا حرف مفرد له في العربية.'),
    Gq('Which letter lengthens the vowel before it?', 'أي حرف يُطيل الحركة قبله؟', ['j', 'ş', 'h', 'ğ'], 3, 'Soft g (ğ) is not a consonant sound.', 'الغين الناعمة ğ ليست صوتاً ساكناً.'),
  ],
);
