import 'model.dart';

/// Course 2: Turkish A2 to B1. The tenses in full, then the sentence patterns
/// that make real reading possible.

final a2Lessons = parseLessons('''
=== lesson
title|Past tense -dı in full|الماضي كاملاً
unit|5|الماضي والمنقول|Past and reported
en|The definite past is for something you saw or know happened: stem + d + vowel + personal ending. gel-dim, gel-din, gel-di, gel-dik, gel-diniz, gel-diler.
en|After p, ç, t, k, f, h, s, ş the d becomes t: git-ti-m, bak-tı-m, düş-tü.
en|Negative: -me/-ma before the dı: gel-me-dim, git-me-dim. Question: geldin mi?
en|The vowel follows four-way harmony: geldim, gördüm, baktım, okudum.
ar|الماضي المحدد لما رأيته أو تعرف أنه حدث: الجذر زائد d زائد حركة زائد لاحقة الشخص. gel-dim، gel-din، gel-di، gel-dik، gel-diniz، gel-diler.
ar|بعد p وç وt وk وf وh وs وş تصير d تاءً: git-ti-m، bak-tı-m، düş-tü.
ar|النفي: -me أو -ma قبل dı: gel-me-dim، git-me-dim. والسؤال: geldin mi؟
ar|الحركة تتبع التناغم الرباعي: geldim، gördüm، baktım، okudum.
tb|ben|geldim|I came
tb|sen|geldin|you came
tb|o|geldi|he, she came
tb|biz|geldik|we came
tb|siz|geldiniz|you came (plural)
tb|onlar|geldiler|they came
ex|Dün sinemaya gittim.|ذهبت أمس إلى السينما.|I went to the cinema yesterday.
ex|Gelmedin mi?|ألم تأتِ؟|Did you not come?
ex|Çok güzel bir gündü.|كان يوماً جميلاً جداً.|It was a very nice day.
ex|Onları görmedim.|لم أرهم.|I did not see them.
tip|Arabic uses one past form for everything. Turkish separates what you saw (-dı) from what you heard (-mış).|العربية تستخدم صيغة ماضٍ واحدة لكل شيء. التركية تفصل ما رأيته (-dı) عما سمعته (-mış).
=== lesson
title|Reported past -mış|الماضي المنقول
unit|5|الماضي والمنقول|Past and reported
en|-mış marks something you did not witness: you heard it, read it or inferred it. Ali gelmiş (Ali has come, they say).
en|It is also the tense of stories and news: Bir varmış, bir yokmuş (once upon a time).
en|With -mış plus var, yok or the personal endings, it also expresses a guess about the present: Uyumuş (he must be asleep).
en|Negative: -ma/-me plus mış: gelmemiş. Question: gelmiş mi?
ar|‎-mış تدل على شيء لم تشهده: سمعته أو قرأته أو استنتجته. Ali gelmiş (يقال إن علياً جاء).
ar|وهي زمن الحكايات والأخبار: Bir varmış, bir yokmuş (كان يا ما كان).
ar|ومع var وyok أو لواحق الضمير تفيد التخمين في الحاضر: Uyumuş (لابد أنه نائم).
ar|النفي: -ma/-me مع mış: gelmemiş. والسؤال: gelmiş mi؟
tb|-mışım|I seem to have|يبدو أنني
tb|-mışsın|you seem to have|يبدو أنك
tb|-mış|he, she seems to have|يبدو أنه
tb|-mışız|-mışsınız|-mışlar|نحن، أنتم، هم
ex|Ali gelmiş.|يقال إن علياً جاء.|Ali has come, they say.
ex|Hava çok güzelmiş.|يقال إن الجو جميل جداً.|The weather is apparently very nice.
ex|Hiç gitmemiş.|يقال إنه لم يذهب قط.|He has apparently never gone.
ex|Uyumuş.|لابد أنه نائم.|He must be asleep.
tip|If you saw it, use -dı. If someone told you, use -mış. Mixing them is a real misunderstanding, not a small error.|إن رأيته استخدم -dı، وإن أخبرك به أحد استخدم -mış. الخلط بينهما سوء فهم حقيقي لا خطأ صغير.
=== lesson
title|Past continuous -yordu|الماضي المستمر
unit|5|الماضي والمنقول|Past and reported
en|The past continuous is -yor plus du: geliyordum (I was coming), okuyordum (I was reading).
en|Endings: -dum, -dun, -du, -duk, -dunuz, -dular.
en|Negative: gelmiyordum (I was not coming).
en|It also describes a repeated past habit: Eskiden her gün yürüyordum (I used to walk every day).
ar|الماضي المستمر هو -yor مع du: geliyordum (كنت آتياً)، okuyordum (كنت أقرأ).
ar|اللواحق: -dum، -dun، -du، -duk، -dunuz، -dular.
ar|النفي: gelmiyordum (لم أكن آتياً).
ar|ويصف أيضاً عادة ماضية متكررة: Eskiden her gün yürüyordum (كنت أمشي كل يوم سابقاً).
ex|Seni bekliyordum.|كنت أنتظرك.|I was waiting for you.
ex|Ne yapıyordun?|ماذا كنت تفعل؟|What were you doing?
ex|Eskiden burada çalışıyordum.|كنت أعمل هنا سابقاً.|I used to work here.
ex|Yağmur yağıyordu.|كان المطر ينزل.|It was raining.
tip|Eskiden (in the past, formerly) pairs with -yordu to mean "used to".|‎Eskiden (سابقاً) تُستعمل مع -yordu لتعني «كان يعتاد».
=== lesson
title|Future -acak in full|المستقبل كاملاً
unit|6|المستقبل والاعتياد|Future and habit
en|The future is -acak/-ecek, with k becoming ğ before a vowel: gel-eceğ-im, gel-ecek-sin, gel-ecek, gel-eceğ-iz, gel-ecek-siniz, gel-ecek-ler.
en|Negative: -ma/-me plus yacak: gelmeyeceğim (I will not come).
en|The past of the future, -acaktı, means "was going to": gelecektim (I was going to come).
en|The future is also used for promises and plans.
ar|المستقبل -acak/-ecek، وتصير k إلى ğ قبل الحركة: gel-eceğ-im، gel-ecek-sin، gel-ecek، gel-eceğ-iz، gel-ecek-siniz، gel-ecek-ler.
ar|النفي: -ma/-me مع yacak: gelmeyeceğim (لن آتي).
ar|وماضي المستقبل -acaktı يفيد «كنت سأفعل»: gelecektim (كنت سآتي).
ar|ويُستعمل المستقبل للوعود والخطط.
tb|geleceğim|I will come|سآتي
tb|geleceksin|you will come|ستأتي
tb|gelecek|he, she will come|سيأتي
tb|geleceğiz|we will come|سنأتي
ex|Yarın seni arayacağım.|سأتصل بك غداً.|I will call you tomorrow.
ex|Gelmeyeceğim, kusura bakma.|لن آتي، لا تؤاخذني.|I will not come, sorry.
ex|Ne zaman bitecek?|متى سينتهي؟|When will it finish?
ex|Size yardım edeceğim.|سأساعدكم.|I will help you.
tip|The k stays only in the third person: gelecek, gelecekler. Everywhere else it is ğ.|تبقى k في الغائب فقط: gelecek، gelecekler. وفي غيره تصير ğ.
=== lesson
title|Aorist -ır: habits and offers|المضارع الاعتيادي
unit|6|المستقبل والاعتياد|Future and habit
en|The aorist marks what happens generally: her gün içerim (I drink every day), kuşlar uçar (birds fly).
en|Form: -ır/-ir/-ur/-ür after most stems, -ar/-er after a few, and -r after a vowel stem: gel-ir-im, yap-ar-ım, oku-r-um.
en|It also makes offers and polite requests: Çay içer misin? (Would you like tea?), Yardım eder misiniz? (Would you help?)
en|Negative: -ma/-me plus z: içmem (I do not drink), gelmem (I do not come).
ar|المضارع الاعتيادي يدل على ما يحدث عموماً: her gün içerim (أشرب كل يوم)، kuşlar uçar (الطيور تطير).
ar|الصيغة: -ır/-ir/-ur/-ür بعد معظم الجذور، و-ar/-er بعد قليل منها، و-r بعد الجذر المنتهي بحركة: gel-ir-im، yap-ar-ım، oku-r-um.
ar|ويُستعمل للعرض والطلب المؤدب: Çay içer misin? (أتريد شاياً؟)، Yardım eder misiniz? (هل تساعدونني؟)
ar|النفي: -ma/-me مع z: içmem (لا أشرب)، gelmem (لا آتي).
ex|Her sabah kahve içerim.|أشرب القهوة كل صباح.|I drink coffee every morning.
ex|Sigara içmem.|لا أدخن.|I do not smoke.
ex|Yardım eder misiniz?|هل تساعدونني؟|Would you help me?
ex|Burada sigara içilmez.|التدخين ممنوع هنا.|Smoking is not allowed here.
tip|The aorist negative is one syllable: içmem, gelmem, yapmam. Not "içmezim".|نفي المضارع الاعتيادي مقطع واحد: içmem، gelmem، yapmam، وليس «içmezim».
=== lesson
title|Necessity: -malı, zorunda, lazım|الوجوب
unit|6|المستقبل والاعتياد|Future and habit
en|-malı/-meli says "should" or "must": gitmeliyim (I must go), dinlenmelisin (you should rest).
en|-mak zorunda means "have to" with no choice: çalışmak zorundayım.
en|lazım (needed) with the verb is the everyday spoken form: gitmem lazım (I need to go).
en|Negative: -mamalı or -malı değil: gitmemelisin (you must not go).
ar|‎-malı/-meli تفيد «ينبغي» أو «يجب»: gitmeliyim (يجب أن أذهب)، dinlenmelisin (عليك أن تستريح).
ar|‎-mak zorunda تفيد الإلزام بلا خيار: çalışmak zorundayım.
ar|‎lazım مع الفعل هي الصيغة الدارجة: gitmem lazım (عليّ الذهاب).
ar|النفي: -mamalı أو -malı değil: gitmemelisin (يجب ألا تذهب).
ex|Erken kalkmalıyım.|يجب أن أستيقظ باكراً.|I must get up early.
ex|Bugün çalışmam lazım.|عليّ العمل اليوم.|I need to work today.
ex|Sigara içmemelisin.|يجب ألا تدخن.|You must not smoke.
ex|Toplantıya gitmek zorundayım.|مضطر للذهاب إلى الاجتماع.|I have to go to the meeting.
tip|In writing, -malı is neutral and zorunda is the strongest. lazım belongs to speech.|في الكتابة -malı حيادية وzorunda هي الأقوى. وlazım للكلام.
=== lesson
title|Ability in every tense|القدرة في كل الأزمنة
unit|6|المستقبل والاعتياد|Future and habit
en|The ability block -abil/-ebil keeps its shape in every tense; only the tense ending changes.
en|Present: gelebilirim. Past: gelebildim. Future: gelebileceğim. Habit: gelebilirim.
en|Negative: gelemem (present), gelemedim (past), gelemeyeceğim (future).
en|For a polite request use the aorist question: Yardım edebilir misiniz? (Could you help?)
ar|كتلة القدرة -abil/-ebil تحافظ على شكلها في كل الأزمنة، وتتغير لاحقة الزمن فقط.
ar|الحاضر: gelebilirim. الماضي: gelebildim. المستقبل: gelebileceğim. الاعتيادي: gelebilirim.
ar|النفي: gelemem (حاضر)، gelemedim (ماضٍ)، gelemeyeceğim (مستقبل).
ar|وللطلب المؤدب استخدم سؤال المضارع الاعتيادي: Yardım edebilir misiniz؟ (هل يمكنكم المساعدة؟)
ex|Gelebildim.|تمكنت من المجيء.|I was able to come.
ex|Gelebileceğim.|سأتمكن من المجيء.|I will be able to come.
ex|Gelemedim.|لم أتمكن من المجيء.|I could not come.
ex|Yardım edebilir misiniz?|هل يمكنكم المساعدة؟|Could you help?
tip|The negative ability has its own shape: gelemem, gelemez, gelemedim. Learn it as a small separate table.|القدرة المنفية لها شكلها الخاص: gelemem، gelemez، gelemedim. احفظها كجدول صغير مستقل.
=== lesson
title|Conditional -sa and wishes|الشرط والتمني
unit|6|المستقبل والاعتياد|Future and habit
en|The conditional adds -sa/-se plus the personal ending: gelsem (if I come), gelirsen (if you come).
en|With the aorist it is the everyday "if": Gelirsen beni ara (if you come, call me).
en|keşke (if only) plus the past conditional makes a wish: Keşke gelebilseydim (if only I could have come).
en|The conditional also softens a request: Bir bakar mısınız? is fine, and Baksanıza is more insistent.
ar|الشرط يضيف -sa/-se مع لاحقة الضمير: gelsem (لو جئت)، gelirsen (لو أتيت).
ar|مع المضارع الاعتيادي يصنع «لو» اليومية: Gelirsen beni ara (لو أتيت اتصل بي).
ar|‎keşke (ليت) مع ماضي الشرط تصنع التمني: Keşke gelebilseydim (ليتني تمكنت من المجيء).
ar|الشرط يلطّف الطلب أيضاً: Bir bakar mısınız؟ مقبولة، وBaksanıza أكثر إلحاحاً.
ex|Gelirsen çok sevinirim.|لو أتيت سأكون سعيداً جداً.|If you come I will be very happy.
ex|Param olsa araba alırım.|لو كان عندي مال لاشتريت سيارة.|If I had money I would buy a car.
ex|Keşke daha erken gelseydim.|ليتني جئت أبكر.|If only I had come earlier.
ex|Hava güzelse yürürüz.|إذا كان الجو جميلاً نمشي.|If the weather is nice we walk.
tip|The if-clause comes first and the verb stays last in both halves: Gelirsen beni ara.|جملة الشرط أولاً والفعل آخراً في الشطرين: Gelirsen beni ara.
=== lesson
title|Relative -an / -en|الموصول -an
unit|7|الجمل المركبة|Complex sentences
en|-an/-en turns a verb into "the one who does": gelen adam (the man who came), çalışan öğrenci (the student who works).
en|The relative clause comes before the noun, like an adjective: dün gördüğüm adam (the man I saw yesterday).
en|For a thing that is the object, use -dığ-: aldığım kitap (the book I bought).
en|There is no separate word for "who" or "which": the ending does the work.
ar|‎-an/-en تحوّل الفعل إلى «الذي يفعل»: gelen adam (الرجل الذي جاء)، çalışan öğrenci (الطالب الذي يعمل).
ar|جملة الصلة تأتي قبل الاسم كالصفة: dün gördüğüm adam (الرجل الذي رأيته أمس).
ar|وإذا كان الموصول مفعولاً استخدم -dığ-: aldığım kitap (الكتاب الذي اشتريته).
ar|لا توجد كلمة مستقلة لـ«الذي» أو «التي»: اللاحقة تقوم بالعمل.
ex|Gelen adam kim?|من الرجل القادم؟|Who is the man who came?
ex|Türkçe konuşan birini arıyorum.|أبحث عن شخص يتكلم التركية.|I am looking for someone who speaks Turkish.
ex|Aldığım kitap çok güzel.|الكتاب الذي اشتريته جميل جداً.|The book I bought is very nice.
ex|Burada çalışanlar çok iyi.|العاملون هنا جيدون جداً.|The people who work here are very good.
tip|English puts the relative clause after the noun; Turkish puts it before, so build the sentence backwards from the noun.|الإنجليزية تضع جملة الصلة بعد الاسم، والتركية تضعها قبله، فابنِ الجملة من الاسم إلى الوراء.
=== lesson
title|-dığ-: the fact that|‎-dığ-: المصدر المؤول
unit|7|الجمل المركبة|Complex sentences
en|-dığ- plus a possessive ending makes a noun clause: geldiğini biliyorum (I know that he came).
en|The pattern is verb + dığ + possessive + case + verb: gel-diğ-im-i biliyorsun (you know that I came).
en|With için it gives a reason: geldiği için (because he came).
en|With -den sonra it gives time: geldikten sonra (after coming).
ar|‎-dığ- مع لاحقة الملكية تصنع جملة اسمية: geldiğini biliyorum (أعرف أنه جاء).
ar|النمط: فعل + dığ + ملكية + حالة + فعل: gel-diğ-im-i biliyorsun (تعرف أنني جئت).
ar|مع için تفيد السبب: geldiği için (لأنه جاء).
ar|ومع -den sonra تفيد الزمن: geldikten sonra (بعد أن جاء).
ex|Geldiğini biliyorum.|أعرف أنه جاء.|I know that he came.
ex|Türkçe konuştuğunu duydum.|سمعت أنه يتكلم التركية.|I heard that he speaks Turkish.
ex|Hasta olduğu için gelmedi.|لم يأتِ لأنه مريض.|He did not come because he is sick.
ex|Yemek yedikten sonra çıktık.|خرجنا بعد أن أكلنا.|We went out after eating.
tip|Every part of this pattern is a suffix, so the whole clause stays one word: gelemediğini (that you could not come).|كل جزء في هذا النمط لاحقة، فتبقى الجملة كلمة واحدة: gelemediğini.
=== lesson
title|Converbs: -ip, -ince, -ken, -madan|أدوات الربط الفعلية
unit|7|الجمل المركبة|Complex sentences
en|-ip joins two verbs with one subject: gidip aldım (I went and bought it).
en|-ince means "when": gelince (when he comes), görünce (when I saw).
en|-ken means "while": çalışırken (while working), gelirken (on the way here).
en|-madan means "without": bakmadan (without looking), konuşmadan (without speaking).
ar|‎-ip تصل فعلين بفاعل واحد: gidip aldım (ذهبت واشتريت).
ar|‎-ince تعني «عندما»: gelince (عندما يأتي)، görünce (عندما رأيت).
ar|‎-ken تعني «بينما»: çalışırken (أثناء العمل)، gelirken (في الطريق إلى هنا).
ar|‎-madan تعني «دون»: bakmadan (دون أن ينظر)، konuşmadan (دون كلام).
ex|Gidip bakalım.|لنذهب وننظر.|Let us go and look.
ex|Gelince haber ver.|أخبرني عندما تأتي.|Tell me when you come.
ex|Yemek yerken konuşmayın.|لا تتكلموا أثناء الأكل.|Do not talk while eating.
ex|Bakmadan alma.|لا تشترِ دون أن تنظر.|Do not buy without looking.
tip|These endings replace "and", "when" and "while" and keep the sentence short. Learn -ip and -ince first.|هذه اللواحق تحل مكان «و» و«عندما» و«بينما» وتُبقي الجملة قصيرة. ابدأ بـ-ip و-ince.
=== lesson
title|Purpose and cause|الغاية والسبب
unit|7|الجمل المركبة|Complex sentences
en|Purpose: -mek için (in order to): öğrenmek için (in order to learn), almak için (in order to buy).
en|With a person: bana vermen için (for you to give me).
en|Cause: -dığı için (because): gelmediği için (because he did not come), or the plain çünkü clause.
en|Purpose can also be -meye: yemeğe gidiyoruz (we are going to eat).
ar|الغاية: -mek için (لكي): öğrenmek için (لكي يتعلم)، almak için (لكي يشتري).
ar|ومع شخص: bana vermen için (لكي تعطيني).
ar|السبب: -dığı için (لأن): gelmediği için (لأنه لم يأتِ)، أو جملة çünkü.
ar|وقد تكون الغاية بـ-meye: yemeğe gidiyoruz (نذهب لنأكل).
ex|Türkçe öğrenmek için çalışıyorum.|أعمل لكي أتعلم التركية.|I am working in order to learn Turkish.
ex|Sana bir şey sormak için geldim.|جئت لأسألك شيئاً.|I came to ask you something.
ex|Yağmur yağdığı için gelmedik.|لم نأتِ لأن المطر نزل.|We did not come because it rained.
ex|Kahve içmeye gidelim.|لنذهب لشرب القهوة.|Let us go for a coffee.
tip|For "because" in speech, çünkü is easier; in writing -dığı için is tighter.|للسبب في الكلام çünkü أسهل، وفي الكتابة -dığı için أجمع.
=== lesson
title|Passive voice|المبني للمجهول
unit|8|صيغ الفعل|Verb forms
en|The passive adds -ıl/-il/-ul/-ül, or -n- after a vowel stem: yapılmak (to be done), okunmak (to be read), söylenmek (to be said).
en|The doer, if named, takes tarafından: Ali tarafından yazıldı (it was written by Ali).
en|The passive is common on signs and in news: Burada sigara içilmez (no smoking here).
en|Some verbs are already passive in meaning: doğmak (to be born).
ar|المجهول يضيف -ıl/-il/-ul/-ül، أو -n- بعد الجذر المنتهي بحركة: yapılmak، okunmak، söylenmek.
ar|الفاعل إن ذُكر يأخذ tarafından: Ali tarafından yazıldı (كُتب بقلم علي).
ar|المجهول شائع في اللافتات والأخبار: Burada sigara içilmez (التدخين ممنوع هنا).
ar|بعض الأفعال مجهولة المعنى أصلاً: doğmak (أن يُولد).
ex|Kapı açıldı.|فُتح الباب.|The door was opened.
ex|Bu kitap çok okunuyor.|هذا الكتاب يُقرأ كثيراً.|This book is read a lot.
ex|Burada park edilmez.|لا يُسمح بالوقوف هنا.|Parking is not allowed here.
ex|Dün doğum günü kutlandı.|احتُفل بعيد ميلاده أمس.|His birthday was celebrated yesterday.
tip|Turkish prefers the passive when the doer is unknown or obvious: Araba yıkandı (the car was washed).|تفضّل التركية المجهول حين يكون الفاعل مجهولاً أو واضحاً: Araba yıkandı.
=== lesson
title|Causative: making someone do|التعدية
unit|8|صيغ الفعل|Verb forms
en|The causative adds -dır/-dir/-dur/-dür, -t, -ır or -r: yapmak to yaptırmak (to have it done), içmek to içirmek (to make drink).
en|Short stems take -t: anlamak to anlatmak (to explain), gezmek to gezdirmek.
en|The person made to do takes the dative: Ali'ye kitabı okuttum (I made Ali read the book).
en|Double causatives exist: yaptırtmak, but they are rare in speech.
ar|التعدية تضيف -dır/-dir/-dur/-dür أو -t أو -ır أو -r: yapmak ← yaptırmak، içmek ← içirmek.
ar|الجذور القصيرة تأخذ -t: anlamak ← anlatmak (أن يشرح)، gezmek ← gezdirmek.
ar|الشخص المُجبَر يأخذ حالة الاتجاه: Ali'ye kitabı okuttum (أجبرت علياً على قراءة الكتاب).
ar|توجد تعدية مزدوجة: yaptırtmak، لكنها نادرة في الكلام.
ex|Saçımı kestirdim.|قصّرت شعري عند الحلاق.|I had my hair cut.
ex|Bana bunu anlattı.|شرح لي هذا.|He explained this to me.
ex|Çocuğa süt içirdim.|أشربت الطفل الحليب.|I made the child drink milk.
ex|Evi temizlettim.|جعلت البيت يُنظّف.|I had the house cleaned.
tip|kestirmek is the word you need at the barber: saçımı kestirmek istiyorum.|‎kestirmek هي الكلمة التي تحتاجها عند الحلاق: saçımı kestirmek istiyorum.
=== lesson
title|Reported speech|الكلام المنقول
unit|8|صيغ الفعل|Verb forms
en|To report a statement, use -dığını söyledi: geliyorum becomes geldiğini söyledi.
en|To report a question, use -eceğini sordu: gelecek misin becomes geleceğini sordu (he asked whether you would come).
en|diye quotes the words directly: Yarın gel diye söyledi (he said "come tomorrow").
en|For an order reported indirectly, use the infinitive plus söyledi: gelmemi söyledi (he told me to come).
ar|لنقل خبر استخدم -dığını söyledi: geliyorum ← geldiğini söyledi.
ar|ولنقل سؤال استخدم -eceğini sordu: gelecek misin ← geleceğini sordu (سأل إن كنت ستأتي).
ar|‎diye تنقل الكلام حرفياً: Yarın gel diye söyledi (قال: تعال غداً).
ar|ولنقل أمر استخدم المصدر مع söyledi: gelmemi söyledi (قال لي أن آتي).
ex|Geldiğini söyledi.|قال إنه جاء.|He said that he came.
ex|Ne zaman geleceğini sordu.|سأل عن موعد مجيئك.|He asked when you would come.
ex|Bana bekle dedi.|قال لي انتظر.|He told me to wait.
ex|Yarın gelmemi istedi.|طلب مني أن آتي غداً.|He asked me to come tomorrow.
tip|Turkish keeps the original tense inside the report: geliyorum becomes geliyorum dedi.|التركية تحافظ على زمن الكلام الأصلي: geliyorum تصير geliyorum dedi.
=== lesson
title|Comparatives, en, kadar|المقارنة
unit|8|صيغ الفعل|Verb forms
en|daha plus an adjective is the comparative: daha büyük (bigger), daha güzel (more beautiful).
en|The standard of comparison takes -dan/-den: senden daha uzun (taller than you).
en|en plus an adjective is the superlative: en büyük (the biggest), en güzel (the most beautiful).
en|kadar means "as much as" or "up to": senin kadar (as much as you), eve kadar (up to the house).
ar|‎daha مع الصفة هي صيغة المقارنة: daha büyük (أكبر)، daha güzel (أجمل).
ar|المقارَن به يأخذ -dan/-den: senden daha uzun (أطول منك).
ar|‎en مع الصفة هي التفضيل: en büyük (الأكبر)، en güzel (الأجمل).
ar|‎kadar تعني «بمقدار» أو «حتى»: senin kadar (بقدرك)، eve kadar (حتى البيت).
ex|Bu ev daha büyük.|هذا البيت أكبر.|This house is bigger.
ex|Senden daha hızlı koşuyorum.|أركض أسرع منك.|I run faster than you.
ex|En sevdiğim renk mavi.|لوني المفضل هو الأزرق.|My favourite colour is blue.
ex|Eve kadar yürüdük.|مشينا حتى البيت.|We walked up to the house.
tip|Turkish has no "-er" ending: always daha for comparison and en for the top.|لا توجد لاحقة مقارنة في التركية: استخدم daha للمقارنة وen للتفضيل دائماً.
=== lesson
title|Emphasis and small particles|التوكيد والأدوات
unit|8|صيغ الفعل|Verb forms
en|de/da means "too" or "also" and is written separately: Ben de geliyorum (I am coming too).
en|bile means "even": Çocuk bile biliyor (even a child knows).
en|sadece and yalnız mean "only": Sadece bir tane var (there is only one).
en|Word order carries emphasis: the word just before the verb is the important one. Ben çay içiyorum (it is tea that I drink).
ar|‎de/da تعني «أيضاً» وتُكتب منفصلة: Ben de geliyorum (أنا أيضاً آتٍ).
ar|‎bile تعني «حتى»: Çocuk bile biliyor (حتى الطفل يعرف).
ar|‎sadece وyalnız تعنيان «فقط»: Sadece bir tane var (يوجد واحد فقط).
ar|ترتيب الكلمات يحمل التوكيد: الكلمة قبل الفعل مباشرة هي المهمة. Ben çay içiyorum.
ex|Ben de geliyorum.|أنا أيضاً آتٍ.|I am coming too.
ex|Çay da istiyorum.|أريد شاياً أيضاً.|I want tea too.
ex|Sadece seni bekliyorum.|أنتظرك فقط.|I am waiting only for you.
ex|Bunu bile bilmiyor.|حتى هذا لا يعرفه.|He does not even know this.
tip|de/da as "too" is a separate word; -de is the locative suffix. Ben de (me too) versus evde (at home).|‎de/da بمعنى «أيضاً» كلمة منفصلة، و-de لاحقة المكان. Ben de مقابل evde.
=== lesson
title|Formal Turkish and review|التركية الرسمية ومراجعة
unit|8|صيغ الفعل|Verb forms
en|Formal writing uses -dir, -mektedir and the plural siz: Bu konuda bilgi verilmektedir (information is given on this subject).
en|Letters open with Sayın (Dear) and close with Saygılarımla (yours sincerely).
en|The whole course in one line: harmony decides the vowel, the ending carries the meaning, and the verb goes last.
en|Review plan: read one lesson a day, answer ten quiz questions on it, then say three sentences about your own day.
ar|الكتابة الرسمية تستخدم -dir و-mektedir وضمير siz: Bu konuda bilgi verilmektedir.
ar|تُفتتح الرسائل بـSayın وتُختم بـSaygılarımla.
ar|الدورة كلها في سطر: التناغم يحدد الحركة، واللاحقة تحمل المعنى، والفعل يأتي آخراً.
ar|خطة المراجعة: اقرأ درساً في اليوم، ثم حل عشرة أسئلة عليه، ثم قل ثلاث جمل عن يومك.
ex|Sayın Ahmet Bey,|حضرة السيد أحمد،|Dear Mr Ahmet,
ex|Saygılarımla.|مع أطيب التحيات.|Yours sincerely.
ex|Bu form doldurulmalıdır.|يجب تعبئة هذا النموذج.|This form must be filled in.
ex|Bilgi almak istiyorum.|أريد الحصول على معلومات.|I would like information.
tip|Formal Turkish is the same grammar with longer endings. Learn to read it before you write it.|التركية الرسمية هي النحو نفسه بلواحق أطول. تعلّم قراءتها قبل أن تكتبها.
''');

final a2Dialogs = parseDialogs('''
=== dialog
title|At the doctor|عند الطبيب
note|Ağrıyor means "it hurts": başım ağrıyor (my head hurts). Say the body part with a possessive ending.|‎Ağrıyor تعني «يؤلم»: başım ağrıyor (رأسي يؤلمني). قل عضو الجسم مع لاحقة الملكية.
ln|Şikayetiniz nedir?|ما شكواك؟|What is your complaint?
ln|İki gündür boğazım ağrıyor.|حلقي يؤلمني منذ يومين.|My throat has hurt for two days.
ln|Ateşiniz var mı?|هل لديك حمى؟|Do you have a fever?
ln|Dün akşam vardı, şimdi biraz düştü.|كانت لدي مساء أمس، والآن انخفضت قليلاً.|I had one last night, now it is a bit lower.
ln|Boğazınıza bakayım. Biraz açın lütfen.|دعني أنظر إلى حلقك. افتح قليلاً من فضلك.|Let me look at your throat. Open a little, please.
ln|Ciddi bir şey mi?|هل الأمر خطير؟|Is it something serious?
ln|Hayır, basit bir enfeksiyon. Bu ilacı günde iki kere alın.|لا، التهاب بسيط. خذ هذا الدواء مرتين يومياً.|No, a simple infection. Take this medicine twice a day.
ln|Teşekkür ederim doktor bey.|شكراً دكتور.|Thank you, doctor.
=== dialog
title|Booking a hotel|حجز فندق
note|Bir gece means one night; iki gece kalmak istiyorum is "I want to stay two nights".|‎Bir gece تعني ليلة واحدة، وiki gece kalmak istiyorum تعني «أريد الإقامة ليلتين».
ln|İyi akşamlar, size nasıl yardımcı olabilirim?|مساء الخير، كيف يمكنني مساعدتكم؟|Good evening, how can I help?
ln|İki gece için bir oda istiyorum.|أريد غرفة لليلتين.|I would like a room for two nights.
ln|Tek kişilik mi, çift kişilik mi?|فردية أم مزدوجة؟|Single or double?
ln|Çift kişilik, mümkünse deniz manzaralı.|مزدوجة، ويُفضّل بإطلالة على البحر إن أمكن.|Double, with a sea view if possible.
ln|Kahvaltı dahil, gecelik bin iki yüz lira.|شاملة الفطور، ألف ومئتا ليرة لليلة.|Breakfast included, one thousand two hundred lira a night.
ln|Kredi kartıyla ödeyebilir miyim?|هل يمكنني الدفع ببطاقة الائتمان؟|Can I pay by credit card?
ln|Tabii. Pasaportunuzu alabilir miyim?|طبعاً. هل آخذ جواز سفركم؟|Of course. May I have your passport?
ln|Buyurun. Giriş saat kaçta?|تفضل. متى موعد الدخول؟|Here it is. What time is check-in?
=== dialog
title|Plans for the weekend|خطط نهاية الأسبوع
note|The suffix -elim/-alım means "let us": gidelim (let us go), yapalım (let us do).|اللاحقة -elim/-alım تعني «لنفعل»: gidelim (لنذهب)، yapalım (لنفعل).
ln|Hafta sonu ne yapacaksın?|ماذا ستفعل في نهاية الأسبوع؟|What will you do at the weekend?
ln|Cumartesi çalışacağım, pazar günü boşum.|سأعمل السبت، والأحد متفرغ.|I will work on Saturday, Sunday I am free.
ln|Pazar günü denize gidelim mi?|هل نذهب إلى البحر يوم الأحد؟|Shall we go to the sea on Sunday?
ln|Harika olur. Hava güzel olacak mı?|سيكون رائعاً. هل سيكون الجو جميلاً؟|That would be great. Will the weather be nice?
ln|Tahmine göre güneşli ve sıcak.|حسب التوقعات مشمس وحار.|The forecast says sunny and hot.
ln|O zaman erken çıkalım, kalabalık olmasın.|إذن لنخرج مبكراً حتى لا يكون مزدحماً.|Then let us leave early so it is not crowded.
ln|Sekizde seni evden alırım.|سآخذك من البيت في الثامنة.|I will pick you up at eight.
ln|Anlaştık, görüşürüz!|اتفقنا، نتلاقى!|Agreed, see you!
=== dialog
title|Reading: my day|قراءة: يومي
note|Read the text first, then listen to it, then answer the questions in the Reading section.|اقرأ النص أولاً، ثم استمع إليه، ثم أجب عن الأسئلة في قسم القراءة.
ln|Benim adım Meryem.|اسمي مريم.|My name is Meryem.
ln|Sabah yedide kalkıyorum ve kahvaltı yapıyorum.|أستيقظ في السابعة صباحاً وأتناول الفطور.|I get up at seven and have breakfast.
ln|Saat sekizde otobüse biniyorum.|في الثامنة أستقل الباص.|At eight I get on the bus.
ln|İş yerim eve yakın, yol yirmi dakika sürüyor.|مكان عملي قريب من البيت، والطريق يستغرق عشرين دقيقة.|My workplace is close to home, the trip takes twenty minutes.
ln|Akşam altıda evde oluyorum.|أصل البيت في السادسة مساءً.|I am home at six in the evening.
ln|Yemekten sonra Türkçe çalışıyorum.|بعد الطعام أدرس التركية.|After dinner I study Turkish.
ln|Gece on birde uyuyorum.|أنام في الحادية عشرة ليلاً.|I go to sleep at eleven at night.
=== dialog
title|Reading: a trip to Istanbul|قراءة: رحلة إلى إسطنبول
note|The -mış past is the tense of a trip you are describing afterwards: gitmişiz, görmüşüz.|الماضي -mış هو زمن الرحلة التي تصفها بعدها: gitmişiz، görmüşüz.
ln|Geçen yaz ailemle İstanbul'a gittik.|في الصيف الماضي ذهبنا مع عائلتي إلى إسطنبول.|Last summer we went to Istanbul with my family.
ln|Üç gün kaldık.|بقينا ثلاثة أيام.|We stayed three days.
ln|Birinci gün Sultanahmet'i gezdik.|في اليوم الأول تجولنا في السلطان أحمد.|On the first day we toured Sultanahmet.
ln|Ayasofya çok büyükmüş, gerçekten etkileyiciydi.|يقال إن آيا صوفيا كبيرة جداً، كانت مؤثرة حقاً.|Hagia Sophia is apparently very big, it was truly impressive.
ln|İkinci gün vapurla Kadıköy'e geçtik.|في اليوم الثاني عبرنا بالباخرة إلى قاضي كوي.|On the second day we crossed to Kadıköy by ferry.
ln|Orada balık ekmek yedik.|أكلنا هناك سمكاً في الخبز.|We ate fish bread there.
ln|Üçüncü gün alışveriş yaptık ve döndük.|في اليوم الثالث تسوقنا وعدنا.|On the third day we shopped and returned.
ln|İstanbul'u tekrar görmek istiyorum.|أريد أن أرى إسطنبول مرة أخرى.|I want to see Istanbul again.
=== dialog
title|A job interview|مقابلة عمل
note|Deneyim is experience, and -mek istiyorum is the polite way to state what you want.|‎Deneyim هي الخبرة، و-mek istiyorum طريقة مؤدبة للتعبير عما تريد.
ln|Hoş geldiniz, buyurun oturun.|أهلاً بكم، تفضلوا بالجلوس.|Welcome, please sit down.
ln|Teşekkür ederim.|شكراً لكم.|Thank you.
ln|Bize kendinizden bahseder misiniz?|هل تحدثنا عن نفسك؟|Could you tell us about yourself?
ln|Üç yıl satış deneyimim var ve Türkçe öğreniyorum.|لدي ثلاث سنوات خبرة في المبيعات وأتعلم التركية.|I have three years of sales experience and I am learning Turkish.
ln|Neden bu işi istiyorsunuz?|لماذا تريد هذا العمل؟|Why do you want this job?
ln|Şirketinizi geliştirebileceğime inanıyorum.|أعتقد أنني أستطيع تطوير شركتكم.|I believe I can help your company grow.
ln|Ne zaman başlayabilirsiniz?|متى يمكنك البدء؟|When can you start?
ln|Hemen başlayabilirim.|أستطيع البدء فوراً.|I can start immediately.
=== dialog
title|Renting a flat|استئجار شقة
note|Kiracı is tenant, kira is rent, depozito is the deposit.|‎Kiracı هو المستأجر، وkira الإيجار، وdepozito التأمين.
ln|Daireyi görebilir miyim?|هل يمكنني رؤية الشقة؟|May I see the flat?
ln|Tabii, buyurun.|طبعاً، تفضلوا.|Of course, come in.
ln|Kaç odalı?|كم غرفة فيها؟|How many rooms?
ln|İki oda ve bir salon.|غرفتان وصالة.|Two rooms and a living room.
ln|Kira ne kadar, depozito var mı?|كم الإيجار، وهل يوجد تأمين؟|How much is the rent, is there a deposit?
ln|Aylık altı bin lira, iki aylık depozito.|ستة آلاف ليرة شهرياً، وتأمين شهرين.|Six thousand lira a month, two months' deposit.
ln|Faturalar dahil mi?|هل الفواتير مشمولة؟|Are the bills included?
ln|Su ve aidat dahil, elektrik ayrı.|الماء ورسوم العمارة مشمولة، والكهرباء منفصلة.|Water and building fees included, electricity separate.
=== dialog
title|A complaint at a shop|شكوى في دكان
note|Bozuk means broken or faulty; değiştirmek is to exchange.|‎Bozuk تعني معطل أو تالف، وdeğiştirmek أن يستبدل.
ln|Buyurun, yardımcı olabilir miyim?|تفضل، هل يمكنني المساعدة؟|Hello, may I help you?
ln|Dün aldığım telefon bozuk çıktı.|الهاتف الذي اشتريته أمس ظهر معطلاً.|The phone I bought yesterday turned out faulty.
ln|Ne gibi bir sorun var?|ما نوع المشكلة؟|What kind of problem is there?
ln|Açılmıyor. Fişim yanımda.|لا يفتح. الفاتورة معي.|It does not turn on. I have the receipt.
ln|Anlıyorum. Değiştirebiliriz.|أفهم. يمكننا استبداله.|I see. We can exchange it.
ln|Aynı modelden istiyorum.|أريد نفس الموديل.|I want the same model.
ln|Tabii, hemen bakıyorum.|طبعاً، سأنظر فوراً.|Of course, let me check right away.
ln|Teşekkür ederim, çok yardımcı oldunuz.|شكراً، لقد ساعدتموني كثيراً.|Thank you, you were very helpful.
''');

final a2Words = parseWords('''
sağlık|صحة|health|health|Sağlık en büyük zenginlik.|الصحة أكبر ثروة.
hasta|مريض|sick, patient|health|Bugün hastayım.|أنا مريض اليوم.
doktor|طبيب|doctor|health|Doktora gidiyorum.|أذهب إلى الطبيب.
hemşire|ممرضة|nurse|health|Hemşire çok ilgili.|الممرضة مهتمة جداً.
ilaç|دواء|medicine|health|İlacı günde iki kere alın.|خذ الدواء مرتين يومياً.
ağrı|ألم|pain|health|Başımda ağrı var.|عندي ألم في الرأس.
ateş|حمى، حرارة|fever|health|Ateşim var.|عندي حمى.
öksürük|سعال|cough|health|Öksürüğüm geçmedi.|سعالي لم يذهب.
grip|إنفلونزا|flu|health|Grip oldum.|أصبت بالإنفلونزا.
kan|دم|blood|health|Kan tahlili yaptırdım.|أجريت تحليل دم.
ameliyat|عملية جراحية|surgery|health|Ameliyat başarılı geçti.|نجحت العملية.
reçete|وصفة طبية|prescription|health|Reçeteniz var mı?|هل لديك وصفة؟
geçmiş olsun|شفاك الله|get well soon|health|Geçmiş olsun, dikkat et.|شفاك الله، انتبه.
iyileşmek|أن يتحسن|to recover|health|Hızla iyileşiyorum.|أتحسن بسرعة.
nefes almak|أن يتنفس|to breathe|health|Derin nefes alın.|خذ نفساً عميقاً.
kilo|وزن، كيلو|weight, kilo|health|Kilo aldım.|زاد وزني.
yorgunluk|تعب|tiredness|health|Yorgunluktan uyudum.|نمت من التعب.
uyku|نوم|sleep|health|Uyku çok önemli.|النوم مهم جداً.
diyet|حمية|diet|health|Diyet yapıyorum.|أتبع حمية.
baş|رأس|head|health|Başım ağrıyor.|رأسي يؤلمني.
karın|بطن|stomach|health|Karnım aç.|بطني جائع.
boğaz|حلق|throat|health|Boğazım acıyor.|حلقي يؤلم.
seyahat|سفر|travel|travel|Seyahat etmeyi seviyorum.|أحب السفر.
yolculuk|رحلة|journey|travel|Yolculuk üç saat sürdü.|استغرقت الرحلة ثلاث ساعات.
uçak|طائرة|plane|travel|Uçak saat onda kalkıyor.|الطائرة تقلع في العاشرة.
tren|قطار|train|travel|Tren kalabalık.|القطار مزدحم.
otobüs|باص|bus|travel|Otobüs geç kaldı.|تأخر الباص.
bavul|حقيبة سفر|suitcase|travel|Bavulum ağır.|حقيبتي ثقيلة.
pasaport|جواز سفر|passport|travel|Pasaportumu gösterdim.|أظهرت جواز سفري.
vize|تأشيرة|visa|travel|Vizem var.|لدي تأشيرة.
gümrük|جمارك|customs|travel|Gümrükte bekledik.|انتظرنا في الجمارك.
rezervasyon|حجز|reservation|travel|Rezervasyonum var.|لدي حجز.
koltuk|مقعد|seat|travel|Pencere kenarı koltuk istiyorum.|أريد مقعداً بجانب النافذة.
rötar|تأخير|delay|travel|Uçuşta rötar var.|هناك تأخير في الرحلة.
valiz|حقيبة سفر|luggage|travel|Valizim kayboldu.|ضاعت حقيبتي.
turist|سائح|tourist|travel|Burada çok turist var.|هنا سياح كثيرون.
harita|خريطة|map|travel|Haritaya bakıyorum.|أنظر إلى الخريطة.
sınır|حدود|border|travel|Sınır yakın.|الحدود قريبة.
konaklama|إقامة|accommodation|travel|Konaklama dahil mi?|هل الإقامة مشمولة؟
gidiş dönüş|ذهاب وعودة|return ticket|travel|Gidiş dönüş bilet aldım.|اشتريت تذكرة ذهاب وعودة.
iş görüşmesi|مقابلة عمل|job interview|work|Yarın iş görüşmem var.|غداً لدي مقابلة عمل.
maaş|راتب|salary|work|Maaşım ayın sonunda yatıyor.|راتبي يُدفع آخر الشهر.
müdür|مدير|manager|work|Müdür toplantıda.|المدير في الاجتماع.
çalışan|موظف|employee|work|Şirkette yüz çalışan var.|في الشركة مئة موظف.
şirket|شركة|company|work|Şirket büyüyor.|الشركة تكبر.
toplantı|اجتماع|meeting|work|Toplantı saat ikide.|الاجتماع في الثانية.
rapor|تقرير|report|work|Raporu yarın vereceğim.|سأقدم التقرير غداً.
proje|مشروع|project|work|Proje tamamlandı.|اكتمل المشروع.
müşteri|عميل|customer|work|Müşteri memnun.|العميل راضٍ.
sözleşme|عقد|contract|work|Sözleşmeyi imzaladım.|وقعت العقد.
izin|إجازة|leave, permission|work|İzin istiyorum.|أطلب إجازة.
mesai|دوام|working hours|work|Mesai sekizde başlıyor.|الدوام يبدأ في الثامنة.
deneyim|خبرة|experience|work|Üç yıl deneyimim var.|لدي ثلاث سنوات خبرة.
başvuru|طلب توظيف|application|work|Başvurumu gönderdim.|أرسلت طلبي.
ofis|مكتب|office|work|Ofis sessiz.|المكتب هادئ.
görev|مهمة|task|work|Bu görev benim.|هذه المهمة لي.
sonuç|نتيجة|result|work|Sonuç iyi.|النتيجة جيدة.
hedef|هدف|goal|work|Hedefimize ulaştık.|وصلنا إلى هدفنا.
ekip|فريق|team|work|Ekibim küçük.|فريقي صغير.
ücret|أجر|fee, pay|work|Ücret ne kadar?|كم الأجر؟
çalışma saatleri|ساعات العمل|working hours|work|Çalışma saatleri değişti.|تغيرت ساعات العمل.
istemek|أن يريد|to want|verb2|Bir şey istemek istiyorum.|أريد أن أطلب شيئاً.
denemek|أن يحاول|to try|verb2|Yeniden deneyeceğim.|سأحاول مرة أخرى.
başarmak|أن ينجح|to succeed|verb2|Sonunda başardım.|نجحت أخيراً.
kaybetmek|أن يفقد|to lose|verb2|Anahtarımı kaybettim.|فقدت مفتاحي.
kazanmak|أن يكسب|to win, to earn|verb2|Her ay para kazanıyorum.|أكسب مالاً كل شهر.
açıklamak|أن يشرح|to explain|verb2|Lütfen açıklar mısınız?|هل تشرحون من فضلكم؟
hatırlamak|أن يتذكر|to remember|verb2|Seni hatırlıyorum.|أتذكرك.
unutmak|أن ينسى|to forget|verb2|Adını unuttum.|نسيت اسمك.
tanımak|أن يعرف شخصاً|to know (a person)|verb2|Onu tanıyor musun?|هل تعرفه؟
davet etmek|أن يدعو|to invite|verb2|Sizi yemeğe davet ediyorum.|أدعوكم إلى الطعام.
teşekkür etmek|أن يشكر|to thank|verb2|Yardımınız için teşekkür ederim.|أشكركم على مساعدتكم.
özür dilemek|أن يعتذر|to apologise|verb2|Geciktiğim için özür dilerim.|أعتذر عن تأخري.
beklemek|أن ينتظر|to wait|verb2|Biraz bekleyin lütfen.|انتظروا قليلاً من فضلكم.
hazırlamak|أن يحضّر|to prepare|verb2|Yemek hazırlıyorum.|أحضّر الطعام.
bitirmek|أن ينهي|to finish|verb2|İşi bitirdim.|أنهيت العمل.
başlamak|أن يبدأ|to start|verb2|Ders başlıyor.|يبدأ الدرس.
devam etmek|أن يستمر|to continue|verb2|Devam edin lütfen.|تابعوا من فضلكم.
anlatmak|أن يروي|to tell|verb2|Bana hikâyeyi anlat.|احكِ لي القصة.
göstermek|أن يُظهر|to show|verb2|Yolu gösterir misiniz?|هل تدلونني على الطريق؟
sormak|أن يسأل|to ask|verb2|Bir şey sorabilir miyim?|هل يمكنني أن أسأل؟
cevaplamak|أن يجيب|to answer|verb2|Soruyu cevapladım.|أجبت عن السؤال.
hissetmek|أن يشعر|to feel|verb2|Kendimi iyi hissediyorum.|أشعر أنني بخير.
ve|و|and|link2|Çay ve kahve.|شاي وقهوة.
ama|لكن|but|link2|Güzel ama pahalı.|جميل لكنه غالٍ.
çünkü|لأن|because|link2|Gelmiyorum çünkü hastayım.|لا آتي لأنني مريض.
veya|أو|or|link2|Çay veya kahve?|شاي أو قهوة؟
hem|كلاً من|both|link2|Hem çay hem kahve var.|يوجد شاي وقهوة.
fakat|لكن (رسمي)|but (formal)|link2|Geldi fakat erken gitti.|جاء لكنه ذهب مبكراً.
eğer|إذا|if|link2|Eğer gelirsen ararım.|إذا أتيت سأتصل.
yani|أعني|that is|link2|Yani anlamadım.|أعني أنني لم أفهم.
ayrıca|بالإضافة|also, besides|link2|Ayrıca bir çay alayım.|وبالإضافة، سآخذ شاياً.
bu yüzden|لهذا السبب|therefore|link2|Yağmur var, bu yüzden gelmiyorum.|هناك مطر، لهذا لا آتي.
ondan sonra|بعد ذلك|after that|link2|Ondan sonra eve gittik.|بعد ذلك ذهبنا إلى البيت.
bunun için|لهذا|for this reason|link2|Bunun için bekledim.|لهذا انتظرت.
ancak|لكن، فقط|however, only|link2|Ancak bir kişi geldi.|جاء شخص واحد فقط.
hemen|فوراً|immediately|link2|Hemen geliyorum.|آتي فوراً.
bazen|أحياناً|sometimes|link2|Bazen erken kalkarım.|أحياناً أستيقظ باكراً.
her zaman|دائماً|always|link2|Her zaman çay içerim.|أشرب الشاي دائماً.
hiç|أبداً|never, none|link2|Hiç bilmiyorum.|لا أعرف أبداً.
zaten|أصلاً|already, anyway|link2|Zaten biliyorum.|أعرف أصلاً.
belki de|ربما أيضاً|perhaps|link2|Belki de haklısın.|ربما أنت محق.
günlük|يومي|daily|daily|Günlük hayatım sade.|حياتي اليومية بسيطة.
alışveriş|تسوق|shopping|daily|Alışverişe gidiyorum.|أذهب للتسوق.
temizlik|تنظيف|cleaning|daily|Temizlik yapıyorum.|أقوم بالتنظيف.
yemek pişirmek|أن يطبخ|to cook|daily|Akşam yemek pişiriyorum.|أطبخ مساءً.
bulaşık|جلي الأطباق|dishes|daily|Bulaşıkları yıkadım.|غسلت الأطباق.
çamaşır|غسيل|laundry|daily|Çamaşır yıkıyorum.|أغسل الملابس.
kahve içmek|أن يشرب قهوة|to drink coffee|daily|Sabah kahve içerim.|أشرب القهوة صباحاً.
buluşmak|أن يتلاقى|to meet|daily|Yedide buluşuyoruz.|نتلاقى في السابعة.
gezmek|أن يتمشى|to stroll|daily|Hafta sonu geziyoruz.|نتنزه في نهاية الأسبوع.
dinlenmek|أن يستريح|to rest|daily|Biraz dinleneyim.|سأستريح قليلاً.
telefon etmek|أن يتصل|to call|daily|Anneme telefon ettim.|اتصلت بأمي.
mesaj|رسالة|message|daily|Mesajını aldım.|وصلتني رسالتك.
randevu|موعد|appointment|daily|Doktor randevum var.|لدي موعد مع الطبيب.
fatura|فاتورة|bill|daily|Faturayı ödedim.|دفعت الفاتورة.
kira|إيجار|rent|daily|Kira çok yüksek.|الإيجار مرتفع جداً.
komşuluk|جيرة|neighbourliness|daily|Komşuluk güzel bir şey.|الجيرة شيء جميل.
pazar günü|يوم الأحد|Sunday|daily|Pazar günü dinleniyorum.|أرتاح يوم الأحد.
sabah kahvaltısı|فطور الصباح|breakfast|daily|Sabah kahvaltısı hazır.|فطور الصباح جاهز.
öğle arası|استراحة الغداء|lunch break|daily|Öğle arası bir saat.|استراحة الغداء ساعة.
akşam yemeği|العشاء|dinner|daily|Akşam yemeği saat sekizde.|العشاء في الثامنة.
yorgun|متعب|tired|feel|Bugün çok yorgunum.|أنا متعب جداً اليوم.
mutlu|سعيد|happy|feel|Seni gördüğüme mutluyum.|سعيد برؤيتك.
üzgün|حزين|sad|feel|Neden üzgünsün?|لماذا أنت حزين؟
kızgın|غاضب|angry|feel|Patron kızgın.|المدير غاضب.
endişeli|قلق|worried|feel|Biraz endişeliyim.|أنا قلق قليلاً.
heyecanlı|متحمس|excited|feel|Sınav için heyecanlıyım.|أنا متحمس للامتحان.
sakin|هادئ|calm|feel|Sakin ol lütfen.|اهدأ من فضلك.
yalnız|وحيد|lonely|feel|Bazen yalnız hissediyorum.|أشعر بالوحدة أحياناً.
memnun|راضٍ|pleased|feel|Sonuçtan memnunum.|أنا راضٍ عن النتيجة.
korkmak|أن يخاف|to fear|feel|Karanlıktan korkuyorum.|أخاف من الظلام.
sevinmek|أن يفرح|to be glad|feel|Geldiğine sevindim.|فرحت بمجيئك.
üzülmek|أن يحزن|to be sad|feel|Bu habere üzüldüm.|حزنت لهذا الخبر.
şikayet etmek|أن يشكو|to complain|feel|Gürültüden şikayet ediyorum.|أشكو من الضجيج.
gurur duymak|أن يفتخر|to be proud|feel|Seninle gurur duyuyorum.|أفتخر بك.
merak etmek|أن يقلق، أن يهتم|to wonder, to worry|feel|Merak etme, her şey iyi.|لا تقلق، كل شيء بخير.
şehir merkezi|مركز المدينة|city centre|city|Şehir merkezi kalabalık.|مركز المدينة مزدحم.
belediye|بلدية|municipality|city|Belediye yeni park yaptı.|البلدية بنت حديقة جديدة.
trafik|مرور|traffic|city|Trafik çok yoğun.|المرور كثيف جداً.
metro|مترو|metro|city|Metro ile gidiyorum.|أذهب بالمترو.
taksi|تاكسي|taxi|city|Taksi çağırabilir misiniz?|هل يمكنكم طلب تاكسي؟
yaya|راجل|pedestrian|city|Yaya geçidi burada.|ممر المشاة هنا.
kavşak|تقاطع|junction|city|Kavşakta sağa dönün.|انعطف يميناً عند التقاطع.
bina|مبنى|building|city|Bina çok yüksek.|المبنى مرتفع جداً.
cadde|جادة|avenue|city|Cadde geniş.|الجادة واسعة.
mahalle|حي|neighbourhood|city|Mahallemiz sessiz.|حيّنا هادئ.
güvenlik|أمن|security|city|Güvenlik iyi.|الأمن جيد.
postane|مكتب بريد|post office|city|Postane nerede?|أين مكتب البريد؟
banka|بنك|bank|city|Banka saat dokuzda açılıyor.|البنك يفتح في التاسعة.
hastane acil|طوارئ المستشفى|emergency|city|Acil servise gittik.|ذهبنا إلى الطوارئ.
itfaiye|إطفاء|fire brigade|city|İtfaiye geldi.|جاءت الإطفاء.
polis|شرطة|police|city|Polisi arayın.|اتصلوا بالشرطة.
otopark|موقف سيارات|car park|city|Otopark dolu.|الموقف ممتلئ.
sokak lambası|مصباح شارع|street light|city|Sokak lambası yanmıyor.|مصباح الشارع لا يعمل.
hava|طقس، هواء|weather, air|nature|Hava çok güzel.|الجو جميل جداً.
yağmur|مطر|rain|nature|Yağmur başladı.|بدأ المطر.
kar|ثلج|snow|nature|Kar yağıyor.|الثلج ينزل.
güneş|شمس|sun|nature|Güneş açtı.|طلعت الشمس.
rüzgar|ريح|wind|nature|Rüzgar kuvvetli.|الريح قوية.
bulut|سحابة|cloud|nature|Bulutlar koyu.|السحب داكنة.
sıcaklık|درجة الحرارة|temperature|nature|Sıcaklık otuz derece.|درجة الحرارة ثلاثون.
ağaç|شجرة|tree|nature|Ağaçlar yeşil.|الأشجار خضراء.
çiçek|زهرة|flower|nature|Çiçekler açtı.|تفتحت الزهور.
hayvan|حيوان|animal|nature|Hayvanları seviyorum.|أحب الحيوانات.
kuş|طائر|bird|nature|Kuşlar uçuyor.|الطيور تطير.
deniz kenarı|ساحل البحر|seaside|nature|Deniz kenarında yürüdük.|تمشينا على ساحل البحر.
göl|بحيرة|lake|nature|Göl sakin.|البحيرة هادئة.
nehir|نهر|river|nature|Nehir uzun.|النهر طويل.
toprak|تراب، أرض|soil, land|nature|Toprak verimli.|الأرض خصبة.
gökyüzü|سماء|sky|nature|Gökyüzü mavi.|السماء زرقاء.
mevsim|فصل|season|nature|En sevdiğim mevsim ilkbahar.|فصلي المفضل الربيع.
ilkbahar|ربيع|spring|nature|İlkbaharda çiçekler açar.|في الربيع تتفتح الزهور.
yaz|صيف|summer|nature|Yaz çok sıcak.|الصيف حار جداً.
sonbahar|خريف|autumn|nature|Sonbaharda yapraklar düşer.|في الخريف تتساقط الأوراق.
kış|شتاء|winter|nature|Kış uzun sürüyor.|الشتاء طويل.
''');

final a2Quiz = parseQuiz('''
q|Which sentence reports something you did not see yourself?|أي جملة تنقل شيئاً لم تره بنفسك؟|Ali gelmiş.~Ali geldi.~Ali geliyor.~Ali gelecek.|0|-mış marks reported or inferred information.|‎-mış تدل على خبر منقول أو مستنتج.
q|Which sentence reports something you saw?|أي جملة تنقل شيئاً رأيته؟|Ali geldi.~Ali gelmiş.~Ali geliyormuş.~Ali gelmişti.|0|-dı is the past you witnessed.|‎-dı هو الماضي الذي شهدته.
q|Past continuous of gelmek, I|الماضي المستمر من gelmek مع «أنا»|geliyordum~geldim~geliyorum~geleceğim|0|yor plus du: gel-iyor-du-m.|‎yor مع du: gel-iyor-du-m.
q|"I used to work here"|«كنت أعمل هنا سابقاً»|Eskiden burada çalışıyordum.~Eskiden burada çalıştım.~Eskiden burada çalışıyorum.~Eskiden burada çalışacağım.|0|Eskiden with -yordu marks a past habit.|‎Eskiden مع -yordu تدل على عادة ماضية.
q|Future of gelmek, we|المستقبل من gelmek مع «نحن»|geleceğiz~geliyoruz~geldik~geleceksiniz|0|ecek plus iz, and k softens to ğ: gel-eceğ-iz.|‎ecek مع iz، وتلين k إلى ğ: gel-eceğ-iz.
q|"I will not come"|«لن آتي»|Gelmeyeceğim.~Gelmiyorum.~Gelmedim.~Gelmem.|0|Negative future: gel-me-yeceğ-im.|المستقبل المنفي: gel-me-yeceğ-im.
q|"I was going to come"|«كنت سآتي»|Gelecektim.~Geleceğim.~Geliyordum.~Geldim.|0|The past of the future is -acaktı: gel-ecek-ti-m.|ماضي المستقبل -acaktı: gel-ecek-ti-m.
q|Aorist of yapmak, I|المضارع الاعتيادي من yapmak مع «أنا»|yaparım~yapırım~yapyorum~yapacakım|0|Stems ending in a take -ar: yap-ar-ım.|الجذور المنتهية بـa تأخذ -ar: yap-ar-ım.
q|"I do not smoke"|«لا أدخن»|Sigara içmem.~Sigara içmiyorum.~Sigara içmedim.~Sigara içmemek.|0|The aorist negative is one word: iç-me-m.|نفي المضارع الاعتيادي كلمة واحدة: iç-me-m.
q|Which is a polite offer?|أي عبارة عرض مؤدب؟|Çay içer misin?~Çay içtin mi?~Çay içiyor musun?~Çay iç!|0|The aorist question makes an offer.|سؤال المضارع الاعتيادي يصنع عرضاً.
q|"You must not smoke here"|«يجب ألا تدخن هنا»|Burada sigara içmemelisin.~Burada sigara içmelisin.~Burada sigara içemezsin.~Burada sigara içmezsin.|0|-mamalı is the negative of necessity.|‎-mamalı هي نفي الوجوب.
q|"I have to work today"|«مضطر للعمل اليوم»|Bugün çalışmak zorundayım.~Bugün çalışmalıyım mı?~Bugün çalışıyorum zorunda.~Bugün çalışmak lazım mı?|0|-mak zorunda states an obligation with no choice.|‎-mak zorunda تفيد الإلزام بلا خيار.
q|"I need to go" in everyday speech|«عليّ الذهاب» في الكلام اليومي|Gitmem lazım.~Gitmek lazım ben.~Gidiyorum lazım.~Gitmeliyim lazım.|0|lazım with the verb form: git-me-m lazım.|‎lazım مع صيغة الفعل: git-me-m lazım.
q|Past ability: "I could not come"|القدرة في الماضي: «لم أتمكن من المجيء»|Gelemedim.~Gelemem.~Gelmedim.~Gelemiyorum.|0|The negative ability in the past is gele-me-dim.|القدرة المنفية في الماضي gele-me-dim.
q|Future ability: "I will be able to come"|القدرة في المستقبل: «سأتمكن من المجيء»|Gelebileceğim.~Gelebilirim.~Geleceğim.~Gelebildim.|0|Ability plus the future: gel-ebil-eceğ-im.|القدرة مع المستقبل: gel-ebil-eceğ-im.
q|"If you come, call me"|«لو أتيت اتصل بي»|Gelirsen beni ara.~Gelince beni ara.~Geldin mi beni ara.~Gelirken beni ara.|0|The conditional -sa/-se with the aorist: gel-ir-se-n.|الشرط -sa/-se مع المضارع الاعتيادي: gel-ir-se-n.
q|"If only I had come earlier"|«ليتني جئت أبكر»|Keşke daha erken gelseydim.~Keşke daha erken gelirim.~Keşke daha erken geliyorum.~Keşke daha erken gel.|0|keşke with the past conditional expresses a wish.|‎keşke مع ماضي الشرط تفيد التمني.
q|"The man who came"|«الرجل الذي جاء»|gelen adam~adam gelen~gelen adamı~adamı gelen|0|The relative clause comes before the noun: gelen adam.|جملة الصلة تأتي قبل الاسم: gelen adam.
q|"The book I bought"|«الكتاب الذي اشتريته»|aldığım kitap~aldım kitap~kitap aldığım~aldığımı kitap|0|Object relatives use -dığ- plus a possessive: al-dığ-ım kitap.|الموصول المفعولي يستخدم -dığ- مع الملكية: al-dığ-ım kitap.
q|"I know that he came"|«أعرف أنه جاء»|Geldiğini biliyorum.~Geldi biliyorum.~Geliyor biliyorum.~Geldiğini bilirim.|0|The noun clause takes -dığ- plus the accusative: gel-diğ-in-i.|الجملة الاسمية تأخذ -dığ- مع النصب: gel-diğ-in-i.
q|"Because he is sick"|«لأنه مريض»|Hasta olduğu için~Hasta olduğu sonra~Hasta olduğu kadar~Hasta olduğu gibi|0|-dığı için gives the reason.|‎-dığı için تفيد السبب.
q|"I went and bought it"|«ذهبت واشتريت»|Gidip aldım.~Gidince aldım.~Giderken aldım.~Gitmeden aldım.|0|-ip joins two verbs with one subject.|‎-ip تصل فعلين بفاعل واحد.
q|"When he comes"|«عندما يأتي»|gelince~gelirken~gelmeden~gelip|0|-ince means when.|‎-ince تعني «عندما».
q|"While working"|«أثناء العمل»|çalışırken~çalışınca~çalışmadan~çalışıp|0|-ken means while.|‎-ken تعني «بينما».
q|"Without looking"|«دون أن ينظر»|bakmadan~bakınca~bakarken~bakıp|0|-madan means without.|‎-madan تعني «دون».
q|"In order to learn Turkish"|«لكي يتعلم التركية»|Türkçe öğrenmek için~Türkçe öğrenince~Türkçe öğrenmeden~Türkçe öğrenirken|0|-mek için gives the purpose.|‎-mek için تفيد الغاية.
q|Which is passive?|أي جملة مبنية للمجهول؟|Kapı açıldı.~Kapıyı açtım.~Kapı açıyor.~Kapı açılacak mı?|0|The passive -ıl with no doer: kapı aç-ıl-dı.|المجهول -ıl بلا فاعل: kapı aç-ıl-dı.
q|Which is causative?|أي جملة تعدية؟|Saçımı kestirdim.~Saçımı kestim.~Saçım kesildi.~Saçımı keseceğim.|0|kestirmek means to have something cut.|‎kestirmek تعني أن تحلق عند غيره.
q|"He said that he came"|«قال إنه جاء»|Geldiğini söyledi.~Geldi söyledi.~Geliyorum söyledi.~Geldiğini dedi ki.|0|Reported statement: -dığını söyledi.|الخبر المنقول: -dığını söyledi.
q|"He asked when you would come"|«سأل متى ستأتي»|Ne zaman geleceğini sordu.~Ne zaman geleceksin sordu.~Ne zaman geldiğini sordu.~Ne zaman geliyorsun sordu.|0|Reported question: -eceğini sordu.|السؤال المنقول: -eceğini sordu.
q|Which is the comparative?|أي صيغة للمقارنة؟|daha büyük~en büyük~büyükçe~çok büyük|0|daha marks the comparative.|‎daha تدل على المقارنة.
q|Which is the superlative?|أي صيغة للتفضيل؟|en güzel~daha güzel~çok güzel~güzelce|0|en marks the superlative.|‎en تدل على التفضيل.
q|"Taller than you"|«أطول منك»|senden uzun~senin uzun~sen uzun~senden daha uzun|0|The standard takes -dan, often with daha: senden daha uzun.|المقارَن به يأخذ -dan، وغالباً مع daha: senden daha uzun.
q|"I am coming too"|«أنا أيضاً آتٍ»|Ben de geliyorum.~Ben geliyorum de.~Bende geliyorum.~Ben dahi geliyorum.|0|de as "too" is a separate word.|‎de بمعنى «أيضاً» كلمة منفصلة.
q|"Even a child knows"|«حتى الطفل يعرف»|Çocuk bile biliyor.~Çocuk de biliyor.~Çocuk sadece biliyor.~Çocuk ancak biliyor.|0|bile means even.|‎bile تعني «حتى».
q|"Only one"|«واحد فقط»|sadece bir~bir bile~bir de~bir ancak|0|sadece means only.|‎sadece تعني «فقط».
q|Which is formal?|أي صيغة رسمية؟|Bu form doldurulmalıdır.~Bu form doldur.~Bu formu doldur.~Form doldurmalı.|0|-dir and the passive make the sentence formal.|‎-dir والمجهول يجعلان الجملة رسمية.
q|"He must be asleep" (guess)|«لابد أنه نائم»|Uyumuş.~Uyudu.~Uyuyor.~Uyuyacak.|0|-mış also expresses a guess about the present.|‎-mış تفيد أيضاً التخمين في الحاضر.
q|Which word order emphasises "tea"?|أي ترتيب يوكد «الشاي»؟|Ben çay içiyorum.~Ben içiyorum çay.~Çay ben içiyorum.~İçiyorum ben çay.|0|The word before the verb carries the emphasis.|الكلمة قبل الفعل تحمل التوكيد.
q|"After eating"|«بعد الأكل»|Yemek yedikten sonra~Yemek yerken~Yemek yemeden~Yemek yiyince|0|-dıkten sonra means after doing.|‎-dıkten sonra تعني «بعد أن يفعل».
q|"While I was reading"|«بينما كنت أقرأ»|Okurken~Okuyunca~Okumadan~Okuyup|0|-rken attaches to the aorist stem: oku-r-ken.|‎-rken تُلحق بجذر المضارع الاعتيادي: oku-r-ken.
''');

/// Course 2, Turkish A2-B1.
final a2 = Pack(
  'tr2',
  'Turkish A2-B1',
  'التركية A2-B1',
  'Türkçe A2-B1',
  'Original content written for this app, checked against TDK spelling.',
  const [],
  a2Lessons,
  a2Dialogs,
  a2Words,
  a2Quiz,
);
