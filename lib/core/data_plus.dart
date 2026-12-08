import 'data.dart';

/// Third course: everyday Turkish. Compact line formats are parsed once.
/// Word line: turkish|arabic|english|topic. Phrase line: turkish|arabic|english.

List<Word> _words(String raw) => [
  for (final l in raw.trim().split('\n'))
    if (l.trim().isNotEmpty)
      Word(
        l.split('|')[0].trim(),
        l.split('|')[1].trim(),
        l.split('|')[2].trim(),
        l.split('|')[3].trim(),
      ),
];

class Phrase {
  const Phrase(this.t, this.ar, this.en, this.topic);
  final String t, ar, en, topic;
}

List<Phrase> _phrases(String topic, String raw) => [
  for (final l in raw.trim().split('\n'))
    if (l.trim().isNotEmpty)
      Phrase(
        l.split('|')[0].trim(),
        l.split('|')[1].trim(),
        l.split('|')[2].trim(),
        topic,
      ),
];

const phraseTopics = [
  'ph_basic',
  'ph_eat',
  'ph_move',
  'ph_shop',
  'ph_help',
  'ph_stay',
  'ph_talk',
];

/// First two phrase topics are free; the rest need Pro.
const freePhraseTopics = 2;

final List<Phrase> phrases = [
  ..._phrases('ph_basic', '''
Merhaba|مرحباً|Hello
Günaydın|صباح الخير|Good morning
İyi akşamlar|مساء الخير|Good evening
İyi geceler|تصبح على خير|Good night
Nasılsın?|كيف حالك؟|How are you?
İyiyim, teşekkür ederim.|بخير، شكراً.|I am fine, thank you.
Adın ne?|ما اسمك؟|What is your name?
Benim adım Ali.|اسمي علي.|My name is Ali.
Memnun oldum.|تشرفت بك.|Nice to meet you.
Teşekkür ederim.|شكراً لك.|Thank you.
Rica ederim.|عفواً.|You are welcome.
Lütfen|من فضلك|Please
Özür dilerim.|أعتذر.|I am sorry.
Affedersiniz.|المعذرة.|Excuse me.
Evet / Hayır|نعم / لا|Yes / No
Görüşürüz.|إلى اللقاء.|See you.
Hoş geldiniz.|أهلاً بكم.|Welcome.
Hoş bulduk.|أهلاً بك (رداً على أهلاً بكم).|Nice to be here (reply to welcome).
'''),
  ..._phrases('ph_eat', '''
Bir masa lütfen.|طاولة من فضلك.|A table, please.
Menü alabilir miyim?|هل يمكنني الحصول على القائمة؟|Can I have the menu?
Ne tavsiye edersiniz?|ماذا تنصحون؟|What do you recommend?
Bir çay lütfen.|شاي من فضلك.|One tea, please.
Su alabilir miyim?|هل يمكنني الحصول على ماء؟|Can I have some water?
Et yemiyorum.|لا آكل اللحم.|I do not eat meat.
Domuz eti yok, değil mi?|لا يوجد لحم خنزير، أليس كذلك؟|There is no pork, right?
Bu helal mi?|هل هذا حلال؟|Is this halal?
Çok lezzetli.|لذيذ جداً.|Very tasty.
Hesap lütfen.|الحساب من فضلك.|The bill, please.
Kartla ödeyebilir miyim?|هل يمكنني الدفع بالبطاقة؟|Can I pay by card?
Paket yapar mısınız?|هل يمكنكم تغليفه للأخذ؟|Can you pack it to go?
Acı olmasın.|بلا حار من فضلك.|No spice, please.
Afiyet olsun.|بالهناء والشفاء.|Enjoy your meal.
'''),
  ..._phrases('ph_move', '''
Metro nerede?|أين المترو؟|Where is the metro?
Otogar nerede?|أين محطة الحافلات؟|Where is the bus station?
Bu otobüs Taksim'e gider mi?|هل تذهب هذه الحافلة إلى تقسيم؟|Does this bus go to Taksim?
Bir bilet lütfen.|تذكرة واحدة من فضلك.|One ticket, please.
Buradan ne kadar uzak?|كم يبعد من هنا؟|How far is it from here?
Düz gidin.|اذهب مباشرة.|Go straight.
Sağa dönün.|انعطف يميناً.|Turn right.
Sola dönün.|انعطف يساراً.|Turn left.
Burada inebilir miyim?|هل يمكنني النزول هنا؟|Can I get off here?
Havalimanına gitmek istiyorum.|أريد الذهاب إلى المطار.|I want to go to the airport.
Taksi çağırır mısınız?|هل يمكنك طلب سيارة أجرة؟|Could you call a taxi?
Sayacı açar mısınız?|هل يمكنك تشغيل العداد؟|Could you turn on the meter?
Burada durun lütfen.|قف هنا من فضلك.|Stop here, please.
Kaç dakika sürer?|كم دقيقة يستغرق؟|How many minutes does it take?
'''),
  ..._phrases('ph_shop', '''
Bu ne kadar?|بكم هذا؟|How much is this?
Çok pahalı.|غالٍ جداً.|It is very expensive.
Biraz indirim yapar mısınız?|هل يمكنكم تخفيض السعر قليلاً؟|Could you lower the price a bit?
Daha ucuzu var mı?|هل يوجد أرخص؟|Is there a cheaper one?
Bunu deneyebilir miyim?|هل يمكنني تجربة هذا؟|Can I try this on?
Bir beden büyüğü var mı?|هل يوجد مقاس أكبر؟|Is there one size bigger?
Başka rengi var mı?|هل يوجد لون آخر؟|Is there another colour?
Bunu alıyorum.|سآخذ هذا.|I will take this.
Fiş alabilir miyim?|هل يمكنني الحصول على الإيصال؟|Can I have the receipt?
Nakit mi kart mı?|نقداً أم بطاقة؟|Cash or card?
İade edebilir miyim?|هل يمكنني إرجاعه؟|Can I return it?
'''),
  ..._phrases('ph_help', '''
Yardım eder misiniz?|هل يمكنكم مساعدتي؟|Could you help me?
Anlamıyorum.|لا أفهم.|I do not understand.
Yavaş konuşur musunuz?|هل يمكنك التحدث ببطء؟|Could you speak slowly?
Tekrar eder misiniz?|هل يمكنك أن تعيد؟|Could you repeat?
İngilizce biliyor musunuz?|هل تعرف الإنجليزية؟|Do you speak English?
Türkçem az.|تركيتي قليلة.|My Turkish is little.
Kayboldum.|لقد ضللت الطريق.|I am lost.
Doktora ihtiyacım var.|أحتاج إلى طبيب.|I need a doctor.
Eczane nerede?|أين الصيدلية؟|Where is the pharmacy?
Başım ağrıyor.|رأسي يؤلمني.|I have a headache.
Acil durum!|حالة طارئة!|Emergency!
Polisi arayın!|اتصلوا بالشرطة!|Call the police!
Telefonum çalındı.|سُرق هاتفي.|My phone was stolen.
Pasaportumu kaybettim.|أضعت جواز سفري.|I lost my passport.
'''),
  ..._phrases('ph_stay', '''
Rezervasyonum var.|لدي حجز.|I have a reservation.
Boş oda var mı?|هل توجد غرفة شاغرة؟|Is there a free room?
Bir gece için kaç lira?|كم الليلة الواحدة؟|How much per night?
Kahvaltı dahil mi?|هل الإفطار مشمول؟|Is breakfast included?
Wi-Fi şifresi nedir?|ما كلمة سر الواي فاي؟|What is the Wi-Fi password?
Oda anahtarı lütfen.|مفتاح الغرفة من فضلك.|The room key, please.
Klima çalışmıyor.|المكيف لا يعمل.|The air conditioning is not working.
Havlu alabilir miyim?|هل يمكنني الحصول على منشفة؟|Can I have a towel?
Saat kaçta çıkış yapmalıyım?|متى يجب أن أغادر؟|What time must I check out?
Bavulumu bırakabilir miyim?|هل يمكنني ترك حقيبتي؟|Can I leave my suitcase?
'''),
  ..._phrases('ph_talk', '''
Nerelisin?|من أين أنت؟|Where are you from?
Suriyeliyim.|أنا سوري.|I am Syrian.
Mısırlıyım.|أنا مصري.|I am Egyptian.
Suudi Arabistanlıyım.|أنا سعودي.|I am Saudi.
Türkçe öğreniyorum.|أتعلم التركية.|I am learning Turkish.
Türkçen çok iyi.|تركيتك جيدة جداً.|Your Turkish is very good.
Ne iş yapıyorsun?|ماذا تعمل؟|What do you do for a living?
Öğrenciyim.|أنا طالب.|I am a student.
Evli misin?|هل أنت متزوج؟|Are you married?
Kaç yaşındasın?|كم عمرك؟|How old are you?
Hava çok güzel.|الطقس جميل جداً.|The weather is lovely.
Çok yaşa!|عمراً طويلاً! (عند العطاس)|Bless you!
Geçmiş olsun.|سلامتك.|Get well soon.
Kolay gelsin.|يسّر الله عملك.|May your work be easy.
Allah'a ısmarladık.|في أمان الله.|Goodbye (said by the one leaving).
'''),
];

final List<Word> extraWords = _words('''
el|يد|hand|body
ayak|قدم|foot|body
göz|عين|eye|body
kulak|أذن|ear|body
ağız|فم|mouth|body
diş|سن|tooth|body
burun|أنف|nose|body
kol|ذراع|arm|body
sırt|ظهر|back|body
karın|بطن|stomach|body
kalp|قلب|heart|body
saç|شعر|hair|body
boğaz|حلق|throat|body
parmak|إصبع|finger|body
gömlek|قميص|shirt|cloth
pantolon|بنطال|trousers|cloth
ayakkabı|حذاء|shoe|cloth
çanta|حقيبة|bag|cloth
ceket|سترة|jacket|cloth
elbise|فستان|dress|cloth
şapka|قبعة|hat|cloth
çorap|جورب|sock|cloth
eşarp|وشاح|scarf|cloth
kazak|سترة صوفية|sweater|cloth
mutfak|مطبخ|kitchen|home
banyo|حمام|bathroom|home
sandalye|كرسي|chair|home
yatak|سرير|bed|home
halı|سجادة|carpet|home
anahtar|مفتاح|key|home
bahçe|حديقة|garden|home
merdiven|درج|stairs|home
çatı|سقف|roof|home
buzdolabı|ثلاجة|fridge|home
ışık|ضوء|light|home
mağaza|متجر|shop|shop
fiyat|سعر|price|shop
indirim|تخفيض|discount|shop
kasa|صندوق الدفع|checkout|shop
poşet|كيس|bag (carrier)|shop
fiş|إيصال|receipt|shop
nakit|نقد|cash|shop
kart|بطاقة|card|shop
beden|مقاس|size|shop
vapur|عبّارة|ferry|trans
taksi|سيارة أجرة|taxi|trans
istasyon|محطة|station|trans
havalimanı|مطار|airport|trans
sağ|يمين|right|trans
sol|يسار|left|trans
düz|مستقيم|straight|trans
kedi|قطة|cat|animal
köpek|كلب|dog|animal
kuş|طائر|bird|animal
at|حصان|horse|animal
inek|بقرة|cow|animal
koyun|خروف|sheep|animal
aslan|أسد|lion|animal
tavşan|أرنب|rabbit|animal
zeytin|زيتون|olive|food
bal|عسل|honey|food
makarna|معكرونة|pasta|food
sebze|خضار|vegetable|food
portakal|برتقال|orange|food
domates|طماطم|tomato|food
salatalık|خيار|cucumber|food
patates|بطاطس|potato|food
soğan|بصل|onion|food
tatlı|حلوى|dessert|food
sonra|بعد|later|time
önce|قبل|before|time
dakika|دقيقة|minute|time
pazartesi|الاثنين|Monday|time
salı|الثلاثاء|Tuesday|time
çarşamba|الأربعاء|Wednesday|time
perşembe|الخميس|Thursday|time
cuma|الجمعة|Friday|time
cumartesi|السبت|Saturday|time
pazar|الأحد|Sunday|time
sormak|سأل|to ask|verb
kullanmak|استخدم|to use|verb
oturmak|جلس|to sit|verb
koşmak|ركض|to run|verb
ödemek|دفع|to pay|verb
kalmak|بقي|to stay|verb
dönmek|عاد، انعطف|to return, to turn|verb
çıkmak|خرج، صعد|to go out, to go up|verb
inmek|نزل|to get off, to go down|verb
uzak|بعيد|far|adj
yakın|قريب|near|adj
hızlı|سريع|fast|adj
yavaş|بطيء|slow|adj
boş|فارغ|empty, free|adj
dolu|ممتلئ|full|adj
temiz|نظيف|clean|adj
kirli|متسخ|dirty|adj
açık|مفتوح|open|adj
kapalı|مغلق|closed|adj
aç|جائع|hungry|adj
tok|شبعان|full (after food)|adj
yorgun|متعب|tired|adj
lokanta|مطعم|restaurant|food
fırın|مخبز|bakery|food
kebap|كباب|kebab|food
pide|بيدا (خبز تركي)|Turkish flatbread|food
simit|سميط|sesame bread ring|food
ayran|عيران|salty yogurt drink|food
reçel|مربى|jam|food
mercimek|عدس|lentil|food
nohut|حمص (حب)|chickpea|food
limon|ليمون|lemon|food
muz|موز|banana|food
üzüm|عنب|grape|food
çilek|فراولة|strawberry|food
biber|فلفل|pepper|food
havuç|جزر|carrot|food
kaşık|ملعقة|spoon|home
çatal|شوكة|fork|home
bıçak|سكين|knife|home
tabak|طبق|plate|home
bardak|كأس|glass (drinking)|home
fincan|فنجان|cup|home
battaniye|بطانية|blanket|home
yastık|وسادة|pillow|home
ayna|مرآة|mirror|home
duvar|جدار|wall|home
zemin|أرض|floor|home
dolap|خزانة|cupboard|home
koltuk|أريكة|armchair, sofa|home
çamaşır|غسيل|laundry|home
sabun|صابون|soap|home
havlu|منشفة|towel|home
bavul|حقيبة سفر|suitcase|trans
vize|تأشيرة|visa|trans
sınır|حدود|border|trans
rezervasyon|حجز|reservation|trans
kahvaltı|فطور|breakfast|food
öğle yemeği|غداء|lunch|food
akşam yemeği|عشاء|dinner|food
omuz|كتف|shoulder|body
bacak|ساق|leg|body
diz|ركبة|knee|body
yüz|وجه|face|body
dil|لسان، لغة|tongue, language|body
boyun|رقبة|neck|body
bulut|غيمة|cloud|nature
orman|غابة|forest|nature
görev|مهمة|task, duty|work
ödev|واجب|homework|work
defter|دفتر|notebook|work
kalem|قلم|pen, pencil|work
bilgisayar|حاسوب|computer|work
mesaj|رسالة|message|work
adres|عنوان|address|work
numara|رقم|number|work
şifre|كلمة سر|password|work
komşu|جار|neighbour|daily
misafir|ضيف|guest|daily
hediye|هدية|gift|daily
düğün|عرس|wedding|daily
tatil|عطلة|holiday|daily
müzik|موسيقى|music|daily
film|فيلم|film|daily
maç|مباراة|match|daily
oyun|لعبة|game|daily
haber|خبر|news|daily
sorun|مشكلة|problem|daily
fikir|فكرة|idea|daily
yardım|مساعدة|help|daily
doğru|صحيح|correct|adj
yanlış|خاطئ|wrong|adj
önemli|مهم|important|adj
ünlü|مشهور|famous|adj
güvenli|آمن|safe|adj
tehlikeli|خطير|dangerous|adj
sessiz|هادئ|quiet|adj
kalabalık|مزدحم|crowded|adj
ağır|ثقيل|heavy|adj
hafif|خفيف|light (weight)|adj
''');

const _plusSounds = <Letter>[];

final List<Lesson> _plusLessons = [
  Lesson(
    'Numbers 11 to 1000 and prices',
    'الأرقام من 11 إلى 1000 والأسعار',
    [
      'Tens: on 10, yirmi 20, otuz 30, kırk 40, elli 50, altmış 60, yetmiş 70, seksen 80, doksan 90. Then yüz 100 and bin 1000.',
      'Build a number from big to small, joined without "and": yirmi beş is 25, yüz elli is 150, iki bin yirmi altı is 2026.',
      'Prices use lira: on lira, yirmi beş lira. In shops you will hear "kaç lira?" for "how many lira?".',
    ],
    [
      'العشرات: on ‏10، yirmi ‏20، otuz ‏30، kırk ‏40، elli ‏50، altmış ‏60، yetmiş ‏70، seksen ‏80، doksan ‏90. ثم yüz ‏100 وbin ‏1000.',
      'يُبنى الرقم من الأكبر إلى الأصغر بلا حرف عطف: yirmi beş تعني 25 وyüz elli تعني 150.',
      'الأسعار بالليرة: on lira. وفي المتاجر ستسمع kaç lira؟ أي كم ليرة؟',
    ],
    [
      ['On beş', 'خمسة عشر', 'fifteen'],
      ['Yirmi beş lira', 'خمس وعشرون ليرة', 'twenty-five lira'],
      ['Yüz elli', 'مئة وخمسون', 'one hundred fifty'],
      ['Bin iki yüz', 'ألف ومئتان', 'one thousand two hundred'],
    ],
  ),
  Lesson(
    'Days, months and telling the time',
    'الأيام والأشهر وقول الوقت',
    [
      'Days: pazartesi, salı, çarşamba, perşembe, cuma, cumartesi, pazar. Days and months are not capitalised in the middle of a sentence.',
      'Time: Saat kaç? asks the time. Saat üç is 3 o\'clock. Add -de for "at": saat üçte, at three.',
      'Half past uses buçuk: saat üç buçuk, 3:30. Quarter past is "çeyrek geçiyor", quarter to is "çeyrek var".',
    ],
    [
      'الأيام: pazartesi، salı، çarşamba، perşembe، cuma، cumartesi، pazar. لا تُكتب بحرف كبير في وسط الجملة.',
      'الوقت: Saat kaç؟ تسأل عن الساعة. Saat üç أي الثالثة. وبإضافة ‎-de تعني "في": saat üçte أي في الثالثة.',
      'النصف بـ buçuk: saat üç buçuk أي 3:30. الربع بعد: çeyrek geçiyor، والربع إلا: çeyrek var.',
    ],
    [
      ['Saat kaç?', 'كم الساعة؟', 'What time is it?'],
      ['Saat beş buçuk.', 'الخامسة والنصف.', 'It is half past five.'],
      [
        'Derse saat dokuzda başlıyoruz.',
        'نبدأ الدرس في التاسعة.',
        'We start class at nine.',
      ],
      ['Cuma günü görüşürüz.', 'نلتقي يوم الجمعة.', 'See you on Friday.'],
    ],
  ),
  Lesson(
    'Plural -ler and bu, şu, o',
    'الجمع ‎-ler وbu وşu وo',
    [
      'Plural: -ler after front vowels (e, i, ö, ü), -lar after back vowels (a, ı, o, u): evler, kitaplar. After a number the noun stays singular.',
      'This is bu, that (near you or in sight) is şu, that (far or already mentioned) is o. They also mean "this one", "that one".',
      'Plural demonstratives: bunlar, şunlar, onlar. Ask "Bu ne?" for "What is this?".',
    ],
    [
      'الجمع: ‎-ler بعد الحركات الأمامية (e, i, ö, ü) و‎-lar بعد الخلفية (a, ı, o, u): evler، kitaplar. وبعد العدد يبقى الاسم مفرداً.',
      'هذا bu، وذاك القريب منك أو المرئي şu، وذاك البعيد أو المذكور سابقاً o. وتعني أيضاً "هذا" و"ذاك".',
      'للجمع: bunlar وşunlar وonlar. اسأل Bu ne؟ أي ما هذا؟',
    ],
    [
      ['Bu ne?', 'ما هذا؟', 'What is this?'],
      ['Bunlar kitap.', 'هذه كتب.', 'These are books.'],
      ['Şu kapı açık.', 'ذلك الباب مفتوح.', 'That door is open.'],
      ['Onlar öğrenciler.', 'هم طلاب.', 'They are students.'],
    ],
  ),
  Lesson(
    'Requests and commands',
    'الطلب والأمر',
    [
      'The plain command is the verb stem: gel (come), bak (look), otur (sit). For polite plural or formal use add -in, -ın, -un, -ün: gelin, bakın, oturun.',
      'Add lütfen for please. A softer request: -ebilir miyim? "May I?" and -er misiniz? "Would you?": Yardım eder misiniz?',
      'Negative command: -me, -ma: gelme, bakmayın.',
    ],
    [
      'الأمر العادي هو جذر الفعل: gel تعال، bak انظر، otur اجلس. وللجمع أو الاحترام أضف ‎-in أو ‎-ın أو ‎-un أو ‎-ün: gelin، bakın، oturun.',
      'أضف lütfen أي من فضلك. وللطلب اللطيف: ‎-ebilir miyim؟ أي هل يمكنني؟ و‎-er misiniz؟ أي هل تتفضل؟ مثل Yardım eder misiniz؟',
      'النهي: ‎-me أو ‎-ma: gelme، bakmayın.',
    ],
    [
      [
        'Buraya gelin, lütfen.',
        'تفضلوا إلى هنا من فضلكم.',
        'Please come here.',
      ],
      ['Oturun.', 'اجلسوا.', 'Sit down.'],
      ['Telefon edebilir miyim?', 'هل يمكنني الاتصال؟', 'May I make a call?'],
      ['Korkma!', 'لا تخف!', 'Do not be afraid!'],
    ],
  ),
  Lesson(
    'Adjectives: çok, daha, en',
    'الصفات: çok وdaha وen',
    [
      'Adjectives come before the noun and do not change: büyük ev, büyük evler.',
      'çok means very or a lot: çok güzel. daha means more: daha büyük is bigger. en means most: en büyük is the biggest.',
      'To compare, the thing compared takes -den/-dan: Bu ev şu evden büyük, This house is bigger than that one.',
    ],
    [
      'الصفة قبل الاسم ولا تتغير: büyük ev، büyük evler.',
      'çok تعني جداً أو كثيراً: çok güzel. وdaha تعني أكثر: daha büyük أي أكبر. وen تعني الأكثر: en büyük أي الأكبر.',
      'للمقارنة يأخذ المقارَن به ‎-den أو ‎-dan: Bu ev şu evden büyük أي هذا البيت أكبر من ذاك.',
    ],
    [
      ['Çok güzel bir şehir.', 'مدينة جميلة جداً.', 'A very beautiful city.'],
      ['Daha ucuz var mı?', 'هل يوجد أرخص؟', 'Is there a cheaper one?'],
      [
        'En iyi restoran hangisi?',
        'ما أفضل مطعم؟',
        'Which is the best restaurant?',
      ],
      [
        'İstanbul Ankara\'dan büyük.',
        'إسطنبول أكبر من أنقرة.',
        'Istanbul is bigger than Ankara.',
      ],
    ],
  ),
  Lesson(
    'Belonging: Ali\'nin kitabı',
    'الإضافة: Ali\'nin kitabı',
    [
      'To say "Ali\'s book" the owner takes -in/-ın/-un/-ün (after a vowel -nin) and the owned thing takes the possessive ending: Ali\'nin kitabı.',
      'Both marks are needed, unlike the Arabic idafa where only the order shows it. Compare: kitap (a book), kitabım (my book), Ali\'nin kitabı.',
      'Common pattern: Türkiye\'nin başkenti Ankara\'dır. Ankara is the capital of Turkey.',
    ],
    [
      'لقول "كتاب علي" يأخذ المالك ‎-in أو ‎-ın أو ‎-un أو ‎-ün (وبعد الحركة ‎-nin) ويأخذ المملوك لاحقة الملكية: Ali\'nin kitabı.',
      'العلامتان مطلوبتان، بخلاف الإضافة العربية التي يدل عليها الترتيب فقط. قارن: kitap كتاب، kitabım كتابي، Ali\'nin kitabı.',
      'نمط شائع: Türkiye\'nin başkenti Ankara\'dır أي عاصمة تركيا أنقرة.',
    ],
    [
      ['Ali\'nin evi', 'بيت علي', 'Ali\'s house'],
      ['Ayşe\'nin arabası', 'سيارة عائشة', 'Ayşe\'s car'],
      ['Okulun kapısı', 'باب المدرسة', 'the school\'s door'],
      ['Bu kimin çantası?', 'لمن هذه الحقيبة؟', 'Whose bag is this?'],
    ],
  ),
  Lesson(
    'Wanting and needing: -mek istiyorum',
    'الرغبة والحاجة: ‎-mek istiyorum',
    [
      'To say "I want to do", use the full infinitive plus istiyorum: gitmek istiyorum, I want to go. Change the ending for the person: gitmek istiyor, gitmek istiyoruz.',
      '-meli means "must / should": gitmeliyim, I must go. Negative: gitmemeliyim, I must not go.',
      'To say "I need", use ihtiyacım var: Suya ihtiyacım var, I need water.',
    ],
    [
      'لقول "أريد أن أفعل" استخدم المصدر كاملاً مع istiyorum: gitmek istiyorum أي أريد الذهاب. وغيّر النهاية حسب الشخص: gitmek istiyor، gitmek istiyoruz.',
      '‎-meli تعني "يجب" أو "ينبغي": gitmeliyim أي يجب أن أذهب. والنفي: gitmemeliyim أي يجب ألا أذهب.',
      'لقول "أحتاج" استخدم ihtiyacım var: Suya ihtiyacım var أي أحتاج إلى ماء.',
    ],
    [
      ['Çay içmek istiyorum.', 'أريد أن أشرب الشاي.', 'I want to drink tea.'],
      ['Eve gitmeliyim.', 'يجب أن أذهب إلى البيت.', 'I must go home.'],
      ['Bilete ihtiyacımız var.', 'نحتاج إلى تذكرة.', 'We need a ticket.'],
      [
        'Ne yapmak istiyorsun?',
        'ماذا تريد أن تفعل؟',
        'What do you want to do?',
      ],
    ],
  ),
];

final List<Dialog> _plusDialogues = [
  Dialog('At the bazaar', 'في السوق', [
    [
      'Merhaba, bu halı kaç lira?',
      'مرحباً، بكم هذه السجادة؟',
      'Hello, how many lira is this carpet?',
    ],
    ['Dört bin lira.', 'أربعة آلاف ليرة.', 'Four thousand lira.'],
    [
      'Çok pahalı. Biraz indirim yapar mısınız?',
      'غالية جداً. هل تخفضون السعر قليلاً؟',
      'Very expensive. Could you lower it a little?',
    ],
    [
      'Size üç bin beş yüz yapayım.',
      'سأجعلها لكم ثلاثة آلاف وخمسمئة.',
      'I will make it three thousand five hundred for you.',
    ],
    ['Tamam, alıyorum.', 'حسناً، سآخذها.', 'OK, I will take it.'],
  ]),
  Dialog('Taking a taxi', 'ركوب سيارة أجرة', [
    [
      'Merhaba, havalimanına gitmek istiyorum.',
      'مرحباً، أريد الذهاب إلى المطار.',
      'Hello, I want to go to the airport.',
    ],
    ['Buyurun, binin.', 'تفضل، اركب.', 'Please, get in.'],
    ['Kaç dakika sürer?', 'كم دقيقة يستغرق؟', 'How many minutes does it take?'],
    ['Yaklaşık kırk dakika.', 'نحو أربعين دقيقة.', 'About forty minutes.'],
    ['Sayacı açar mısınız?', 'هل تشغل العداد؟', 'Would you turn the meter on?'],
  ]),
  Dialog('At the restaurant', 'في المطعم', [
    [
      'İki kişilik bir masa lütfen.',
      'طاولة لشخصين من فضلك.',
      'A table for two, please.',
    ],
    [
      'Tabii, buyurun. Ne içersiniz?',
      'بالطبع، تفضلوا. ماذا تشربون؟',
      'Of course. What would you like to drink?',
    ],
    [
      'Su ve iki çay lütfen.',
      'ماء وشايان من فضلك.',
      'Water and two teas, please.',
    ],
    [
      'Yemek için ne tavsiye edersiniz?',
      'ماذا تنصحون للطعام؟',
      'What do you recommend for food?',
    ],
    ['Kebap çok lezzetli.', 'الكباب لذيذ جداً.', 'The kebab is very tasty.'],
    [
      'O zaman iki kebap alalım.',
      'إذن لنأخذ كبابين.',
      'Then let us have two kebabs.',
    ],
  ]),
  Dialog('At the pharmacy', 'في الصيدلية', [
    [
      'İyi günler. Başım ağrıyor.',
      'يوم سعيد. رأسي يؤلمني.',
      'Good day. I have a headache.',
    ],
    ['Ateşiniz var mı?', 'هل عندك حرارة؟', 'Do you have a fever?'],
    ['Hayır, ateşim yok.', 'لا، ليس عندي حرارة.', 'No, I have no fever.'],
    [
      'Bu ilacı günde iki kez alın.',
      'خذ هذا الدواء مرتين في اليوم.',
      'Take this medicine twice a day.',
    ],
    [
      'Teşekkür ederim. Geçmiş olsun.',
      'شكراً. سلامتك.',
      'Thank you. Get well soon.',
    ],
  ]),
  Dialog('Meeting a neighbour', 'لقاء الجار', [
    [
      'Merhaba, ben yeni komşunuzum.',
      'مرحباً، أنا جاركم الجديد.',
      'Hello, I am your new neighbour.',
    ],
    [
      'Hoş geldiniz! Nerelisiniz?',
      'أهلاً بكم! من أين أنتم؟',
      'Welcome! Where are you from?',
    ],
    [
      'Ben Suriyeliyim, İstanbul\'da çalışıyorum.',
      'أنا سوري وأعمل في إسطنبول.',
      'I am Syrian and I work in Istanbul.',
    ],
    [
      'Bir şeye ihtiyacınız olursa söyleyin.',
      'إن احتجتم إلى شيء فقولوا.',
      'If you need anything, tell us.',
    ],
    [
      'Çok naziksiniz, teşekkürler.',
      'أنتم لطفاء جداً، شكراً.',
      'You are very kind, thank you.',
    ],
  ]),
  Dialog('At passport control', 'عند مراقبة الجوازات', [
    ['Pasaportunuz lütfen.', 'جواز سفركم من فضلكم.', 'Your passport, please.'],
    ['Buyurun.', 'تفضل.', 'Here you are.'],
    [
      'Türkiye\'ye neden geldiniz?',
      'لماذا جئتم إلى تركيا؟',
      'Why did you come to Turkey?',
    ],
    [
      'Turizm için geldim. Bir hafta kalacağım.',
      'جئت للسياحة. سأبقى أسبوعاً.',
      'I came for tourism. I will stay a week.',
    ],
    [
      'Hoş geldiniz, iyi tatiller.',
      'أهلاً بكم، عطلة سعيدة.',
      'Welcome, have a good holiday.',
    ],
  ]),
  Dialog('Reading: My morning', 'قراءة: صباحي', [
    [
      'Her sabah saat yedide kalkarım.',
      'أستيقظ كل صباح في السابعة.',
      'I get up every morning at seven.',
    ],
    [
      'Önce yüzümü yıkarım, sonra kahvaltı yaparım.',
      'أولاً أغسل وجهي ثم أتناول الفطور.',
      'First I wash my face, then I have breakfast.',
    ],
    [
      'Kahvaltıda peynir, zeytin ve çay olur.',
      'في الفطور يكون هناك جبن وزيتون وشاي.',
      'For breakfast there is cheese, olives and tea.',
    ],
    [
      'Saat sekizde evden çıkarım.',
      'أخرج من البيت في الثامنة.',
      'I leave the house at eight.',
    ],
    [
      'İşe otobüsle giderim.',
      'أذهب إلى العمل بالحافلة.',
      'I go to work by bus.',
    ],
  ]),
  Dialog('Reading: A trip to Istanbul', 'قراءة: رحلة إلى إسطنبول', [
    [
      'Geçen yaz ailemle İstanbul\'a gittik.',
      'الصيف الماضي ذهبنا مع عائلتي إلى إسطنبول.',
      'Last summer I went to Istanbul with my family.',
    ],
    [
      'Üç gün otelde kaldık.',
      'مكثنا ثلاثة أيام في الفندق.',
      'We stayed three days in a hotel.',
    ],
    [
      'Boğaz\'da vapurla gezdik.',
      'تجولنا في البوسفور بالعبّارة.',
      'We toured the Bosphorus by ferry.',
    ],
    [
      'Akşamları balık yedik.',
      'في المساء أكلنا السمك.',
      'In the evenings we ate fish.',
    ],
    [
      'Çok güzel bir tatildi.',
      'كانت عطلة جميلة جداً.',
      'It was a very nice holiday.',
    ],
  ]),
  Dialog('Reading: My family', 'قراءة: عائلتي', [
    [
      'Benim adım Ahmet. Yirmi sekiz yaşındayım.',
      'اسمي أحمد. عمري ثمانية وعشرون عاماً.',
      'My name is Ahmet. I am twenty-eight years old.',
    ],
    [
      'Ailem Gaziantep\'te yaşıyor.',
      'تعيش عائلتي في غازي عنتاب.',
      'My family lives in Gaziantep.',
    ],
    [
      'İki kardeşim var, bir ablam ve bir abim.',
      'لدي أخوان، أخت كبرى وأخ كبير.',
      'I have two siblings, an older sister and an older brother.',
    ],
    [
      'Annem öğretmen, babam doktor.',
      'أمي معلمة وأبي طبيب.',
      'My mother is a teacher, my father is a doctor.',
    ],
    [
      'Hafta sonları hep birlikte yemek yeriz.',
      'في عطل نهاية الأسبوع نأكل معاً دائماً.',
      'On weekends we always eat together.',
    ],
  ]),
  Dialog('Reading: Weather and clothes', 'قراءة: الطقس والملابس', [
    [
      'Bugün hava çok soğuk.',
      'الجو بارد جداً اليوم.',
      'The weather is very cold today.',
    ],
    ['Yarın yağmur yağacak.', 'ستمطر غداً.', 'It will rain tomorrow.'],
    [
      'Bu yüzden şemsiye ve kalın bir mont alıyorum.',
      'لهذا أشتري مظلة ومعطفاً سميكاً.',
      'So I am buying an umbrella and a thick coat.',
    ],
    [
      'Yazın ise sıcak oluyor, ince giyiniyoruz.',
      'أما في الصيف فيكون حاراً، فنلبس ملابس خفيفة.',
      'In summer it gets hot, so we dress lightly.',
    ],
  ]),
  Dialog('At the doctor', 'عند الطبيب', [
    [
      'Hoş geldiniz, neyiniz var?',
      'أهلاً بك، ما شكواك؟',
      'Welcome, what is wrong?',
    ],
    [
      'Üç gündür boğazım ağrıyor.',
      'منذ ثلاثة أيام وحلقي يؤلمني.',
      'My throat has hurt for three days.',
    ],
    ['Öksürüğünüz var mı?', 'هل عندك سعال؟', 'Do you have a cough?'],
    ['Evet, biraz öksürüyorum.', 'نعم، أسعل قليلاً.', 'Yes, I cough a little.'],
    [
      'Size bir ilaç yazıyorum. Çok su için.',
      'سأكتب لك دواءً. اشرب ماءً كثيراً.',
      'I am prescribing a medicine. Drink plenty of water.',
    ],
  ]),
  Dialog('Renting a flat', 'استئجار شقة', [
    [
      'İyi günler, kiralık daire arıyorum.',
      'يوم سعيد، أبحث عن شقة للإيجار.',
      'Good day, I am looking for a flat to rent.',
    ],
    [
      'İki odalı bir daire var, kirası altı bin lira.',
      'هناك شقة من غرفتين، إيجارها ستة آلاف ليرة.',
      'There is a two-room flat, the rent is six thousand lira.',
    ],
    ['Faturalar dahil mi?', 'هل الفواتير مشمولة؟', 'Are the bills included?'],
    [
      'Hayır, faturalar ayrı.',
      'لا، الفواتير منفصلة.',
      'No, the bills are separate.',
    ],
    [
      'Daireyi görebilir miyim?',
      'هل يمكنني رؤية الشقة؟',
      'Can I see the flat?',
    ],
  ]),
  Dialog('Asking for directions', 'السؤال عن الطريق', [
    [
      'Affedersiniz, metro istasyonu nerede?',
      'عفواً، أين محطة المترو؟',
      'Excuse me, where is the metro station?',
    ],
    [
      'Düz gidin, ikinci sokaktan sağa dönün.',
      'اذهب مباشرة ثم انعطف يميناً عند الشارع الثاني.',
      'Go straight, turn right at the second street.',
    ],
    ['Buradan uzak mı?', 'هل هي بعيدة من هنا؟', 'Is it far from here?'],
    [
      'Hayır, yürüyerek beş dakika.',
      'لا، خمس دقائق مشياً.',
      'No, five minutes on foot.',
    ],
    ['Çok teşekkür ederim.', 'شكراً جزيلاً.', 'Thank you very much.'],
  ]),
  Dialog('Calling a friend', 'مكالمة مع صديق', [
    [
      'Alo, Mehmet, nasılsın?',
      'ألو، محمد، كيف حالك؟',
      'Hello, Mehmet, how are you?',
    ],
    [
      'İyiyim, sen nasılsın? Uzun zamandır görüşmedik.',
      'بخير، وأنت؟ لم نلتق منذ زمن.',
      'Fine, and you? We have not met for a long time.',
    ],
    [
      'Bu akşam boş musun?',
      'هل أنت متفرغ هذا المساء؟',
      'Are you free this evening?',
    ],
    [
      'Evet, saat yedide buluşalım mı?',
      'نعم، هل نلتقي في السابعة؟',
      'Yes, shall we meet at seven?',
    ],
    ['Olur, görüşürüz.', 'اتفقنا، إلى اللقاء.', 'Agreed, see you.'],
  ]),
];

final List<Gq> _plusQuiz = [
  Gq(
    'Plural of araba (car)',
    'جمع araba (سيارة)',
    ['arabalarlar', 'arabalir', 'arabalar', 'arabaler'],
    2,
    'Back vowel a takes -lar: arabalar.',
    'الحركة الخلفية a تأخذ ‎-lar: arabalar.',
  ),
  Gq(
    'Plural of göz (eye)',
    'جمع göz (عين)',
    ['gözlar', 'gözler', 'gözlür', 'gözlerler'],
    1,
    'Front vowel ö takes -ler: gözler.',
    'الحركة الأمامية ö تأخذ ‎-ler: gözler.',
  ),
  Gq(
    'How do you say 30?',
    'كيف تقول 30؟',
    ['yirmi', 'otuz', 'kırk', 'on'],
    1,
    'otuz is 30.',
    'otuz تعني 30.',
  ),
  Gq(
    'How do you say 70?',
    'كيف تقول 70؟',
    ['doksan', 'yetmiş', 'altmış', 'seksen'],
    1,
    'yetmiş is 70.',
    'yetmiş تعني 70.',
  ),
  Gq(
    'Saat üç__ (at three)',
    'Saat üç__ (في الثالثة)',
    ['-ta', '-den', '-te', '-da'],
    2,
    'Three ends in ç, a hard consonant, so -te: üçte.',
    'تنتهي üç بحرف صلب ç فتأخذ ‎-te: üçte.',
  ),
  Gq(
    'Half past four',
    'الرابعة والنصف',
    ['dörtte', 'dört var', 'dört buçuk', 'dört çeyrek'],
    2,
    'buçuk means half: dört buçuk.',
    'buçuk تعني النصف: dört buçuk.',
  ),
  Gq(
    'What is this? (near me)',
    'ما هذا؟ (قريب مني)',
    ['Bu ne?', 'Kim?', 'Şu ne?', 'Nasıl?'],
    0,
    'bu means this: Bu ne?',
    'bu تعني هذا: Bu ne؟',
  ),
  Gq(
    'Those (they, far)',
    'أولئك (بعيد)',
    ['onlar', 'buna', 'şuna', 'bunlar'],
    0,
    'onlar means those or they.',
    'onlar تعني أولئك أو هم.',
  ),
  Gq(
    'Please come (formal, plural)',
    'تفضلوا (جمع/احترام)',
    ['gelme', 'geliyor', 'gelin', 'gel'],
    2,
    'Add -in to the stem: gelin.',
    'أضف ‎-in إلى الجذر: gelin.',
  ),
  Gq(
    'Do not look! (you)',
    'لا تنظر!',
    ['bak', 'bakıyor', 'bakın', 'bakma'],
    3,
    'The negative command adds -ma: bakma.',
    'أمر النهي يضيف ‎-ma: bakma.',
  ),
  Gq(
    'Which means "more expensive"?',
    'أيها تعني "أغلى"؟',
    ['çok ucuz', 'daha ucuz', 'en pahalı', 'daha pahalı'],
    3,
    'daha means more: daha pahalı.',
    'daha تعني أكثر: daha pahalı.',
  ),
  Gq(
    'Istanbul is the biggest',
    'إسطنبول هي الأكبر',
    ['büyükten', 'en büyük', 'daha büyük', 'çok küçük'],
    1,
    'en gives the superlative: en büyük.',
    'en تعطي التفضيل الأعلى: en büyük.',
  ),
  Gq(
    'Ben bugün okul__ gidiyorum.',
    'Ben bugün okul__ gidiyorum.',
    ['-da', '-dan', '-ın', '-a'],
    3,
    'Going to a place uses the dative -a: okula.',
    'الذهاب إلى مكان يستخدم ‎-a: okula.',
  ),
  Gq(
    'Ali___ kitabı (Ali\'s book)',
    'Ali___ kitabı (كتاب علي)',
    ['-de', '-ler', '-nin', '-yi'],
    2,
    'After a vowel the genitive is -nin: Ali\'nin.',
    'بعد الحركة تكون الإضافة ‎-nin: Ali\'nin.',
  ),
  Gq(
    'I want to eat',
    'أريد أن آكل',
    ['yemeliyim', 'yemek istiyorum', 'yiyorum', 'yedim'],
    1,
    'Infinitive plus istiyorum: yemek istiyorum.',
    'المصدر مع istiyorum: yemek istiyorum.',
  ),
  Gq(
    'I must go',
    'يجب أن أذهب',
    ['gidiyorum', 'gitmeliyim', 'gittim', 'gitmek istiyorum'],
    1,
    '-meli expresses obligation: gitmeliyim.',
    '‎-meli تعبّر عن الوجوب: gitmeliyim.',
  ),
  Gq(
    'I need water',
    'أحتاج إلى ماء',
    ['Su var', 'Su istemek', 'Su içiyorum', 'Suya ihtiyacım var'],
    3,
    'ihtiyacım var means "I need".',
    'ihtiyacım var تعني "أحتاج".',
  ),
  Gq(
    'Which is the polite request?',
    'أيها طلب مهذب؟',
    ['Yardım var.', 'Yardım yok.', 'Yardım eder misiniz?', 'Yardım et!'],
    2,
    '-er misiniz is a polite "would you".',
    '‎-er misiniz صيغة مهذبة تعني "هل تتفضل".',
  ),
  Gq(
    'Kitap__ iki tane (two books)',
    'Kitap__ iki tane (كتابان)',
    ['(no plural)', '-ler', '-lar iki', '-lar'],
    0,
    'After a number the noun stays singular.',
    'بعد العدد يبقى الاسم مفرداً.',
  ),
  Gq(
    'Bu ev şu ev__ büyük',
    'Bu ev şu ev__ büyük (أكبر من ذاك البيت)',
    ['-den', '-i', '-e', '-de'],
    0,
    'The thing compared takes -den: evden.',
    'المقارَن به يأخذ ‎-den: evden.',
  ),
  Gq(
    'Which means "yesterday"?',
    'أيها تعني "أمس"؟',
    ['dün', 'yarın', 'bugün', 'şimdi'],
    0,
    'dün is yesterday.',
    'dün تعني أمس.',
  ),
  Gq(
    'Which means "tomorrow"?',
    'أيها تعني "غداً"؟',
    ['dün', 'önce', 'sonra', 'yarın'],
    3,
    'yarın is tomorrow.',
    'yarın تعني غداً.',
  ),
  Gq(
    'Which means "open" (adjective)?',
    'أيها تعني "مفتوح"؟',
    ['açık', 'dolu', 'kapalı', 'boş'],
    0,
    'açık is open, kapalı is closed.',
    'açık مفتوح وkapalı مغلق.',
  ),
  Gq(
    'Which means "cheap"?',
    'أيها تعني "رخيص"؟',
    ['uzak', 'zor', 'pahalı', 'ucuz'],
    3,
    'ucuz is cheap.',
    'ucuz تعني رخيص.',
  ),
  Gq(
    'How do you say \'I am a student\'?',
    'كيف تقول «أنا طالب»؟',
    ['Ben öğrenciyim', 'Ben öğrenci', 'Sen öğrencisin', 'O öğrenci'],
    0,
    'The suffix -im marks I am: öğrenciyim.',
    'اللاحقة ‎-im تعني «أنا»: öğrenciyim.',
  ),
  Gq(
    'Which means \'you (singular) are a teacher\'?',
    'أيها تعني «أنت معلم»؟',
    ['Ben öğretmen', 'Sen öğretmensin', 'O öğretmen', 'Biz öğretmeniz'],
    1,
    '-sin marks you are: öğretmensin.',
    '‎-sin تعني «أنت»: öğretmensin.',
  ),
  Gq(
    'Which means \'we are at home\'?',
    'أيها تعني «نحن في البيت»؟',
    ['Evdesin', 'Evdeyim', 'Evdeyiz', 'Evdeler'],
    2,
    'Locative -de plus -yiz: evdeyiz.',
    'حالة المكان ‎-de مع ‎-yiz: evdeyiz.',
  ),
  Gq(
    'I have a car',
    'عندي سيارة',
    ['Araba yok', 'Arabası var', 'Arabayım', 'Arabam var'],
    3,
    'Possession -m plus var: arabam var.',
    'الملكية ‎-m مع var: arabam var.',
  ),
  Gq(
    'I do not have time',
    'ليس عندي وقت',
    ['Vaktim yok', 'Vaktim var', 'Vakit var', 'Vakti yok'],
    0,
    'yok means there is not: vaktim yok.',
    'yok تعني «لا يوجد»: vaktim yok.',
  ),
  Gq(
    'Which means \'my book\'?',
    'أيها تعني «كتابي»؟',
    ['kitabın', 'kitabım', 'kitabı', 'kitaplar'],
    1,
    '-ım is my; the p softens to b: kitabım.',
    '‎-ım تعني «ي»، وتلين p إلى b: kitabım.',
  ),
  Gq(
    'Which means \'your house\' (you singular)?',
    'أيها تعني «بيتك»؟',
    ['evim', 'evi', 'evin', 'evler'],
    2,
    '-in after a consonant: evin.',
    '‎-in بعد الحرف الساكن: evin.',
  ),
  Gq(
    'Which means \'in Istanbul\'?',
    'أيها تعني «في إسطنبول»؟',
    ['İstanbul\'dan', 'İstanbul\'a', 'İstanbul\'u', 'İstanbul\'da'],
    3,
    '-da marks location: İstanbul\'da.',
    '‎-da تدل على المكان: İstanbul\'da.',
  ),
  Gq(
    'Which means \'from Ankara\'?',
    'أيها تعني «من أنقرة»؟',
    ['Ankara\'dan', 'Ankara\'da', 'Ankara\'ya', 'Ankara\'nın'],
    0,
    '-dan marks from: Ankara\'dan.',
    '‎-dan تدل على «من»: Ankara\'dan.',
  ),
  Gq(
    'I am going to school',
    'أنا ذاهب إلى المدرسة',
    ['Okulda gidiyorum', 'Okula gidiyorum', 'Okuldan gidiyorum', 'Okul gittim'],
    1,
    'Dative -a for direction: okula.',
    'حالة الاتجاه ‎-a: okula.',
  ),
  Gq(
    'Yesterday I went to the market',
    'ذهبت أمس إلى السوق',
    [
      'Dün pazara gidiyorum',
      'Yarın pazara gittim',
      'Dün pazara gittim',
      'Dün pazara gideceğim',
    ],
    2,
    'Past tense -tim with dün: gittim.',
    'الماضي ‎-tim مع dün: gittim.',
  ),
  Gq(
    'Tomorrow I will travel',
    'سأسافر غداً',
    [
      'Yarın seyahat ettim',
      'Dün seyahat edeceğim',
      'Yarın seyahat ediyorum',
      'Yarın seyahat edeceğim',
    ],
    3,
    'Future -eceğim goes with yarın.',
    'المستقبل ‎-eceğim مع yarın.',
  ),
  Gq(
    'What does \'Nerede?\' ask?',
    'ماذا تسأل «Nerede؟»؟',
    ['Where', 'Who', 'When', 'How much'],
    0,
    'nerede means where.',
    'nerede تعني أين.',
  ),
  Gq(
    'What does \'Ne zaman?\' ask?',
    'ماذا تسأل «Ne zaman؟»؟',
    ['Where', 'When', 'Why', 'Which'],
    1,
    'ne zaman means when.',
    'ne zaman تعني متى.',
  ),
  Gq(
    'What does \'Kaç lira?\' ask?',
    'ماذا تسأل «Kaç lira؟»؟',
    ['Which lira', 'Where is the lira', 'How many lira', 'Who has lira'],
    2,
    'kaç means how many.',
    'kaç تعني كم.',
  ),
  Gq(
    'What does \'Neden?\' ask?',
    'ماذا تسأل «Neden؟»؟',
    ['Where', 'Who', 'How', 'Why'],
    3,
    'neden means why.',
    'neden تعني لماذا.',
  ),
  Gq(
    'Which means \'I cannot speak Turkish\'?',
    'أيها تعني «لا أستطيع التحدث بالتركية»؟',
    [
      'Türkçe konuşamıyorum',
      'Türkçe konuşuyorum',
      'Türkçe konuşmak istiyorum',
      'Türkçe konuştum',
    ],
    0,
    '-ama/-emez makes can not: konuşamıyorum.',
    '‎-ama تعني عدم القدرة: konuşamıyorum.',
  ),
  Gq(
    'Which means \'I can swim\'?',
    'أيها تعني «أستطيع السباحة»؟',
    ['Yüzmüyorum', 'Yüzebiliyorum', 'Yüzdüm', 'Yüzmeliyim'],
    1,
    '-ebil means can: yüzebiliyorum.',
    '‎-ebil تعني القدرة: yüzebiliyorum.',
  ),
  Gq(
    'Which means \'please sit\'?',
    'أيها تعني «تفضل بالجلوس»؟',
    ['Otur dedim', 'Oturdum', 'Oturun lütfen', 'Oturmuyor'],
    2,
    'Plural/polite command -un: oturun.',
    'أمر الجمع والاحترام ‎-un: oturun.',
  ),
  Gq(
    'Which means \'it is not big\'?',
    'أيها تعني «ليس كبيراً»؟',
    ['Büyük yok', 'Büyük mü', 'Büyük var', 'Büyük değil'],
    3,
    'değil negates a noun or adjective.',
    'değil تنفي الاسم أو الصفة.',
  ),
  Gq(
    'How do you make a question: \'Are you tired?\'',
    'كيف تسأل: «هل أنت متعب؟»',
    ['Yorgun musun?', 'Yorgun sun mu?', 'Yorgunsun?', 'Mu yorgun sun'],
    0,
    'The particle mı/mi/mu/mü comes after the word: yorgun musun.',
    'أداة السؤال mı/mi/mu/mü تأتي بعد الكلمة: yorgun musun.',
  ),
  Gq(
    'Which means \'because\'?',
    'أيها تعني «لأن»؟',
    ['ama', 'çünkü', 'veya', 've'],
    1,
    'çünkü means because.',
    'çünkü تعني لأن.',
  ),
  Gq(
    'Which means \'but\'?',
    'أيها تعني «لكن»؟',
    ['çünkü', 've', 'ama', 'için'],
    2,
    'ama means but.',
    'ama تعني لكن.',
  ),
  Gq(
    'Which means \'always\'?',
    'أيها تعني «دائماً»؟',
    ['hiçbir zaman', 'bazen', 'nadiren', 'her zaman'],
    3,
    'her zaman means always.',
    'her zaman تعني دائماً.',
  ),
];

final everyday = Pack(
  'tr3',
  'Everyday Turkish',
  'التركية اليومية',
  'Own knowledge. Everyday words, travel and daily phrases.',
  _plusSounds,
  _plusLessons,
  _plusDialogues,
  extraWords,
  _plusQuiz,
);
