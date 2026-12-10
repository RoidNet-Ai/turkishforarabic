import 'model.dart';

/// Course 3: Everyday Turkish. The situations a newcomer actually meets:
/// the market, the taxi, the pharmacy, the landlord, the phone, the airport.

final everydayLessons = parseLessons('''
=== lesson
title|Small talk with a neighbour|حديث مع الجار
unit|9|في الحي|Around the neighbourhood
en|Turkish small talk starts with a state, not a question: "Hoş geldiniz", "Kolay gelsin" (easy work to you), "Afiyet olsun" (enjoy your meal).
en|The usual exchange is short: Nasılsınız? İyiyim, siz nasılsınız? Then a wish: İyi günler, görüşürüz.
en|Say the neighbour's name with Bey (Mr) or Hanım (Mrs): Ahmet Bey, Ayşe Hanım. This is polite without being formal.
ar|الحديث العابر يبدأ بحال لا بسؤال: Hoş geldiniz، وKolay gelsin (يعينك الله على عملك)، وAfiyet olsun (بالهناء والشفاء).
ar|التبادل قصير: Nasılsınız? İyiyim, siz nasılsınız? ثم أمنية: İyi günler, görüşürüz.
ar|نادِ الجار باسمه مع Bey (السيد) أو Hanım (السيدة): Ahmet Bey، Ayşe Hanım. هذا مؤدب بلا تكلف.
tb|Kolay gelsin|to someone working|يعينك الله
tb|Afiyet olsun|to someone eating|بالهناء والشفاء
tb|Geçmiş olsun|to someone sick|شفاك الله
tb|İyi günler|general goodbye|طاب يومك
ex|Kolay gelsin komşu!|يعينك الله يا جار!|Easy work, neighbour!
ex|Afiyet olsun, çok güzel görünüyor.|بالهناء، يبدو لذيذاً جداً.|Enjoy, it looks very good.
ex|Nasılsınız Ahmet Bey?|كيف حالك يا سيد أحمد؟|How are you, Mr Ahmet?
ex|İyi günler, görüşürüz.|طاب يومك، نتلاقى.|Good day, see you.
tip|Kolay gelsin is said to anyone working, from a shopkeeper to a colleague. It costs nothing and opens every door.|‎Kolay gelsin تُقال لكل من يعمل، من البائع إلى الزميل. لا تكلف شيئاً وتفتح كل الأبواب.
=== lesson
title|At the market: prices and bargaining|في السوق: الأسعار والمساومة
unit|9|في الحي|Around the neighbourhood
en|Ask the price with Ne kadar? or Kaç lira? The answer is a number plus lira, and the noun stays singular: iki kilo domates.
en|Bargaining is normal in a bazaar, not in a supermarket: Biraz indirim yapar mısınız? (Can you give a small discount?)
en|Useful answers: çok pahalı (too expensive), tamam (fine), olur (that works), son fiyat ne? (what is your last price?).
ar|اسأل عن السعر بـNe kadar? أو Kaç lira? والجواب عدد مع lira والاسم مفرد: iki kilo domates.
ar|المساومة عادية في البازار لا في السوق الكبير: Biraz indirim yapar mısınız? (هل تعمل خصماً صغيراً؟)
ar|أجوبة مفيدة: çok pahalı (غالٍ جداً)، tamam (حسناً)، olur (يناسب)، son fiyat ne? (ما آخر سعر؟)
tb|Ne kadar?|how much|كم؟
tb|indirim|discount|خصم
tb|kilo|kilo|كيلو
tb|taze|fresh|طازج
ex|Bu domates ne kadar?|بكم هذه الطماطم؟|How much are these tomatoes?
ex|Biraz indirim yapar mısınız?|هل تعمل خصماً صغيراً؟|Could you give a small discount?
ex|Çok pahalı, başka yerde daha ucuz.|غالٍ جداً، في مكان آخر أرخص.|Too expensive, it is cheaper elsewhere.
ex|İki kilo lütfen, taze olsun.|كيلوان من فضلك، وليكن طازجاً.|Two kilos please, and make it fresh.
tip|Say the number, then the unit: iki kilo, yarım kilo, bir demet (a bunch).|قل العدد ثم الوحدة: iki kilo، yarım kilo، bir demet (حزمة).
=== lesson
title|Taxi and directions|التاكسي والاتجاهات
unit|9|في الحي|Around the neighbourhood
en|Tell the driver the place with the dative: Havalimanına lütfen (to the airport, please). Add the street: Atatürk Caddesi'ne.
en|Directions: düz git (go straight), sağa dön (turn right), sola dön (turn left), burada dur (stop here), geri dön (turn back).
en|Ask about the fare and the meter: Ne kadar tutar? (how much will it be?), taksimetre açık mı? (is the meter on?)
ar|قل للسائق المكان بحالة الاتجاه: Havalimanına lütfen (إلى المطار من فضلك). وأضف الشارع: Atatürk Caddesi'ne.
ar|الاتجاهات: düz git (امشِ مستقيماً)، sağa dön (انعطف يميناً)، sola dön (انعطف يساراً)، burada dur (توقف هنا)، geri dön (ارجع).
ar|اسأل عن الأجرة والعداد: Ne kadar tutar? (كم ستكلف؟)، taksimetre açık mı? (هل العداد يعمل؟)
tb|sağa|to the right|يميناً
tb|sola|to the left|يساراً
tb|düz|straight|مستقيماً
tb|dur|stop|توقف
ex|Havalimanına lütfen, acelem var.|إلى المطار من فضلك، أنا مستعجل.|To the airport please, I am in a hurry.
ex|Burada durun lütfen.|توقفوا هنا من فضلكم.|Stop here, please.
ex|Ne kadar tutar?|كم ستكلف؟|How much will it be?
ex|Sola dönün, sonra düz gidin.|انعطفوا يساراً ثم امشوا مستقيماً.|Turn left, then go straight.
tip|The dative -e/-a on the place name is what makes it a destination: havalimanı-na, otogar-a.|حالة الاتجاه -e/-a على اسم المكان هي ما يجعله وجهة: havalimanı-na، otogar-a.
=== lesson
title|Restaurant and café|المطعم والمقهى
unit|9|في الحي|Around the neighbourhood
en|Order with the object plus lütfen: Bir çorba lütfen. Or ask: Menüyü görebilir miyim? (May I see the menu?)
en|Say how you want it: az pişmiş (rare), iyi pişmiş (well done), acısız (not spicy), şekersiz (without sugar), sade (plain).
en|To finish: Hesabı alabilir miyim? (May I have the bill?) A tip is called bahşiş and is optional.
ar|اطلب المفعول مع lütfen: Bir çorba lütfen. أو اسأل: Menüyü görebilir miyim? (هل يمكنني رؤية القائمة؟)
ar|قل كيف تريده: az pişmiş (غير مطبوخ جيداً)، iyi pişmiş (مطبوخ جيداً)، acısız (غير حار)، şekersiz (بلا سكر)، sade (سادة).
ar|للإنهاء: Hesabı alabilir miyim? (هل يمكنني أخذ الحساب؟) والإكرامية تُسمى bahşiş وهي اختيارية.
tb|menü|menu|قائمة
tb|hesap|bill|الحساب
tb|acısız|not spicy|غير حار
tb|bahşiş|tip|إكرامية
ex|Menüyü görebilir miyim?|هل يمكنني رؤية القائمة؟|May I see the menu?
ex|Izgara tavuk, acısız lütfen.|دجاج مشوي، غير حار من فضلك.|Grilled chicken, not spicy please.
ex|Hesabı alabilir miyim?|هل يمكنني الحصول على الحساب؟|May I have the bill?
ex|Çok lezzetliydi, teşekkürler.|كان لذيذاً جداً، شكراً.|It was very delicious, thank you.
tip|In a café you pay at the counter (kasada) more often than at the table.|في المقهى تدفع عند الصندوق (kasada) أكثر من الطاولة.
=== lesson
title|Pharmacy and symptoms|الصيدلية والأعراض
unit|10|الأوراق والمواعيد|Paperwork and appointments
en|Say the symptom with a possessive ending: başım ağrıyor (my head hurts), karnım ağrıyor, ateşim var (I have a fever), öksürüyorum (I am coughing).
en|Ask for medicine: Ağrı kesici var mı? (Do you have a painkiller?) Reçetesiz alabilir miyim? (Can I get it without a prescription?)
en|Dosage: günde iki kere (twice a day), yemekten sonra (after food), tok karnına (on a full stomach).
ar|قل العَرَض مع لاحقة الملكية: başım ağrıyor (رأسي يؤلمني)، karnım ağrıyor، ateşim var (عندي حمى)، öksürüyorum (أسعل).
ar|اطلب الدواء: Ağrı kesici var mı? (هل يوجد مسكّن؟) Reçetesiz alabilir miyim? (هل آخذه بلا وصفة؟)
ar|الجرعة: günde iki kere (مرتين يومياً)، yemekten sonra (بعد الطعام)، tok karnına (على معدة ممتلئة).
tb|ağrı kesici|painkiller|مسكّن
tb|reçete|prescription|وصفة
tb|günde iki kere|twice a day|مرتين يومياً
tb|alerji|allergy|حساسية
ex|Başım çok ağrıyor.|رأسي يؤلمني كثيراً.|My head hurts a lot.
ex|Ağrı kesici var mı?|هل يوجد مسكّن؟|Do you have a painkiller?
ex|Reçetesiz alabilir miyim?|هل يمكنني أخذه بلا وصفة؟|Can I get it without a prescription?
ex|Günde iki kere, yemekten sonra.|مرتين يومياً، بعد الطعام.|Twice a day, after food.
tip|Başım ağrıyor is "my head hurts", not "I have a headache". The body part carries the possessive.|‎Başım ağrıyor تعني «رأسي يؤلمني» لا «عندي صداع». عضو الجسم يحمل لاحقة الملكية.
=== lesson
title|Renting a flat|استئجار شقة
unit|10|الأوراق والمواعيد|Paperwork and appointments
en|Words you will hear: kira (rent), depozito (deposit), aidat (building fee), eşyalı (furnished), boş (empty), kontrat (contract).
en|Ask: Aylık kira ne kadar? Faturalar dahil mi? Kaç aylık depozito? Ne zaman taşınabilirim?
en|The contract is imzalamak (to sign): Kontratı imzalayabiliriz (we can sign the contract).
ar|كلمات ستسمعها: kira (إيجار)، depozito (تأمين)، aidat (رسوم العمارة)، eşyalı (مفروشة)، boş (فارغة)، kontrat (عقد).
ar|اسأل: Aylık kira ne kadar? Faturalar dahil mi? Kaç aylık depozito? Ne zaman taşınabilirim؟
ar|العقد يُوقَّع بـimzalamak: Kontratı imzalayabiliriz (يمكننا توقيع العقد).
tb|kira|rent|إيجار
tb|depozito|deposit|تأمين
tb|aidat|building fee|رسوم العمارة
tb|eşyalı|furnished|مفروشة
ex|Aylık kira ne kadar?|كم الإيجار الشهري؟|How much is the monthly rent?
ex|Faturalar dahil mi?|هل الفواتير مشمولة؟|Are the bills included?
ex|Daire eşyalı mı?|هل الشقة مفروشة؟|Is the flat furnished?
ex|Kontratı yarın imzalayabiliriz.|يمكننا توقيع العقد غداً.|We can sign the contract tomorrow.
tip|Aidat is the monthly building fee and is separate from rent. Ask about it before you agree.|‎Aidat هي رسوم العمارة الشهرية وهي منفصلة عن الإيجار. اسأل عنها قبل الموافقة.
=== lesson
title|Bank and paperwork|البنك والأوراق
unit|10|الأوراق والمواعيد|Paperwork and appointments
en|At the bank: hesap açmak (to open an account), para yatırmak (to deposit), para çekmek (to withdraw), havale (transfer).
en|Ask: Hesap açmak istiyorum. Hangi belgeler gerekiyor? (Which documents are needed?)
en|At the post office (PTT): kargo göndermek (to send a parcel), pul (stamp), adres (address).
ar|في البنك: hesap açmak (فتح حساب)، para yatırmak (إيداع)، para çekmek (سحب)، havale (حوالة).
ar|اسأل: Hesap açmak istiyorum. Hangi belgeler gerekiyor? (أي مستندات مطلوبة؟)
ar|في البريد (PTT): kargo göndermek (إرسال طرد)، pul (طابع)، adres (عنوان).
tb|hesap açmak|to open an account|فتح حساب
tb|para çekmek|to withdraw|سحب
tb|havale|transfer|حوالة
tb|belge|document|مستند
ex|Hesap açmak istiyorum.|أريد فتح حساب.|I want to open an account.
ex|Hangi belgeler gerekiyor?|أي مستندات مطلوبة؟|Which documents are needed?
ex|Para çekmek istiyorum.|أريد سحب مال.|I want to withdraw money.
ex|Bu adrese kargo göndereceğim.|سأرسل طرداً إلى هذا العنوان.|I will send a parcel to this address.
tip|Belge is the general word for a document; kimlik is your ID card.|‎Belge كلمة عامة للمستند، وkimlik بطاقة هويتك.
=== lesson
title|Phone calls and appointments|المكالمات والمواعيد
unit|11|السفر والطوارئ|Travel and emergencies
en|A call starts with Alo. Say who you are with Ben ... and ask for someone: Ayşe Hanım orada mı?
en|If the line is busy: meşgul. If nobody answers: cevap vermiyor. Leave a message: mesaj bırakabilir miyim?
en|Make an appointment: Randevu almak istiyorum. Yarın saat üç uygun mu? (Is three tomorrow suitable?)
ar|المكالمة تبدأ بـAlo. قل من أنت بـBen ... واسأل عن أحد: Ayşe Hanım orada mı؟
ar|إذا كان الخط مشغولاً: meşgul. وإذا لم يجب أحد: cevap vermiyor. واترك رسالة: mesaj bırakabilir miyim؟
ar|خذ موعداً: Randevu almak istiyorum. Yarın saat üç uygun mu? (هل الثالثة غداً مناسبة؟)
tb|randevu|appointment|موعد
tb|meşgul|busy|مشغول
tb|mesaj bırakmak|to leave a message|ترك رسالة
tb|uygun|suitable|مناسب
ex|Alo, ben Ahmet. Müsait misiniz?|آلو، أنا أحمد. هل أنتم متفرغون؟|Hello, I am Ahmet. Are you free?
ex|Randevu almak istiyorum.|أريد أخذ موعد.|I would like an appointment.
ex|Yarın saat üç uygun mu?|هل الثالثة غداً مناسبة؟|Is three tomorrow suitable?
ex|Mesaj bırakabilir miyim?|هل يمكنني ترك رسالة؟|May I leave a message?
tip|Randevu is used for a doctor, a hairdresser and a meeting, but not for a restaurant table, which is rezervasyon.|‎Randevu تُستخدم للطبيب والحلاق والاجتماع، لا لطاولة مطعم، فذلك rezervasyon.
=== lesson
title|Airport and passport control|المطار والجوازات
unit|11|السفر والطوارئ|Travel and emergencies
en|At the airport: uçuş (flight), kalkış (departure), iniş (landing), biniş kartı (boarding pass), bagaj (luggage).
en|Questions you will hear: Pasaportunuz var mı? Ne kadar kalacaksınız? (How long will you stay?) Seyahat amacınız ne? (Purpose of travel?)
en|Answers: Turist olarak geliyorum. Bir hafta kalacağım. Otelde kalıyorum.
ar|في المطار: uçuş (رحلة جوية)، kalkış (إقلاع)، iniş (هبوط)، biniş kartı (بطاقة صعود)، bagaj (أمتعة).
ar|أسئلة ستسمعها: Pasaportunuz var mı? Ne kadar kalacaksınız؟ (كم ستبقى؟) Seyahat amacınız ne؟ (غرض السفر؟)
ar|الأجوبة: Turist olarak geliyorum. Bir hafta kalacağım. Otelde kalıyorum.
tb|uçuş|flight|رحلة
tb|kalkış|departure|إقلاع
tb|bagaj|luggage|أمتعة
tb|pasaport kontrolü|passport control|مراقبة الجوازات
ex|Uçuşum saat ikide.|رحلتي في الثانية.|My flight is at two.
ex|Bir hafta kalacağım.|سأبقى أسبوعاً.|I will stay one week.
ex|Turist olarak geliyorum.|آتي كسائح.|I am coming as a tourist.
ex|Bagajım nerede?|أين أمتعتي؟|Where is my luggage?
tip|Answer the officer briefly and exactly. Short answers are polite here.|أجب الموظف باختصار ودقة. الإجابات القصيرة مؤدبة هنا.
=== lesson
title|Emergencies and asking for help|الطوارئ وطلب المساعدة
unit|11|السفر والطوارئ|Travel and emergencies
en|The emergency numbers are 112 for an ambulance and 155 for the police.
en|Shout for help with İmdat! or Yardım edin! (Help me!) Say what happened: Arabam bozuldu (my car broke down), Yangın var (there is a fire).
en|Ask for a doctor or an ambulance: Doktor çağırın! Ambulans çağırın! Then say where you are: ... Caddesi'ndeyim.
ar|أرقام الطوارئ ١١٢ للإسعاف و١٥٥ للشرطة.
ar|اطلب المساعدة بـİmdat! أو Yardım edin! وقل ما حدث: Arabam bozuldu (تعطلت سيارتي)، Yangın var (هناك حريق).
ar|اطلب طبيباً أو إسعافاً: Doktor çağırın! Ambulans çağırın! ثم قل مكانك: ... Caddesi'ndeyim.
tb|112|ambulance|الإسعاف
tb|155|police|الشرطة
tb|yardım|help|مساعدة
tb|kaza|accident|حادث
ex|Yardım edin lütfen!|ساعدوني من فضلكم!|Help me please!
ex|Ambulans çağırın!|اتصلوا بالإسعاف!|Call an ambulance!
ex|Bir kaza oldu.|حدث حادث.|There was an accident.
ex|Atatürk Caddesi'ndeyim.|أنا في جادة أتاتورك.|I am on Atatürk Avenue.
tip|Keep the emergency sentence short and give the street name with -de: ... Caddesi'ndeyim.|اجعل جملة الطوارئ قصيرة وأعطِ اسم الشارع مع -de: ... Caddesi'ndeyim.
''');

final everydayDialogs = <Dialog>[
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

final everydayWords = parseWords('''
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
nakit|نقد|cash|shop
kart|بطاقة|card|shop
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
indirim|خصم|discount|shop|Biraz indirim yapar mısınız?|هل تعمل خصماً صغيراً؟
son fiyat|آخر سعر|last price|shop|Son fiyat ne?|ما آخر سعر؟
kasa|صندوق الدفع|checkout|shop|Kasada ödüyorum.|أدفع عند الصندوق.
fiş|إيصال|receipt|shop|Fişi saklayın.|احفظوا الإيصال.
poşet|كيس|bag|shop|Poşet ister misiniz?|أتريدون كيساً؟
taze|طازج|fresh|shop|Taze mi bu?|هل هذا طازج؟
bozuk|معطل، تالف|faulty|shop|Telefon bozuk çıktı.|الهاتف ظهر معطلاً.
değiştirmek|أن يستبدل|to exchange|shop|Değiştirebilir miyim?|هل يمكنني الاستبدال؟
beden|مقاس|size|shop|Büyük beden var mı?|هل يوجد مقاس كبير؟
denemek|أن يقيس، أن يجرب|to try on|shop|Deneyebilir miyim?|هل يمكنني القياس؟
taksimetre|عداد التاكسي|taxi meter|transport|Taksimetre açık mı?|هل العداد يعمل؟
durak|موقف|stop|transport|Hangi durakta ineyim?|في أي موقف أنزل؟
biniş|صعود|boarding|transport|Biniş başladı.|بدأ الصعود.
aktarma|تبديل|transfer|transport|Bir aktarma var.|هناك تبديل واحد.
sefer|رحلة (باص/قطار)|service, trip|transport|Son sefer saat onda.|آخر رحلة في العاشرة.
menü|قائمة الطعام|menu|food|Menüyü görebilir miyim?|هل يمكنني رؤية القائمة؟
acı|حار|spicy|food|Çok acı olmasın.|لا يكن حاراً جداً.
ızgara|مشوي|grill|food|Izgara tavuk istiyorum.|أريد دجاجاً مشوياً.
tatlı menü|قائمة الحلويات|dessert menu|food|Tatlı menü var mı?|هل توجد قائمة حلويات؟
bahşiş|إكرامية|tip|food|Bahşiş dahil mi?|هل الإكرامية مشمولة؟
rezervasyon|حجز|reservation|food|Rezervasyon yaptırdım.|عملت حجزاً.
paket|طلب سفري|takeaway|food|Paket olsun lütfen.|ليكن سفرياً من فضلك.
ağrı kesici|مسكّن|painkiller|health|Ağrı kesici var mı?|هل يوجد مسكّن؟
ateşim var|عندي حمى|I have a fever|health|Dün ateşim vardı.|كانت عندي حمى أمس.
öksürüyorum|أسعل|I am coughing|health|Geceden beri öksürüyorum.|أسعل منذ الليلة.
alerji|حساسية|allergy|health|Fıstığa alerjim var.|عندي حساسية من الفستق.
tok karnına|على معدة ممتلئة|on a full stomach|health|Tok karnına alın.|خذه على معدة ممتلئة.
günde iki kere|مرتين يومياً|twice a day|health|Günde iki kere için.|اشربه مرتين يومياً.
kontrol|فحص|check-up|health|Kontrol randevum var.|لدي موعد فحص.
depozito|تأمين|deposit|home|İki aylık depozito istiyor.|يطلب تأمين شهرين.
aidat|رسوم العمارة|building fee|home|Aidat ne kadar?|كم رسوم العمارة؟
eşyalı|مفروشة|furnished|home|Eşyalı bir daire arıyorum.|أبحث عن شقة مفروشة.
kontrat|عقد|contract|home|Kontratı imzaladık.|وقعنا العقد.
taşınmak|أن ينتقل|to move house|home|Gelecek ay taşınıyorum.|أنتقل الشهر القادم.
kombi|سخان غاز|gas boiler|home|Kombi çalışmıyor.|السخان لا يعمل.
elektrik|كهرباء|electricity|home|Elektrik kesildi.|انقطعت الكهرباء.
su faturası|فاتورة الماء|water bill|home|Su faturasını ödedim.|دفعت فاتورة الماء.
hesap açmak|فتح حساب|to open an account|bank|Hesap açmak istiyorum.|أريد فتح حساب.
para yatırmak|إيداع مال|to deposit|bank|Para yatıracağım.|سأودع مالاً.
para çekmek|سحب مال|to withdraw|bank|Para çekmek istiyorum.|أريد سحب مال.
havale|حوالة|transfer|bank|Havale yaptım.|أجريت حوالة.
belge|مستند|document|bank|Hangi belgeler gerekli?|أي مستندات مطلوبة؟
imza|توقيع|signature|bank|Buraya imza atın.|وقّعوا هنا.
kargo|شحنة|parcel|bank|Kargo ne zaman gelir?|متى تصل الشحنة؟
randevu|موعد|appointment|phone|Randevu almak istiyorum.|أريد أخذ موعد.
meşgul|مشغول|busy|phone|Hat meşgul.|الخط مشغول.
mesaj bırakmak|ترك رسالة|to leave a message|phone|Mesaj bırakabilir miyim?|هل يمكنني ترك رسالة؟
uygun|مناسب|suitable|phone|Saat üç uygun mu?|هل الثالثة مناسبة؟
numarayı aramak|الاتصال برقم|to dial a number|phone|Bu numarayı arıyorum.|أتصل بهذا الرقم.
kalkış|إقلاع|departure|travel2|Kalkış saat kaçta?|متى الإقلاع؟
biniş kartı|بطاقة صعود|boarding pass|travel2|Biniş kartım nerede?|أين بطاقة صعودي؟
bagaj|أمتعة|luggage|travel2|Bagajım kayboldu.|ضاعت أمتعتي.
pasaport kontrolü|مراقبة الجوازات|passport control|travel2|Pasaport kontrolü uzun.|مراقبة الجوازات طويلة.
seyahat amacı|غرض السفر|purpose of travel|travel2|Seyahat amacınız ne?|ما غرض سفركم؟
otel rezervasyonu|حجز فندق|hotel booking|travel2|Otel rezervasyonum var.|لدي حجز فندق.
yardım|مساعدة|help|emerg|Yardım edin lütfen!|ساعدوني من فضلكم!
acil|طارئ|emergency|emerg|Acil servis nerede?|أين الطوارئ؟
kaza|حادث|accident|emerg|Bir kaza oldu.|حدث حادث.
yangın|حريق|fire|emerg|Yangın var!|هناك حريق!
ambulans|إسعاف|ambulance|emerg|Ambulans çağırın!|اتصلوا بالإسعاف!
kayıp|مفقود|lost|emerg|Telefonum kayıp.|هاتفي مفقود.
''');

final everydayQuiz = <Gq>[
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
  ...parseQuiz('''
q|What do you say to someone who is working?|ماذا تقول لمن يعمل؟|Kolay gelsin~Afiyet olsun~Geçmiş olsun~İyi geceler|0|Kolay gelsin wishes them an easy job.|‎Kolay gelsin تتمنى له عملاً سهلاً.
q|What do you say to someone who is eating?|ماذا تقول لمن يأكل؟|Afiyet olsun~Kolay gelsin~Geçmiş olsun~Hoş geldiniz|0|Afiyet olsun is said before or during a meal.|‎Afiyet olsun تُقال قبل الطعام أو أثنائه.
q|What do you say to someone who is sick?|ماذا تقول لمن هو مريض؟|Geçmiş olsun~Kolay gelsin~Afiyet olsun~İyi yolculuklar|0|Geçmiş olsun means get well soon.|‎Geçmiş olsun تعني شفاك الله.
q|How do you address a man politely?|كيف تنادي رجلاً بأدب؟|Ahmet Bey~Ahmet Hanım~Ahmet amca~Ahmet sen|0|Bey follows a man's name.|‎Bey تتبع اسم الرجل.
q|How do you address a woman politely?|كيف تنادي امرأة بأدب؟|Ayşe Hanım~Ayşe Bey~Ayşe teyze~Ayşe sen|0|Hanım follows a woman's name.|‎Hanım تتبع اسم المرأة.
q|"How much is this?" at the market|«بكم هذا؟» في السوق|Bu ne kadar?~Bu kim?~Bu nerede?~Bu kaç kişi?|0|ne kadar asks the price.|‎ne kadar تسأل عن السعر.
q|Ask for a small discount|اطلب خصماً صغيراً|Biraz indirim yapar mısınız?~Biraz daha alır mısınız?~Biraz bekler misiniz?~Biraz indirim var mı siz?|0|indirim yapmak is to give a discount.|‎indirim yapmak أن يعطي خصماً.
q|"Two kilos of tomatoes"|«كيلوان من الطماطم»|İki kilo domates~İki kilo domatesler~İki kilolar domates~İki domates kilo|0|The noun stays singular after a number.|الاسم يبقى مفرداً بعد العدد.
q|Tell the driver "to the airport"|قل للسائق «إلى المطار»|Havalimanına~Havalimanında~Havalimanından~Havalimanı|0|The goal takes the dative: havalimanı-na.|الغاية تأخذ حالة الاتجاه: havalimanı-na.
q|"Turn right"|«انعطف يميناً»|Sağa dönün~Sağda dönün~Sağdan dönün~Sağ dönün|0|Direction of movement takes the dative: sağ-a.|اتجاه الحركة يأخذ حالة الاتجاه: sağ-a.
q|"Stop here, please"|«توقف هنا من فضلك»|Burada durun lütfen~Buraya durun lütfen~Buradan durun lütfen~Dur burada lütfen|0|The place takes the locative: burada.|المكان يأخذ لاحقة المكان: burada.
q|"How much will it cost?" in a taxi|«كم ستكلف؟» في التاكسي|Ne kadar tutar?~Ne kadar var?~Kaç tane?~Ne zaman?|0|tutmak is used for a price or a total.|‎tutmak تُستعمل للسعر أو المجموع.
q|"May I see the menu?"|«هل يمكنني رؤية القائمة؟»|Menüyü görebilir miyim?~Menüyü görüyor muyum?~Menü görebilir miyim?~Menüyü gördüm mü?|0|Definite object with -yü plus -abilir miyim.|مفعول معرف بـ-yü مع -abilir miyim.
q|"Not spicy, please"|«غير حار من فضلك»|Acısız lütfen~Acı lütfen~Acılı olsun~Çok acı lütfen|0|-sız means without: acı-sız.|‎-sız تعني «بدون»: acı-sız.
q|"May I have the bill?"|«هل يمكنني الحصول على الحساب؟»|Hesabı alabilir miyim?~Hesap alabilir miyim?~Hesabı alıyorum mu?~Hesabı veriyor muyum?|0|The definite object takes -ı: hesab-ı.|المفعول المعرّف يأخذ -ı: hesab-ı.
q|"My head hurts"|«رأسي يؤلمني»|Başım ağrıyor~Baş ağrıyorum~Başım ağrı~Başım ağrıyorsun|0|The body part takes the possessive: baş-ım.|عضو الجسم يأخذ لاحقة الملكية: baş-ım.
q|"Do you have a painkiller?"|«هل يوجد مسكّن؟»|Ağrı kesici var mı?~Ağrı kesici yok mu?~Ağrı kesici nerede?~Ağrı kesici kim?|0|var mı asks whether something exists.|‎var mı تسأل عن وجود شيء.
q|"Twice a day"|«مرتين يومياً»|Günde iki kere~Gün iki kere~Günde iki kere var~İki günde kere|0|günde means "in a day".|‎günde تعني «في اليوم».
q|"Is the flat furnished?"|«هل الشقة مفروشة؟»|Daire eşyalı mı?~Daire eşya mı?~Daire eşyalar mı?~Dairede eşya var mı?|0|eşyalı is the adjective furnished.|‎eşyalı صفة تعني مفروشة.
q|"Are the bills included?"|«هل الفواتير مشمولة؟»|Faturalar dahil mi?~Faturalar var mı?~Fatura dahil mi var?~Faturalar ne kadar?|0|dahil means included.|‎dahil تعني مشمول.
q|"I want to open an account"|«أريد فتح حساب»|Hesap açmak istiyorum~Hesap açıyorum istiyorum~Hesabı açmak istiyorum~Hesap açmak istiyor|0|The infinitive comes before istiyorum.|المصدر يأتي قبل istiyorum.
q|"I would like an appointment"|«أريد أخذ موعد»|Randevu almak istiyorum~Randevu alıyorum istiyorum~Randevuyu almak istiyor~Randevu istiyorum almak|0|randevu almak is the fixed phrase.|‎randevu almak عبارة ثابتة.
q|At passport control: "I will stay one week"|في الجوازات: «سأبقى أسبوعاً»|Bir hafta kalacağım~Bir hafta kalıyorum~Bir hafta kaldım~Bir hafta kalırım|0|The future -acak for a plan.|المستقبل -acak للخطة.
q|Emergency: "Call an ambulance!"|طوارئ: «اتصلوا بالإسعاف!»|Ambulans çağırın!~Ambulans çağır!~Ambulans geliyor!~Ambulans nerede?|0|The plural imperative is polite and urgent: çağır-ın.|الأمر بالجمع مؤدب وملح: çağır-ın.
q|"Help me, please!"|«ساعدوني من فضلكم!»|Yardım edin lütfen!~Yardım ederim lütfen!~Yardım ediyorum lütfen!~Yardım et lütfen siz!|0|yardım etmek, imperative plural: yardım edin.|‎yardım etmek، والأمر بالجمع: yardım edin.
'''),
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

final phrases = [
  ...parsePhrases('ph_basic', '''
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
Bir dakika lütfen.|لحظة واحدة من فضلك.|One moment, please.
Affedersiniz, anlamadım.|عذراً، لم أفهم.|Excuse me, I did not understand.
Yavaş konuşabilir misiniz?|هل يمكنكم الكلام ببطء؟|Could you speak slowly?
Bunu tekrar söyler misiniz?|هل تعيدون ذلك؟|Could you say that again?
Nasıl yazılır?|كيف يُكتب؟|How is it written?
Ne demek?|ماذا يعني؟|What does it mean?
Türkçe bilmiyorum.|لا أعرف التركية.|I do not know Turkish.
Biraz Türkçe biliyorum.|أعرف قليلاً من التركية.|I know a little Turkish.
İngilizce konuşuyor musunuz?|هل تتكلمون الإنجليزية؟|Do you speak English?
Arapça konuşabilir miyiz?|هل يمكننا التكلم بالعربية؟|Can we speak Arabic?
'''),
  ...parsePhrases('ph_eat', '''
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
Menüyü görebilir miyim?|هل يمكنني رؤية القائمة؟|May I see the menu?
Ne tavsiye edersiniz?|بماذا تنصحون؟|What do you recommend?
Acısız olsun lütfen.|ليكن غير حار من فضلك.|Not spicy, please.
Bir bardak su lütfen.|كوب ماء من فضلك.|A glass of water, please.
Hesabı alabilir miyim?|هل يمكنني الحصول على الحساب؟|May I have the bill?
Çok lezzetliydi.|كان لذيذاً جداً.|It was delicious.
Paket olsun lütfen.|ليكن سفرياً من فضلك.|Takeaway, please.
Tatlı var mı?|هل توجد حلويات؟|Do you have dessert?
Şekersiz lütfen.|بدون سكر من فضلك.|Without sugar, please.
Doydum, teşekkürler.|شبعت، شكراً.|I am full, thank you.
'''),
  ...parsePhrases('ph_move', '''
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
Havalimanına lütfen.|إلى المطار من فضلك.|To the airport, please.
Burada durun lütfen.|توقفوا هنا من فضلك.|Stop here, please.
Ne kadar tutar?|كم ستكلف؟|How much will it cost?
Hangi otobüs gidiyor?|أي باص يذهب؟|Which bus goes there?
Bilet ne kadar?|كم سعر التذكرة؟|How much is the ticket?
Gidiş dönüş lütfen.|ذهاب وعودة من فضلك.|Return, please.
Sola dönün.|انعطفوا يساراً.|Turn left.
Düz gidin.|امشوا مستقيماً.|Go straight.
Yürüyerek gidebilir miyim?|هل يمكنني الذهاب مشياً؟|Can I walk there?
Ne kadar uzak?|كم يبعد؟|How far is it?
'''),
  ...parsePhrases('ph_shop', '''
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
Ne kadar?|بكم؟|How much?
Çok pahalı.|غالٍ جداً.|Too expensive.
Biraz indirim yapar mısınız?|هل تعملون خصماً صغيراً؟|Could you give a small discount?
Daha ucuzu var mı?|هل يوجد أرخص؟|Do you have a cheaper one?
Bunu deneyebilir miyim?|هل يمكنني تجربة هذا؟|May I try this on?
Büyük beden var mı?|هل يوجد مقاس كبير؟|Do you have a larger size?
Sadece bakıyorum.|أنا أتفرج فقط.|I am just looking.
Kartla ödeyebilir miyim?|هل يمكنني الدفع بالبطاقة؟|Can I pay by card?
Fiş alabilir miyim?|هل يمكنني أخذ إيصال؟|May I have a receipt?
Bunu değiştirebilir miyim?|هل يمكنني استبدال هذا؟|Can I exchange this?
'''),
  ...parsePhrases('ph_help', '''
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
Yardım edin lütfen!|ساعدوني من فضلكم!|Help me, please!
İmdat!|النجدة!|Help!
Doktor çağırın!|اتصلوا بطبيب!|Call a doctor!
Ambulans çağırın!|اتصلوا بالإسعاف!|Call an ambulance!
Polisi arayın!|اتصلوا بالشرطة!|Call the police!
Kayboldum.|ضللت الطريق.|I am lost.
Telefonum kayboldu.|ضاع هاتفي.|My phone is lost.
Cüzdanımı çaldılar.|سرقوا محفظتي.|They stole my wallet.
Kendimi iyi hissetmiyorum.|لا أشعر أنني بخير.|I do not feel well.
Hastaneye gitmem lazım.|عليّ الذهاب إلى المستشفى.|I need to go to hospital.
'''),
  ...parsePhrases('ph_stay', '''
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
Bir oda istiyorum.|أريد غرفة.|I would like a room.
İki gece kalacağım.|سأبقى ليلتين.|I will stay two nights.
Kahvaltı dahil mi?|هل الفطور مشمول؟|Is breakfast included?
Wi-Fi şifresi nedir?|ما كلمة سر الواي فاي؟|What is the Wi-Fi password?
Oda anahtarı çalışmıyor.|مفتاح الغرفة لا يعمل.|The room key does not work.
Klima çalışmıyor.|المكيف لا يعمل.|The air conditioning does not work.
Sıcak su yok.|لا يوجد ماء ساخن.|There is no hot water.
Havlu alabilir miyim?|هل يمكنني الحصول على منشفة؟|May I have a towel?
Çıkış saat kaçta?|متى موعد الخروج؟|What time is check-out?
Faturayı alabilir miyim?|هل يمكنني الحصول على الفاتورة؟|May I have the invoice?
'''),
  ...parsePhrases('ph_talk', '''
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
Türkçe öğreniyorum, yavaş konuşun.|أتعلم التركية، تكلموا ببطء.|I am learning Turkish, please speak slowly.
Bu kelime ne demek?|ماذا تعني هذه الكلمة؟|What does this word mean?
Nasıl söylenir?|كيف تُقال؟|How is it said?
Türkiye'de ne kadar kaldınız?|كم بقيت في تركيا؟|How long did you stay in Turkey?
İstanbul'u çok sevdim.|أحببت إسطنبول كثيراً.|I loved Istanbul very much.
Yemekler çok lezzetli.|الطعام لذيذ جداً.|The food is very delicious.
İnşallah yarın görüşürüz.|إن شاء الله نلتقي غداً.|We will meet tomorrow, God willing.
Çok teşekkür ederim, çok naziksiniz.|شكراً جزيلاً، أنتم لطفاء جداً.|Thank you very much, you are very kind.
Yardımınız için minnettarım.|أنا ممتن لمساعدتكم.|I am grateful for your help.
Tekrar gelin, bekleriz.|تعالوا مرة أخرى، ننتظركم.|Come again, we will be waiting.
''')
];

/// Course 3, Everyday Turkish.
final everyday = Pack(
  'tr3',
  'Everyday Turkish',
  'التركية اليومية',
  'Günlük Türkçe',
  'Original content written for this app, checked against TDK spelling.',
  const [],
  everydayLessons,
  everydayDialogs,
  everydayWords,
  everydayQuiz,
);
