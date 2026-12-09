import 'model.dart';

/// Graded reading: short texts with a translation under each sentence and
/// three questions at the end. Level 1 = A1, 2 = A2, 3 = B1.
final passages = parsePassages('''
=== passage
title|My family|عائلتي
level|1
ln|Benim adım Yusuf.|اسمي يوسف.|My name is Yusuf.
ln|Ailem kalabalık.|عائلتي كبيرة.|My family is large.
ln|Babam otuz yıldır İstanbul'da yaşıyor.|أبي يعيش في إسطنبول منذ ثلاثين عاماً.|My father has lived in Istanbul for thirty years.
ln|Annem ev hanımı.|أمي ربّة منزل.|My mother is a housewife.
ln|İki kardeşim var: bir abim, bir kız kardeşim.|لدي أخوان: أخ أكبر وأخت صغرى.|I have two siblings: an older brother and a younger sister.
ln|Abim mühendis, kız kardeşim öğrenci.|أخي مهندس، وأختي طالبة.|My brother is an engineer, my sister is a student.
ln|Her cuma hep birlikte yemek yiyoruz.|كل جمعة نأكل معاً.|Every Friday we eat together.
q|Where does Yusuf's father live?|أين يعيش والد يوسف؟|In Istanbul~In Ankara~In Izmir|0|The text says his father has lived in Istanbul for thirty years.|النص يقول إن والده يعيش في إسطنبول منذ ثلاثين عاماً.
q|How many siblings does Yusuf have?|كم أخاً وأختاً ليوسف؟|Two~Three~One|0|An older brother and a younger sister.|أخ أكبر وأخت صغرى.
q|What do they do every Friday?|ماذا يفعلون كل جمعة؟|They eat together~They travel~They work|0|Her cuma hep birlikte yemek yiyoruz.|كل جمعة نأكل معاً.
=== passage
title|At the bakery|في المخبز
level|1
ln|Sabah sekizde fırına gittim.|ذهبت إلى المخبز في الثامنة صباحاً.|I went to the bakery at eight in the morning.
ln|Fırıncı çok kibar bir adam.|الخباز رجل لطيف جداً.|The baker is a very kind man.
ln|İki ekmek ve bir simit aldım.|اشتريت رغيفين وكعكة سميط.|I bought two loaves and one simit.
ln|Ekmek sıcaktı, simit tazeydi.|كان الخبز ساخناً والسميط طازجاً.|The bread was hot and the simit fresh.
ln|On beş lira ödedim.|دفعت خمس عشرة ليرة.|I paid fifteen lira.
ln|Fırıncı bana "Afiyet olsun" dedi.|قال لي الخباز «بالهناء»|The baker said "enjoy" to me.
q|When did he go to the bakery?|متى ذهب إلى المخبز؟|At eight in the morning~At noon~In the evening|0|Sabah sekizde.|في الثامنة صباحاً.
q|How much did he pay?|كم دفع؟|Fifteen lira~Fifty lira~Ten lira|0|On beş lira ödedim.|دفعت خمس عشرة ليرة.
=== passage
title|A busy day|يوم مزدحم
level|2
ln|Dün çok yoğun bir gün geçirdim.|أمس مررت بيوم مزدحم جداً.|Yesterday I had a very busy day.
ln|Sabah erken kalktım çünkü toplantıya gitmem gerekiyordu.|استيقظت باكراً لأنني كنت مضطراً للذهاب إلى الاجتماع.|I got up early because I had to go to the meeting.
ln|Toplantı iki saat sürdü ve çok verimliydi.|استمر الاجتماع ساعتين وكان مثمراً جداً.|The meeting lasted two hours and was very productive.
ln|Öğleden sonra müşterilerle görüştüm.|بعد الظهر قابلت العملاء.|In the afternoon I met the clients.
ln|Akşam eve döndüğümde çok yorgundum.|عندما عدت إلى البيت مساءً كنت متعباً جداً.|When I got home in the evening I was very tired.
ln|Yine de Türkçe dersimi çalıştım.|ومع ذلك درست درس التركية.|Even so, I studied my Turkish lesson.
q|Why did he get up early?|لماذا استيقظ باكراً؟|He had to go to a meeting~He had a flight~He wanted to run|0|Çünkü toplantıya gitmem gerekiyordu.|لأنه كان مضطراً للذهاب إلى الاجتماع.
q|How long did the meeting last?|كم استمر الاجتماع؟|Two hours~One hour~All day|0|Toplantı iki saat sürdü.|استمر الاجتماع ساعتين.
q|What did he do even though he was tired?|ماذا فعل رغم تعبه؟|He studied Turkish~He went out~He slept early|0|Yine de Türkçe dersimi çalıştım.|ومع ذلك درست درس التركية.
=== passage
title|The lost phone|الهاتف المفقود
level|2
ln|Geçen hafta telefonumu kaybettim.|الأسبوع الماضي فقدت هاتفي.|Last week I lost my phone.
ln|Önce evde aradım ama bulamadım.|بحثت في البيت أولاً لكنني لم أجده.|First I searched at home but could not find it.
ln|Sonra parkta olduğumu hatırladım.|ثم تذكرت أنني كنت في الحديقة.|Then I remembered I had been in the park.
ln|Parka gittim ve bankın üstünde telefonumu gördüm.|ذهبت إلى الحديقة ورأيت هاتفي على المقعد.|I went to the park and saw my phone on the bench.
ln|Kimse almamıştı.|لم يكن أحد قد أخذه.|Nobody had taken it.
ln|O günden sonra telefonumu cebimde taşıyorum.|منذ ذلك اليوم أحمل هاتفي في جيبي.|Since that day I carry my phone in my pocket.
q|Where did he find the phone?|أين وجد الهاتف؟|On a bench in the park~At home~In the car|0|Bankın üstünde telefonumu gördüm.|رأى هاتفه على المقعد.
q|What does he do now?|ماذا يفعل الآن؟|Carries it in his pocket~Buys a new one~Leaves it at home|0|Telefonumu cebimde taşıyorum.|يحمل هاتفه في جيبه.
=== passage
title|Renting a flat in Istanbul|استئجار شقة في إسطنبول
level|3
ln|İstanbul'da ev bulmak kolay değil.|ليس سهلاً أن تجد بيتاً في إسطنبول.|Finding a flat in Istanbul is not easy.
ln|İki hafta boyunca her gün ilanlara baktım.|لمدة أسبوعين نظرت في الإعلانات كل يوم.|For two weeks I looked at the ads every day.
ln|Sonunda merkeze yakın, iki odalı bir daire buldum.|أخيراً وجدت شقة بغرفتين قريبة من المركز.|Finally I found a two-room flat close to the centre.
ln|Kirası biraz yüksek ama ulaşım çok rahat.|إيجارها مرتفع قليلاً لكن المواصلات مريحة جداً.|The rent is a little high but transport is very easy.
ln|Ev sahibi iki aylık depozito istedi.|طلب المالك تأمين شهرين.|The landlord asked for two months' deposit.
ln|Sözleşmeyi imzalamadan önce bütün maddeleri okudum.|قرأت كل البنود قبل توقيع العقد.|I read all the clauses before signing the contract.
ln|Şimdi her sabah metroyla işe gidiyorum.|الآن أذهب كل صباح إلى العمل بالمترو.|Now I go to work by metro every morning.
q|How long did he look at ads?|كم من الوقت نظر في الإعلانات؟|Two weeks~Two days~Two months|0|İki hafta boyunca.|لمدة أسبوعين.
q|What did he do before signing?|ماذا فعل قبل التوقيع؟|Read all the clauses~Paid the rent~Moved in|0|Bütün maddeleri okudum.|قرأ كل البنود.
q|How does he go to work now?|كيف يذهب إلى العمل الآن؟|By metro~By taxi~On foot|0|Metroyla işe gidiyorum.|بالمترو.
=== passage
title|Learning a language as an adult|تعلّم لغة في الكبر
level|3
ln|Yetişkin olarak dil öğrenmek zor ama imkânsız değil.|تعلّم لغة في الكبر صعب لكنه ليس مستحيلاً.|Learning a language as an adult is hard but not impossible.
ln|En önemli şey her gün biraz çalışmak.|أهم شيء أن تدرس قليلاً كل يوم.|The most important thing is to study a little every day.
ln|Ben günde yirmi dakika kelime tekrar ediyorum.|أنا أكرر المفردات عشرين دقيقة يومياً.|I review vocabulary twenty minutes a day.
ln|Haftada iki kere de bir arkadaşımla konuşuyorum.|مرتين في الأسبوع أتكلم أيضاً مع صديق.|Twice a week I also speak with a friend.
ln|Hata yapmaktan korkmuyorum, çünkü hatalar öğretir.|لا أخاف من الخطأ لأن الأخطاء تعلّم.|I am not afraid of making mistakes, because mistakes teach.
ln|Altı ay sonra ilk kez telefonda anlaştım.|بعد ستة أشهر تفاهمت على الهاتف لأول مرة.|After six months I understood and was understood on the phone for the first time.
q|What is the most important thing?|ما أهم شيء؟|Studying a little every day~Buying books~Travelling|0|Her gün biraz çalışmak.|الدراسة قليلاً كل يوم.
q|Why is he not afraid of mistakes?|لماذا لا يخاف من الأخطاء؟|Because mistakes teach~Because nobody hears~Because he is a teacher|0|Hatalar öğretir.|الأخطاء تعلّم.
''');
