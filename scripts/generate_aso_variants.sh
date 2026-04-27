#!/bin/bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT_DIR="$ROOT_DIR/store_metadata_variants"

mkdir -p "$OUT_DIR/variant_a" "$OUT_DIR/variant_b"

export ROOT_DIR
python3 - <<'PY'
from pathlib import Path
import os

root = Path(os.environ["ROOT_DIR"])
out = root / "store_metadata_variants"

locales = ["ja", "en-US", "zh-Hans", "zh-Hant", "ko", "es-ES", "de-DE", "pt-BR", "id", "hi", "vi", "ru", "ar", "fr-FR", "th", "tr-TR", "it-IT", "pl-PL", "nl-NL", "ms", "tl", "ur", "bn", "fa", "uk", "ro", "cs", "sv", "he", "hu", "el", "nb", "da", "fi", "bg", "sr", "hr", "sk", "lt", "sl", "ca", "eu", "gl", "et", "lv", "af", "sq", "mk", "kk", "uz"]

data = {
    "ja": {
        "app_name": "習慣クエスト",
        "a_subtitle": "毎日の小さな行動をクエスト化",
        "b_subtitle": "続く習慣をクエストで育てる",
        "a_short": "今日やることを迷わず実行できる習慣トラッカー。",
        "b_short": "短いクエストで習慣化を続けるシンプルな日課アプリ。"
    },
    "en-US": {
        "app_name": "Habit Quest",
        "a_subtitle": "Turn small habits into daily quests",
        "b_subtitle": "Build streaks with short quests",
        "a_short": "A simple habit tracker that helps you finish daily actions.",
        "b_short": "Stay consistent with short quest-based daily routines."
    },
    "zh-Hans": {
        "app_name": "习惯任务",
        "a_subtitle": "把小习惯变成每日任务",
        "b_subtitle": "用短任务坚持好习惯",
        "a_short": "通过每日小任务，稳定养成你的生活习惯。",
        "b_short": "用简短任务和连续记录保持长期执行。"
    },
    "zh-Hant": {
        "app_name": "習慣任務",
        "a_subtitle": "把小習慣變成每日任務",
        "b_subtitle": "用短任務持續好習慣",
        "a_short": "透過每日小任務，穩定建立你的日常習慣。",
        "b_short": "以簡短任務與連續紀錄維持執行力。"
    },
    "ko": {
        "app_name": "습관 퀘스트",
        "a_subtitle": "작은 습관을 매일 퀘스트로",
        "b_subtitle": "짧은 퀘스트로 습관 만들기",
        "a_short": "하루 할 일을 퀘스트로 완료하는 간단한 습관 앱.",
        "b_short": "짧은 퀘스트와 연속 기록으로 꾸준함을 유지하세요."
    },
    "es-ES": {
        "app_name": "Misión de Hábitos",
        "a_subtitle": "Convierte hábitos en misiones diarias",
        "b_subtitle": "Crea rachas con misiones cortas",
        "a_short": "Completa acciones diarias con una app de hábitos simple.",
        "b_short": "Mantén la constancia con misiones cortas y rachas."
    },
    "de-DE": {
        "app_name": "Gewohnheitsquest",
        "a_subtitle": "Tägliche Quests für kleine Gewohnheiten",
        "b_subtitle": "Mit kurzen Quests dranbleiben",
        "a_short": "Erledige tägliche Aktionen mit einem klaren Quest-Ablauf.",
        "b_short": "Baue Gewohnheiten mit kurzen Quests und Serien auf."
    },
    "pt-BR": {
        "app_name": "Missão de Hábitos",
        "a_subtitle": "Transforme hábitos em missões diárias",
        "b_subtitle": "Crie sequência com missões curtas",
        "a_short": "Conclua ações diárias com um rastreador de hábitos simples.",
        "b_short": "Mantenha consistência com missões curtas e sequência."
    },
    "id": {
        "app_name": "Misi Kebiasaan",
        "a_subtitle": "Ubah kebiasaan jadi misi harian",
        "b_subtitle": "Bangun streak dari misi singkat",
        "a_short": "Selesaikan aksi harian dengan pelacak kebiasaan sederhana.",
        "b_short": "Tetap konsisten lewat misi singkat dan streak harian."
    },
    "hi": {
        "app_name": "हैबिट क्वेस्ट",
        "a_subtitle": "छोटी आदतों को दैनिक क्वेस्ट बनाएं",
        "b_subtitle": "छोटे क्वेस्ट से निरंतरता बढ़ाएं",
        "a_short": "दैनिक कार्य पूरे करने के लिए सरल हैबिट ट्रैकर।",
        "b_short": "छोटे क्वेस्ट और स्ट्रीक से आदतें लगातार बनाए रखें।"
    },
    "vi": {
        "app_name": "Habit Quest",
        "a_subtitle": "Turn small habits into daily quests",
        "b_subtitle": "Build streaks with short quests",
        "a_short": "A simple habit tracker that helps you finish daily actions.",
        "b_short": "Stay consistent with short quest-based daily routines."
    },
    "ru": {
        "app_name": "Habit Quest",
        "a_subtitle": "Turn small habits into daily quests",
        "b_subtitle": "Build streaks with short quests",
        "a_short": "A simple habit tracker that helps you finish daily actions.",
        "b_short": "Stay consistent with short quest-based daily routines."
    },
    "ar": {
        "app_name": "Habit Quest",
        "a_subtitle": "Turn small habits into daily quests",
        "b_subtitle": "Build streaks with short quests",
        "a_short": "A simple habit tracker that helps you finish daily actions.",
        "b_short": "Stay consistent with short quest-based daily routines."
    },
    "fr-FR": {
        "app_name": "Habit Quest",
        "a_subtitle": "Turn small habits into daily quests",
        "b_subtitle": "Build streaks with short quests",
        "a_short": "A simple habit tracker that helps you finish daily actions.",
        "b_short": "Stay consistent with short quest-based daily routines."
    },
    "th": {
        "app_name": "Habit Quest",
        "a_subtitle": "Turn small habits into daily quests",
        "b_subtitle": "Build streaks with short quests",
        "a_short": "A simple habit tracker that helps you finish daily actions.",
        "b_short": "Stay consistent with short quest-based daily routines."
    },
    "tr-TR": {
        "app_name": "Alışkanlık Görevi",
        "a_subtitle": "Küçük alışkanlıkları günlük görevlere dönüştür",
        "b_subtitle": "Kısa görevlerle seriyi sürdür",
        "a_short": "Günlük adımlarını tamamlamana yardımcı basit bir alışkanlık takipçisi.",
        "b_short": "Kısa görevlerle istikrarı koru ve serini büyüt."
    },
    "it-IT": {
        "app_name": "Missione Abitudini",
        "a_subtitle": "Trasforma piccole abitudini in missioni giornaliere",
        "b_subtitle": "Costruisci serie con missioni brevi",
        "a_short": "Un semplice tracker che ti aiuta a completare le azioni quotidiane.",
        "b_short": "Mantieni la costanza con missioni brevi e serie giornaliere."
    },
    "pl-PL": {
        "app_name": "Misja Nawyków",
        "a_subtitle": "Zamień małe nawyki w codzienne misje",
        "b_subtitle": "Buduj serię krótkimi misjami",
        "a_short": "Prosty tracker nawyków pomagający realizować codzienne cele.",
        "b_short": "Utrzymuj regularność dzięki krótkim misjom i seriom."
    },
    "nl-NL": {
        "app_name": "Gewoonte Missie",
        "a_subtitle": "Maak van kleine gewoonten dagelijkse missies",
        "b_subtitle": "Bouw reeksen op met korte missies",
        "a_short": "Een simpele gewoonte-tracker om je dagelijkse acties af te ronden.",
        "b_short": "Blijf consequent met korte missies en dagelijkse reeksen."
    },
    "ms": {
        "app_name": "Misi Tabiat",
        "a_subtitle": "Tukar tabiat kecil kepada misi harian",
        "b_subtitle": "Bina rentetan dengan misi ringkas",
        "a_short": "Penjejak tabiat ringkas untuk bantu anda selesaikan tindakan harian.",
        "b_short": "Kekal konsisten dengan misi ringkas dan rentetan harian."
    },
    "tl": {
        "app_name": "Habit Quest",
        "a_subtitle": "Gawing araw-araw na quest ang maliliit na gawi",
        "b_subtitle": "Bumuo ng streak gamit ang maiikling quest",
        "a_short": "Isang simpleng habit tracker para matapos mo ang araw-araw na gawain.",
        "b_short": "Panatilihin ang consistency sa maiikling quest at daily streak."
    },
    "ur": {
        "app_name": "Habit Quest",
        "a_subtitle": "چھوٹی عادتوں کو روزانہ کوئسٹ میں بدلیں",
        "b_subtitle": "مختصر کوئسٹ سے تسلسل بنائیں",
        "a_short": "سادہ ہیبٹ ٹریکر جو روزانہ کام مکمل کرنے میں مدد دے۔",
        "b_short": "مختصر کوئسٹ اور اسٹریک کے ساتھ مستقل مزاجی برقرار رکھیں۔"
    },
    "bn": {
        "app_name": "Habit Quest",
        "a_subtitle": "ছোট অভ্যাসকে দৈনিক কোয়েস্টে বদলান",
        "b_subtitle": "ছোট কোয়েস্টে স্ট্রিক গড়ে তুলুন",
        "a_short": "দৈনন্দিন কাজ শেষ করতে সহায়ক একটি সহজ habit tracker।",
        "b_short": "ছোট কোয়েস্ট ও দৈনিক স্ট্রিক দিয়ে ধারাবাহিক থাকুন।"
    },
    "fa": {
        "app_name": "Habit Quest",
        "a_subtitle": "عادت‌های کوچک را به ماموریت روزانه تبدیل کنید",
        "b_subtitle": "با ماموریت‌های کوتاه روند بسازید",
        "a_short": "یک ردیاب عادت ساده برای انجام کارهای روزانه.",
        "b_short": "با ماموریت‌های کوتاه و روند روزانه پایدار بمانید."
    },
    "uk": {
        "app_name": "Habit Quest",
        "a_subtitle": "Перетворюйте малі звички на щоденні квести",
        "b_subtitle": "Будуйте серію короткими квестами",
        "a_short": "Простий трекер звичок, що допомагає виконувати щоденні дії.",
        "b_short": "Зберігайте послідовність завдяки коротким квестам і серіям."
    },
    "ro": {
        "app_name": "Habit Quest",
        "a_subtitle": "Transforma obiceiurile mici in misiuni zilnice",
        "b_subtitle": "Construieste serii prin misiuni scurte",
        "a_short": "Un tracker simplu de obiceiuri pentru actiuni zilnice constante.",
        "b_short": "Ramai consecvent cu misiuni scurte si serii zilnice."
    },
    "cs": {
        "app_name": "Habit Quest",
        "a_subtitle": "Promen male navyky na denni ukoly",
        "b_subtitle": "Buduj serii pomoci kratkych misi",
        "a_short": "Jednoduchy navykovy tracker pro kazdodenni pokrok.",
        "b_short": "Udrz si pravidelnost s kratkymi ukoly a seriemi."
    },
    "sv": {
        "app_name": "Habit Quest",
        "a_subtitle": "Gor sma vanor till dagliga uppdrag",
        "b_subtitle": "Bygg sviter med korta uppdrag",
        "a_short": "En enkel vanetracker som hjalper dig klara dagliga mal.",
        "b_short": "Hall i gang med korta uppdrag och dagliga sviter."
    },
    "he": {
        "app_name": "Habit Quest",
        "a_subtitle": "הפכו הרגלים קטנים למשימות יומיות",
        "b_subtitle": "בנו רצף בעזרת משימות קצרות",
        "a_short": "מעקב הרגלים פשוט שעוזר להשלים פעולות יומיות.",
        "b_short": "שמרו על עקביות עם משימות קצרות ורצף יומי."
    },
    "hu": {
        "app_name": "Habit Quest",
        "a_subtitle": "Alakitsd kis szokasaid napi kuldetesse",
        "b_subtitle": "Epitkezzen sorozatot rovid kuldetesekkel",
        "a_short": "Egyszeru szokaskoveto a mindennapi feladatok teljesitesehez.",
        "b_short": "Maradj kovetkezetes rovid kuldetesekkel es napi sorozattal."
    },
    "el": {
        "app_name": "Habit Quest",
        "a_subtitle": "Κανε τις μικρες συνηθειες καθημερινες αποστολες",
        "b_subtitle": "Χτισε σερι με συντομες αποστολες",
        "a_short": "Ενα απλο tracker συνηθειων για να ολοκληρωνεις καθημερινους στοχους.",
        "b_short": "Μεινε συνεπης με μικρες αποστολες και καθημερινα σερι."
    },
    "nb": {
        "app_name": "Habit Quest",
        "a_subtitle": "Gjor sma vaner til daglige oppdrag",
        "b_subtitle": "Bygg serier med korte oppdrag",
        "a_short": "En enkel vaneapp som hjelper deg med daglige handlinger.",
        "b_short": "Hold kontinuiteten med korte oppdrag og daglige serier."
    },
    "da": {
        "app_name": "Habit Quest",
        "a_subtitle": "Gor sma vaner til daglige missioner",
        "b_subtitle": "Byg en stime med korte missioner",
        "a_short": "En enkel vaneapp der hjaelper dig med daglige handlinger.",
        "b_short": "Hold rytmen med korte missioner og daglige serier."
    },
    "fi": {
        "app_name": "Habit Quest",
        "a_subtitle": "Muunna pienet tavat paivittaisiksi tehtaviksi",
        "b_subtitle": "Rakenna putki lyhyilla tehtavilla",
        "a_short": "Yksinkertainen tapaseuranta paivittaisten toimien tueksi.",
        "b_short": "Pysy johdonmukaisena lyhyilla tehtavilla ja paivaputkella."
    },
    "bg": {
        "app_name": "Habit Quest",
        "a_subtitle": "Превърни малките навици в ежедневни мисии",
        "b_subtitle": "Изгради серия с кратки мисии",
        "a_short": "Лесен тракер за навици, който помага с ежедневните задачи.",
        "b_short": "Бъди постоянен с кратки мисии и дневни серии."
    },
    "sr": {
        "app_name": "Habit Quest",
        "a_subtitle": "Pretvori male navike u dnevne misije",
        "b_subtitle": "Izgradi niz kratkim misijama",
        "a_short": "Jednostavan pratilac navika za svakodnevne ciljeve.",
        "b_short": "Ostani dosledan uz kratke misije i dnevni niz."
    },
    "hr": {
        "app_name": "Habit Quest",
        "a_subtitle": "Pretvori male navike u dnevne misije",
        "b_subtitle": "Izgradi niz uz kratke misije",
        "a_short": "Jednostavan pratitelj navika za svakodnevne ciljeve.",
        "b_short": "Ostani dosljedan uz kratke misije i dnevni niz."
    },
    "sk": {
        "app_name": "Habit Quest",
        "a_subtitle": "Premen male navyky na denne ulohy",
        "b_subtitle": "Buduj seriu kratkymi misiami",
        "a_short": "Jednoduchy sledovac navykov pre kazdodenne ciele.",
        "b_short": "Zostan dosledny s kratkymi misiami a dennou seriou."
    },
    "lt": {
        "app_name": "Habit Quest",
        "a_subtitle": "Paversk mazus iprocius kasdienemis uzduotimis",
        "b_subtitle": "Kurki serija trumpomis uzduotimis",
        "a_short": "Paprastas iprociu stebejimas kasdieniams tikslams.",
        "b_short": "Islik nuoseklus su trumpomis uzduotimis ir serija."
    },
    "sl": {
        "app_name": "Habit Quest",
        "a_subtitle": "Spremeni male navade v dnevne naloge",
        "b_subtitle": "Zgradi niz s kratkimi nalogami",
        "a_short": "Preprost sledilnik navad za dnevne cilje.",
        "b_short": "Ostani dosleden s kratkimi nalogami in dnevnim nizom."
    },
    "ca": {
        "app_name": "Habit Quest",
        "a_subtitle": "Converteix petits hàbits en missions diàries",
        "b_subtitle": "Crea ratxes amb missions curtes",
        "a_short": "Un rastrejador d'hàbits simple per completar accions diàries.",
        "b_short": "Mantén la constància amb missions curtes i ratxes diàries."
    },
    "eu": {
        "app_name": "Habit Quest",
        "a_subtitle": "Bihurtu ohitura txikiak eguneroko misio",
        "b_subtitle": "Sortu segidak misio laburrekin",
        "a_short": "Eguneroko ekintzak osatzeko ohitura jarraitzaile erraza.",
        "b_short": "Mantendu jarraitutasuna misio laburrekin eta eguneroko segidekin."
    },
    "gl": {
        "app_name": "Habit Quest",
        "a_subtitle": "Converte pequenos hábitos en misións diarias",
        "b_subtitle": "Constrúe rachas con misións curtas",
        "a_short": "Un rastreador de hábitos sinxelo para completar accións diarias.",
        "b_short": "Mantén a constancia con misións curtas e rachas diarias."
    },
    "et": {
        "app_name": "Habit Quest",
        "a_subtitle": "Muuda väikesed harjumused igapäevamissioonideks",
        "b_subtitle": "Loo seeriaid lühikeste missioonidega",
        "a_short": "Lihtne harjumuste jälgija igapäevaste tegevuste jaoks.",
        "b_short": "Püsi järjepidev lühikeste missioonide ja seeriatega."
    },
    "lv": {
        "app_name": "Habit Quest",
        "a_subtitle": "Pārvērt mazus ieradumus ikdienas misijās",
        "b_subtitle": "Veido sērijas ar īsām misijām",
        "a_short": "Vienkāršs ieradumu sekotājs ikdienas darbību veikšanai.",
        "b_short": "Saglabā regularitāti ar īsām misijām un ikdienas sērijām."
    },
    "af": {
        "app_name": "Habit Quest",
        "a_subtitle": "Verander klein gewoontes in daaglikse missies",
        "b_subtitle": "Bou streke met kort missies",
        "a_short": "Eenvoudige gewoonte-spoorder vir daaglikse aksies.",
        "b_short": "Bly konsekwent met kort missies en daaglikse streke."
    },
    "sq": {
        "app_name": "Habit Quest",
        "a_subtitle": "Kthe zakonet e vogla në misione ditore",
        "b_subtitle": "Ndërto seri me misione të shkurtra",
        "a_short": "Gjurmues i thjeshtë zakonesh për veprime të përditshme.",
        "b_short": "Qëndro i qëndrueshëm me misione të shkurtra dhe seri ditore."
    },
    "mk": {
        "app_name": "Habit Quest",
        "a_subtitle": "Претвори мали навики во дневни мисии",
        "b_subtitle": "Изгради серија со кратки мисии",
        "a_short": "Едноставен тракер за навики за дневни активности.",
        "b_short": "Остани доследен со кратки мисии и дневна серија."
    },
    "kk": {
        "app_name": "Habit Quest",
        "a_subtitle": "Кішкентай әдеттерді күнделікті миссияға айналдыр",
        "b_subtitle": "Қысқа миссиялармен тізбек құр",
        "a_short": "Күнделікті әрекеттерге арналған қарапайым әдет трекері.",
        "b_short": "Қысқа миссиялар мен күнделікті тізбекпен тұрақты бол."
    },
    "uz": {
        "app_name": "Habit Quest",
        "a_subtitle": "Kichik odatlarni kundalik missiyalarga aylantir",
        "b_subtitle": "Qisqa missiyalar bilan ketma-ketlik yarating",
        "a_short": "Kundalik harakatlar uchun sodda odat kuzatuvchisi.",
        "b_short": "Qisqa missiyalar va kundalik ketma-ketlik bilan barqaror bo‘ling."
    }
}

for locale in locales:
    locale_data = data[locale]
    for variant in ("variant_a", "variant_b"):
        d = out / variant / locale
        d.mkdir(parents=True, exist_ok=True)
        subtitle = locale_data["a_subtitle"] if variant == "variant_a" else locale_data["b_subtitle"]
        short = locale_data["a_short"] if variant == "variant_a" else locale_data["b_short"]
        (d / "app_name.txt").write_text(locale_data["app_name"], encoding="utf-8")
        (d / "subtitle.txt").write_text(subtitle, encoding="utf-8")
        (d / "short_description.txt").write_text(short, encoding="utf-8")

readme = out / "README_ASO_VARIANTS.md"
readme.write_text(
    "# ASO Variants\n\n"
    "- variant_a: 可読性重視の説明文\n"
    "- variant_b: 検索意図（習慣/継続/クエスト）寄りの説明文\n\n"
    "運用:\n"
    "1. subtitle / short_description のみA/Bで比較\n"
    "2. 採用案を fastlane のメタデータ定義へ反映\n",
    encoding="utf-8",
)
print("Generated ASO variants:", out)
PY
