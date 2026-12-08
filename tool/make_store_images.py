import sys,os; sys.path.insert(0,'/tmp/frames')
from lib import *
R='/tmp/work/turkishforarabic'
pal=dict(bg1=(74,8,40),bg2=(190,50,110),accent=(255,200,87),fg=(255,255,255),fg2=(250,222,234))
B=f'{R}/assets/fonts/almarai/Almarai-ExtraBold.ttf'; Rg=f'{R}/assets/fonts/almarai/Almarai-Regular.ttf'
LB='/tmp/fonts/Roboto-Bold.ttf'; LR='/tmp/fonts/Roboto-Regular.ttf'
S=f'{R}/build/store_shots'
caps={
'ar':[('ثلاث دورات من الصفر','التركية وA2 والتركية اليومية'),('دروس بصوت وأمثلة','استمع إلى النطق واقرأ بالعربية'),('تدرب وبطاقات','أنماط تمرين وبطاقات بالتكرار المتباعد'),('اختبر نفسك','اختر الإجابة وشاهد الصواب فورا'),('تعلّم من أخطائك','الإجابة الصحيحة تظهر بوضوح'),('تابع تقدمك','سلسلة أيام وهدف يومي')],
'en-US':[('Three courses, from zero','Turkish, A2 and Everyday Turkish'),('Lessons you can hear','Listen to Turkish, read the Arabic'),('Practice and flashcards','Modes and spaced-repetition cards'),('Test yourself','Choose an answer, see it at once'),('Learn from mistakes','The right answer is clearly shown'),('Track your progress','Streak and daily goal')],
'tr-TR':[('Sıfırdan üç kurs','Türkçe, A2 ve Günlük Türkçe'),('Dinleyebileceğin dersler','Türkçeyi dinle, Arapçasını oku'),('Alıştırma ve kartlar','Modlar ve aralıklı tekrar kartları'),('Kendini sına','Cevabı seç, doğrusunu hemen gör'),('Hatalarından öğren','Doğru cevap net görünür'),('İlerlemeni takip et','Seri ve günlük hedef')]}
ft={'ar':('تعلم التركية للعرب','دروس وتمارين من الصفر'),'en-US':('Turkish for Arabic Speakers','Lessons and practice from zero'),'tr-TR':('Araplar İçin Türkçe','Sıfırdan dersler ve alıştırmalar')}
for loc,raw in (('ar','ar'),('en-US','en'),('tr-TR','en')):
    rtl=loc=='ar'; od=f'{R}/fastlane/metadata/android/{loc}/images'
    if os.path.isdir(od+'/phoneScreenshots'):
        for f in os.listdir(od+'/phoneScreenshots'): os.remove(od+'/phoneScreenshots/'+f)
    os.makedirs(od+'/phoneScreenshots',exist_ok=True)
    for i,(t,s) in enumerate(caps[loc],1):
        frame(f'{S}/{raw}/{[1,2,3,4,5,6][i-1]}.png',t,s,f'{od}/phoneScreenshots/{i:02d}.png',pal,B if rtl else LB,Rg if rtl else LR,rtl=rtl,lang='ar' if rtl else None,crop_top=0)
    feature(f'{R}/assets/icons/icon.png',ft[loc][0],ft[loc][1],[f'{S}/{raw}/1.png',f'{S}/{raw}/4.png'],f'{od}/featureGraphic.png',pal,B if rtl else LB,Rg if rtl else LR,rtl=rtl,lang='ar' if rtl else None)
