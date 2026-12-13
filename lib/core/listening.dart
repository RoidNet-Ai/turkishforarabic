import 'model.dart';

/// Listening: one Turkish sentence is read aloud and the learner picks the
/// meaning. Sentences are short, and the three options are different in one
/// clear way, so a wrong answer points at the word that was missed.
final drills = parseDrills('''
Günaydın, nasılsınız?|صباح الخير، كيف حالكم؟~مساء الخير، كيف حالكم؟~صباح الخير، إلى أين؟|0|Good morning, how are you?
İki çay lütfen.|شايان من فضلك~قهوتان من فضلك~ماء من فضلك|0|Two teas, please.
Bugün hava çok sıcak.|الجو اليوم حار جداً~الجو اليوم بارد جداً~الجو اليوم جميل|0|The weather is very hot today.
Benim adım Meryem.|اسمي مريم~اسمك مريم~اسمه مريم|0|My name is Meryem.
Evim okula yakın.|بيتي قريب من المدرسة~بيتي بعيد من المدرسة~مدرستي قريبة من السوق|0|My house is close to the school.
Saat üçte buluşalım.|لنتلاقَ في الثالثة~لنتلاقَ في الخامسة~لنتلاقَ غداً|0|Let us meet at three.
Ne yapıyorsun?|ماذا تفعل؟~أين تذهب؟~متى تأتي؟|0|What are you doing?
Türkçe öğreniyorum.|أتعلم التركية~أعلّم التركية~أحب التركية|0|I am learning Turkish.
Kaç yaşındasın?|كم عمرك؟~كم أخاً لديك؟~كم الساعة؟|0|How old are you?
Su var mı?|هل يوجد ماء؟~هل يوجد شاي؟~أين الماء؟|0|Is there water?
Yarın işe gidiyorum.|غداً أذهب إلى العمل~أمس ذهبت إلى العمل~الآن أذهب إلى العمل|0|Tomorrow I am going to work.
Bu kitap çok güzel.|هذا الكتاب جميل جداً~هذا الكتاب صعب جداً~هذه القصة جميلة|0|This book is very nice.
Param yok.|ليس عندي مال~عندي مال~أريد مالاً|0|I have no money.
Anlamıyorum, yavaş konuşun.|لا أفهم، تكلموا ببطء~أفهم، تكلموا بسرعة~لا أسمع، اكتبوا|0|I do not understand, speak slowly.
Çocuklar bahçede oynuyor.|الأطفال يلعبون في الحديقة~الأطفال يدرسون في البيت~الأولاد في المدرسة|0|The children are playing in the garden.
Hesap ne kadar?|كم الحساب؟~أين الحساب؟~الحساب خطأ|0|How much is the bill?
Saat kaç?|كم الساعة؟~كم السعر؟~كم عددهم؟|0|What time is it?
Sizi bekliyorum.|أنتظركم~أنتظرهم~أنتظرك أنت|0|I am waiting for you.
Ekmek taze mi?|هل الخبز طازج؟~هل الخبز ساخن؟~هل الخبز موجود؟|0|Is the bread fresh?
Görüşürüz, iyi günler.|نتلاقى، طاب يومك~وداعاً، تصبح على خير~أهلاً، مساء الخير|0|See you, good day.
Dün sinemaya gittik.|أمس ذهبنا إلى السينما~اليوم نذهب إلى السينما~غداً نذهب إلى السينما|0|Yesterday we went to the cinema.
Bu telefon çok pahalı.|هذا الهاتف غالٍ جداً~هذا الهاتف رخيص~هذا الهاتف جديد|0|This phone is very expensive.
Annem yemek yapıyor.|أمي تطبخ~أمي تعمل~أمي نائمة|0|My mother is cooking.
Otobüs geç kaldı.|تأخر الباص~وصل الباص~انطلق الباص|0|The bus is late.
Çok yorgunum, erken yatacağım.|أنا متعب جداً وسأنام مبكراً~أنا جائع وسآكل~أنا مريض وسأذهب للطبيب|0|I am very tired and will go to bed early.
Bugün çalışmıyorum.|اليوم لا أعمل~اليوم أعمل~أمس لم أعمل|0|I am not working today.
Biraz daha bekleyin lütfen.|انتظروا قليلاً بعد~اذهبوا الآن~تعالوا غداً|0|Please wait a little longer.
Hava yağmurlu, şemsiye al.|الجو مطير، خذ مظلة~الجو مشمس، خذ قبعة~الجو بارد، خذ معطفاً|0|It is rainy, take an umbrella.
Yolu bilmiyorum.|لا أعرف الطريق~أعرف الطريق~الطريق طويل|0|I do not know the way.
İki gün sonra dönüyorum.|أعود بعد يومين~أعود بعد ساعتين~عدت قبل يومين|0|I am coming back in two days.
Doktora gitmem lazım.|عليّ الذهاب إلى الطبيب~ذهبت إلى الطبيب~لا أريد الطبيب|0|I need to go to the doctor.
Bu akşam misafir geliyor.|هذا المساء يأتي ضيوف~هذا الصباح يأتي ضيوف~أمس جاء ضيوف|0|Guests are coming this evening.
Kaç tane istiyorsunuz?|كم قطعة تريدون؟~ماذا تريدون؟~أين تريدون؟|0|How many do you want?
Kartla ödeyebilir miyim?|هل يمكنني الدفع بالبطاقة؟~هل يمكنني الدفع نقداً؟~هل يمكنني الدفع غداً؟|0|Can I pay by card?
Asansör çalışmıyor.|المصعد لا يعمل~المصعد يعمل~المصعد مزدحم|0|The lift is not working.
Anahtarı masanın üstüne koydum.|وضعت المفتاح على الطاولة~وضعت المفتاح في الحقيبة~أخذت المفتاح من الطاولة|0|I put the key on the table.
Yemekten sonra ilacı iç.|خذ الدواء بعد الطعام~خذ الدواء قبل الطعام~خذ الدواء مع الطعام|0|Take the medicine after food.
Sabah erken kalkmayı sevmiyorum.|لا أحب الاستيقاظ باكراً~أحب الاستيقاظ باكراً~أستيقظ باكراً دائماً|0|I do not like getting up early.
Kardeşim üniversitede okuyor.|أخي يدرس في الجامعة~أخي يعمل في الجامعة~أخي تخرج من الجامعة|0|My brother studies at university.
Bu otobüs şehir merkezine gidiyor mu?|هل يذهب هذا الباص إلى مركز المدينة؟~هل يعود هذا الباص من المركز؟~متى يذهب هذا الباص؟|0|Does this bus go to the city centre?
On beş dakika yürüdüm.|مشيت خمس عشرة دقيقة~مشيت خمس دقائق~انتظرت خمس عشرة دقيقة|0|I walked fifteen minutes.
Kira bu ay biraz arttı.|ارتفع الإيجار قليلاً هذا الشهر~انخفض الإيجار هذا الشهر~لم يتغير الإيجار|0|The rent went up a little this month.
Sözleşmeyi imzalamadan okumalısın.|عليك القراءة قبل توقيع العقد~وقّع العقد فوراً~لا تقرأ العقد|0|You must read before signing the contract.
Faturalar kiraya dahil değil.|الفواتير غير مشمولة في الإيجار~الفواتير مشمولة في الإيجار~لا توجد فواتير|0|The bills are not included in the rent.
Toplantı saat ikide başlayacak.|سيبدأ الاجتماع في الثانية~بدأ الاجتماع في الثانية~تأخر الاجتماع ساعتين|0|The meeting will start at two.
Bu ilacı günde üç kere alın.|خذ هذا الدواء ثلاث مرات يومياً~خذ هذا الدواء مرة واحدة~لا تأخذ هذا الدواء|0|Take this medicine three times a day.
Ateşim dün geceden beri var.|عندي حمى منذ ليلة أمس~لم تكن عندي حمى~الحمى انتهت صباحاً|0|I have had a fever since last night.
Randevumu iptal etmek istiyorum.|أريد إلغاء موعذي~أريد تغيير موعدي~أريد موعداً جديداً|0|I want to cancel my appointment.
Uçuşumuz iki saat rötar yaptı.|رحلتنا تأخرت ساعتين~رحلتنا انطلقت في موعدها~رحلتنا أُلغيت|0|Our flight was delayed two hours.
Bagajım gelmedi.|لم تصل أمتعتي~وصلت أمتعتي~ضاعت تذكرتي|0|My luggage did not arrive.
Sola dönünce ikinci sokakta.|بعد الانعطاف يساراً في الشارع الثاني~بعد الانعطاف يميناً في الشارع الأول~على نهاية الشارع|0|After turning left, on the second street.
Burada park etmek yasak.|الوقوف هنا ممنوع~الوقوف هنا مسموح~الوقوف هنا مجاني|0|Parking here is forbidden.
Hafta sonu çalışmıyorum, dinleneceğim.|في نهاية الأسبوع لا أعمل، سأستريح~سأعمل في نهاية الأسبوع~سأسافر في نهاية الأسبوع|0|At the weekend I am not working, I will rest.
Türkçem yavaş yavaş iyileşiyor.|تركيتي تتحسن شيئاً فشيئاً~تركيتي تضعف~تركيتي ممتازة|0|My Turkish is getting better little by little.
Bu kelimeyi anlamadım, tekrar eder misiniz?|لم أفهم هذه الكلمة، هل تعيدون؟~فهمت الكلمة~ما معنى الكلمة؟|0|I did not understand this word, could you repeat?
Her gün yarım saat kitap okuyorum.|أقرأ نصف ساعة كل يوم~أقرأ ساعة كل يوم~لا أقرأ كل يوم|0|I read half an hour every day.
Çayı şekersiz içiyorum.|أشرب الشاي بدون سكر~أشرب الشاي بالسكر~لا أشرب الشاي|0|I drink tea without sugar.
Yarın hava güneşli olacak.|غداً سيكون الجو مشمساً~غداً ستمطر~غداً سيكون بارداً|0|Tomorrow the weather will be sunny.
Acil çıkış nerede?|أين مخرج الطوارئ؟~أين المدخل؟~أين المصعد؟|0|Where is the emergency exit?
Bu ürünün garantisi var mı?|هل يوجد ضمان لهذا المنتج؟~هل هذا المنتج جديد؟~كم سعر هذا المنتج؟|0|Does this product have a warranty?
''');
