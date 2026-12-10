import sys,os; sys.path.insert(0,'/tmp/frames')
from lib import *
R='/tmp/work/turkishforarabic'
pal=dict(bg1=(74,8,40),bg2=(190,50,110),accent=(255,200,87),fg=(255,255,255),fg2=(250,222,234))
B=f'{R}/assets/fonts/cairo/Cairo-ExtraBold.ttf'; Rg=f'{R}/assets/fonts/cairo/Cairo-Regular.ttf'
LB='/tmp/fonts/Roboto-Bold.ttf'; LR='/tmp/fonts/Roboto-Regular.ttf'
S=f'{R}/build/store_shots'
caps={
'ar':[('ثلاث دورات من الصفر','التركية وA2 والتركية اليومية'),('دروس بصوت وأمثلة','استمع إلى النطق واقرأ بالعربية'),('تدرب وبطاقات','أنماط تمرين وبطاقات بالتكرار المتباعد'),('اختبر نفسك','اختر الإجابة وشاهد الصواب فورا'),('تعلّم من أخطائك','الإجابة الصحيحة تظهر بوضوح'),('تابع تقدمك','سلسلة أيام وهدف يومي')],
'en-US':[('Three courses, from zero','Turkish, A2 and Everyday Turkish'),('Lessons you can hear','Listen to Turkish, read the Arabic'),('Practice and flashcards','Modes and spaced-repetition cards'),('Test yourself','Choose an answer, see it at once'),('Learn from mistakes','The right answer is clearly shown'),('Track your progress','Streak and daily goal')],
'tr-TR':[('Sıfırdan üç kurs','Türkçe, A2 ve Günlük Türkçe'),('Alıştırma ve kartlar','Modlar, konular ve aralıklı tekrar'),('İlerlemeni takip et','Görülen, tekrar zamanı ve öğrenilen'),('Nasıl çalıştığını oku','Sesler, kurallar ve aralıklı tekrar'),('Ayarlar elinde','Dil, tema, yazı boyutu ve ses')]}
ft={'ar':('تعلم التركية للعرب','دروس وتمارين من الصفر'),'en-US':('Turkish for Arabic Speakers','Lessons and practice from zero'),'tr-TR':('Araplar İçin Türkçe','Sıfırdan dersler ve alıştırmalar')}
# tr-TR is shot from chrome-only screens: the course content exists in English
# and Arabic, so the Turkish set must not show a letter note or a word meaning.
# Its home frame is cropped above the letter list, which is why the tr set is
# built here rather than by the loop below.
def crop_home(src, out, frac=0.685):
    from PIL import Image as _I
    im = _I.open(src)
    w, h = im.size
    im.crop((0, 0, w, int(h * frac))).save(out)

for loc,raw in (('ar','ar'),('en-US','en')):
    rtl=loc=='ar'; od=f'{R}/fastlane/metadata/android/{loc}/images'
    if os.path.isdir(od+'/phoneScreenshots'):
        for f in os.listdir(od+'/phoneScreenshots'): os.remove(od+'/phoneScreenshots/'+f)
    os.makedirs(od+'/phoneScreenshots',exist_ok=True)
    for i,(t,s) in enumerate(caps[loc],1):
        frame(f'{S}/{raw}/{[1,2,3,4,5,6][i-1]}.png',t,s,f'{od}/phoneScreenshots/{i:02d}.png',pal,B if rtl else LB,Rg if rtl else LR,rtl=rtl,lang='ar' if rtl else None,crop_top=0)
    feature(f'{R}/assets/icons/icon.png',ft[loc][0],ft[loc][1],[f'{S}/{raw}/1.png',f'{S}/{raw}/4.png'],f'{od}/featureGraphic.png',pal,B if rtl else LB,Rg if rtl else LR,rtl=rtl,lang='ar' if rtl else None)


def tr_set():
    loc = 'tr-TR'; od = f'{R}/fastlane/metadata/android/{loc}/images'
    if os.path.isdir(od+'/phoneScreenshots'):
        for f in os.listdir(od+'/phoneScreenshots'): os.remove(od+'/phoneScreenshots/'+f)
    os.makedirs(od+'/phoneScreenshots', exist_ok=True)
    tmp = '/tmp/tr_home_crop.png'
    crop_home(f'{S}/tr/1.png', tmp)
    for i,(t,sub) in enumerate(caps[loc],1):
        src = tmp if i == 1 else f'{S}/tr/{i}.png'
        frame(src,t,sub,f'{od}/phoneScreenshots/{i:02d}.png',pal,LB,LR)
    feature(f'{R}/assets/icons/icon.png',ft[loc][0],ft[loc][1],[f'{S}/tr/2.png',f'{S}/tr/3.png'],f'{od}/featureGraphic.png',pal,LB,LR)

tr_set()
