import 'model.dart';

/// Listening: one Turkish sentence is read aloud and the learner picks the
/// meaning. Sentences are short, and the three options are different in one
/// clear way, so a wrong answer points at the word that was missed.
final drills = parseDrills('''
Günaydın, nasılsınız?|صباح الخير، كيف حالكم؟~مساء الخير، كيف حالكم؟~صباح الخير، إلى أين؟|٠|Good morning, how are you?
İki çay lütfen.|شايان من فضلك~قهوتان من فضلك~ماء من فضلك|٠|Two teas, please.
Bugün hava çok sıcak.|الجو اليوم حار جداً~الجو اليوم بارد جداً~الجو اليوم جميل|٠|The weather is very hot today.
Benim adım Meryem.|اسمي مريم~اسمك مريم~اسمه مريم|٠|My name is Meryem.
Evim okula yakın.|بيتي قريب من المدرسة~بيتي بعيد من المدرسة~مدرستي قريبة من السوق|٠|My house is close to the school.
Saat üçte buluşalım.|لنتلاقَ في الثالثة~لنتلاقَ في الخامسة~لنتلاقَ غداً|٠|Let us meet at three.
Ne yapıyorsun?|ماذا تفعل؟~أين تذهب؟~متى تأتي؟|٠|What are you doing?
Türkçe öğreniyorum.|أتعلم التركية~أعلّم التركية~أحب التركية|٠|I am learning Turkish.
Kaç yaşındasın?|كم عمرك؟~كم أخاً لديك؟~كم الساعة؟|٠|How old are you?
Su var mı?|هل يوجد ماء؟~هل يوجد شاي؟~أين الماء؟|٠|Is there water?
Yarın işe gidiyorum.|غداً أذهب إلى العمل~أمس ذهبت إلى العمل~الآن أذهب إلى العمل|٠|Tomorrow I am going to work.
Bu kitap çok güzel.|هذا الكتاب جميل جداً~هذا الكتاب صعب جداً~هذه القصة جميلة|٠|This book is very nice.
Param yok.|ليس عندي مال~عندي مال~أريد مالاً|٠|I have no money.
Anlamıyorum, yavaş konuşun.|لا أفهم، تكلموا ببطء~أفهم، تكلموا بسرعة~لا أسمع، اكتبوا|٠|I do not understand, speak slowly.
Çocuklar bahçede oynuyor.|الأطفال يلعبون في الحديقة~الأطفال يدرسون في البيت~الأولاد في المدرسة|٠|The children are playing in the garden.
Hesap ne kadar?|كم الحساب؟~أين الحساب؟~الحساب خطأ|٠|How much is the bill?
Saat kaç?|كم الساعة؟~كم السعر؟~كم عددهم؟|٠|What time is it?
Sizi bekliyorum.|أنتظركم~أنتظرهم~أنتظرك أنت|٠|I am waiting for you.
Ekmek taze mi?|هل الخبز طازج؟~هل الخبز ساخن؟~هل الخبز موجود؟|٠|Is the bread fresh?
Görüşürüz, iyi günler.|نتلاقى، طاب يومك~وداعاً، تصبح على خير~أهلاً، مساء الخير|٠|See you, good day.
Dün sinemaya gittik.|أمس ذهبنا إلى السينما~اليوم نذهب إلى السينما~غداً نذهب إلى السينما|٠|Yesterday we went to the cinema.
Bu telefon çok pahalı.|هذا الهاتف غالٍ جداً~هذا الهاتف رخيص~هذا الهاتف جديد|٠|This phone is very expensive.
Annem yemek yapıyor.|أمي تطبخ~أمي تعمل~أمي نائمة|٠|My mother is cooking.
Otobüs geç kaldı.|تأخر الباص~وصل الباص~انطلق الباص|٠|The bus is late.
Çok yorgunum, erken yatacağım.|أنا متعب جداً وسأنام مبكراً~أنا جائع وسآكل~أنا مريض وسأذهب للطبيب|٠|I am very tired and will go to bed early.
Bugün çalışmıyorum.|اليوم لا أعمل~اليوم أعمل~أمس لم أعمل|٠|I am not working today.
Biraz daha bekleyin lütfen.|انتظروا قليلاً بعد~اذهبوا الآن~تعالوا غداً|٠|Please wait a little longer.
Hava yağmurlu, şemsiye al.|الجو مطير، خذ مظلة~الجو مشمس، خذ قبعة~الجو بارد، خذ معطفاً|٠|It is rainy, take an umbrella.
Yolu bilmiyorum.|لا أعرف الطريق~أعرف الطريق~الطريق طويل|٠|I do not know the way.
İki gün sonra dönüyorum.|أعود بعد يومين~أعود بعد ساعتين~عدت قبل يومين|٠|I am coming back in two days.
Doktora gitmem lazım.|عليّ الذهاب إلى الطبيب~ذهبت إلى الطبيب~لا أريد الطبيب|٠|I need to go to the doctor.
Bu akşam misafir geliyor.|هذا المساء يأتي ضيوف~هذا الصباح يأتي ضيوف~أمس جاء ضيوف|٠|Guests are coming this evening.
Kaç tane istiyorsunuz?|كم قطعة تريدون؟~ماذا تريدون؟~أين تريدون؟|٠|How many do you want?
Kartla ödeyebilir miyim?|هل يمكنني الدفع بالبطاقة؟~هل يمكنني الدفع نقداً؟~هل يمكنني الدفع غداً؟|٠|Can I pay by card?
Asansör çalışmıyor.|المصعد لا يعمل~المصعد يعمل~المصعد مزدحم|٠|The lift is not working.
Anahtarı masanın üstüne koydum.|وضعت المفتاح على الطاولة~وضعت المفتاح في الحقيبة~أخذت المفتاح من الطاولة|٠|I put the key on the table.
Yemekten sonra ilacı iç.|خذ الدواء بعد الطعام~خذ الدواء قبل الطعام~خذ الدواء مع الطعام|٠|Take the medicine after food.
Sabah erken kalkmayı sevmiyorum.|لا أحب الاستيقاظ باكراً~أحب الاستيقاظ باكراً~أستيقظ باكراً دائماً|٠|I do not like getting up early.
Kardeşim üniversitede okuyor.|أخي يدرس في الجامعة~أخي يعمل في الجامعة~أخي تخرج من الجامعة|٠|My brother studies at university.
Bu otobüs şehir merkezine gidiyor mu?|هل يذهب هذا الباص إلى مركز المدينة؟~هل يعود هذا الباص من المركز؟~متى يذهب هذا الباص؟|٠|Does this bus go to the city centre?
On beş dakika yürüdüm.|مشيت خمس عشرة دقيقة~مشيت خمس دقائق~انتظرت خمس عشرة دقيقة|٠|I walked fifteen minutes.
Kira bu ay biraz arttı.|ارتفع الإيجار قليلاً هذا الشهر~انخفض الإيجار هذا الشهر~لم يتغير الإيجار|٠|The rent went up a little this month.
Sözleşmeyi imzalamadan okumalısın.|عليك القراءة قبل توقيع العقد~وقّع العقد فوراً~لا تقرأ العقد|٠|You must read before signing the contract.
Faturalar kiraya dahil değil.|الفواتير غير مشمولة في الإيجار~الفواتير مشمولة في الإيجار~لا توجد فواتير|٠|The bills are not included in the rent.
Toplantı saat ikide başlayacak.|سيبدأ الاجتماع في الثانية~بدأ الاجتماع في الثانية~تأخر الاجتماع ساعتين|٠|The meeting will start at two.
Bu ilacı günde üç kere alın.|خذ هذا الدواء ثلاث مرات يومياً~خذ هذا الدواء مرة واحدة~لا تأخذ هذا الدواء|٠|Take this medicine three times a day.
Ateşim dün geceden beri var.|عندي حمى منذ ليلة أمس~لم تكن عندي حمى~الحمى انتهت صباحاً|٠|I have had a fever since last night.
Randevumu iptal etmek istiyorum.|أريد إلغاء موعذي~أريد تغيير موعدي~أريد موعداً جديداً|٠|I want to cancel my appointment.
Uçuşumuz iki saat rötar yaptı.|رحلتنا تأخرت ساعتين~رحلتنا انطلقت في موعدها~رحلتنا أُلغيت|٠|Our flight was delayed two hours.
Bagajım gelmedi.|لم تصل أمتعتي~وصلت أمتعتي~ضاعت تذكرتي|٠|My luggage did not arrive.
Sola dönünce ikinci sokakta.|بعد الانعطاف يساراً في الشارع الثاني~بعد الانعطاف يميناً في الشارع الأول~على نهاية الشارع|٠|After turning left, on the second street.
Burada park etmek yasak.|الوقوف هنا ممنوع~الوقوف هنا مسموح~الوقوف هنا مجاني|٠|Parking here is forbidden.
Hafta sonu çalışmıyorum, dinleneceğim.|في نهاية الأسبوع لا أعمل، سأستريح~سأعمل في نهاية الأسبوع~سأسافر في نهاية الأسبوع|٠|At the weekend I am not working, I will rest.
Türkçem yavaş yavaş iyileşiyor.|تركيتي تتحسن شيئاً فشيئاً~تركيتي تضعف~تركيتي ممتازة|٠|My Turkish is getting better little by little.
Bu kelimeyi anlamadım, tekrar eder misiniz?|لم أفهم هذه الكلمة، هل تعيدون؟~فهمت الكلمة~ما معنى الكلمة؟|٠|I did not understand this word, could you repeat?
Her gün yarım saat kitap okuyorum.|أقرأ نصف ساعة كل يوم~أقرأ ساعة كل يوم~لا أقرأ كل يوم|٠|I read half an hour every day.
Çayı şekersiz içiyorum.|أشرب الشاي بدون سكر~أشرب الشاي بالسكر~لا أشرب الشاي|٠|I drink tea without sugar.
Yarın hava güneşli olacak.|غداً سيكون الجو مشمساً~غداً ستمطر~غداً سيكون بارداً|٠|Tomorrow the weather will be sunny.
Acil çıkış nerede?|أين مخرج الطوارئ؟~أين المدخل؟~أين المصعد؟|٠|Where is the emergency exit?
Bu ürünün garantisi var mı?|هل يوجد ضمان لهذا المنتج؟~هل هذا المنتج جديد؟~كم سعر هذا المنتج؟|٠|Does this product have a warranty?
''');
