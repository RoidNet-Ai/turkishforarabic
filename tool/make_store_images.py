import sys,os; sys.path.insert(0,'/tmp/frames')
from lib import *
R='/tmp/work/turkishforarabic'
pal=dict(bg1=(74,8,40),bg2=(190,50,110),accent=(255,200,87),fg=(255,255,255),fg2=(250,222,234))
B=f'{R}/assets/fonts/almarai/Almarai-ExtraBold.ttf'; Rg=f'{R}/assets/fonts/almarai/Almarai-Regular.ttf'
LB='/tmp/fonts/Roboto-Bold.ttf'; LR='/tmp/fonts/Roboto-Regular.ttf'
S=f'{R}/build/store_shots'
caps={
'ar':[('تعلّم التركية خطوة بخطوة','دروس مرتبة من الأصوات إلى الحوارات'),('دروس واضحة بأمثلة','قواعد بسيطة وترجمة عربية'),('تدرب بطريقتك','اختر الموضوع ونمط التمرين'),('اختبر نفسك','اختر الإجابة وشاهد الصواب فورا'),('تعرف على أخطائك','الإجابة الصحيحة تظهر بوضوح'),('تابع تقدمك','كل نمط تدريب بشريط تقدم')],
'en-US':[('Learn Turkish step by step','Lessons from sounds to dialogues'),('Clear lessons with examples','Simple grammar, Arabic help'),('Practice your way','Pick a topic and a mode'),('Test yourself','Choose an answer, see it at once'),('Learn from mistakes','The right answer is clearly shown'),('Track your progress','A progress bar for every mode')],
'tr-TR':[('Türkçeyi adım adım öğren','Seslerden diyaloglara dersler'),('Örnekli, net dersler','Basit dilbilgisi, Arapça destek'),('Kendi yolunla çalış','Konu ve alıştırma türünü seç'),('Kendini sına','Cevabı seç, doğrusunu hemen gör'),('Hatalarından öğren','Doğru cevap net görünür'),('İlerlemeni takip et','Her mod için ilerleme çubuğu')]}
ft={'ar':('تعلم التركية للعرب','دروس وتمارين من الصفر'),'en-US':('Turkish for Arabic Speakers','Lessons and practice from zero'),'tr-TR':('Araplar İçin Türkçe','Sıfırdan dersler ve alıştırmalar')}
for loc,raw in (('ar','ar'),('en-US','en'),('tr-TR','en')):
    rtl=loc=='ar'; od=f'{R}/fastlane/metadata/android/{loc}/images'
    if os.path.isdir(od+'/phoneScreenshots'):
        for f in os.listdir(od+'/phoneScreenshots'): os.remove(od+'/phoneScreenshots/'+f)
    os.makedirs(od+'/phoneScreenshots',exist_ok=True)
    for i,(t,s) in enumerate(caps[loc],1):
        frame(f'{S}/{raw}/{[1,2,3,4,5,6][i-1]}.png',t,s,f'{od}/phoneScreenshots/{i:02d}.png',pal,B if rtl else LB,Rg if rtl else LR,rtl=rtl,lang='ar' if rtl else None,crop_top=0)
    feature(f'{R}/assets/icons/icon.png',ft[loc][0],ft[loc][1],[f'{S}/{raw}/1.png',f'{S}/{raw}/4.png'],f'{od}/featureGraphic.png',pal,B if rtl else LB,Rg if rtl else LR,rtl=rtl,lang='ar' if rtl else None)
