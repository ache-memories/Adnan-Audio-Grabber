#!/bin/bash
# Adnan Audio Grabber v1.0

# طلب رابط الفيديو من المستخدم
URL=$(zenity --entry --title="Adnan Audio Grabber" --text="ادخل رابط فيديو اليوتيوب هنا:")

if [ -z "$URL" ]; then exit; fi

# اختيار مكان الحفظ
DEST=$(zenity --file-selection --directory --title="اختر مجلد حفظ الملف الصوتي")
if [ -z "$DEST" ]; then exit; fi

# بدء التحميل والتحويل
(
echo "50"
yt-dlp -x --audio-format mp3 --audio-quality 0 -o "$DEST/%(title)s.%(ext)s" "$URL"
echo "100"
) | zenity --progress --title="جاري التحميل" --text="جاري استخراج الصوت بجودة عالية..." --percentage=0 --auto-close

zenity --info --text="تم تحميل وتحويل الملف بنجاح في مجلد: $DEST" --title="اكتمل التحميل"
