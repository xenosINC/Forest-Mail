extends Resource
class_name LetterData


# ОБЫЧНЫЕ ПИСЬМА (могут повторяться)

const LETTERS_DATABASE := [
	# прямые указания
	{
		"id": "common_01",
		"type": "common",
		"sender": "Лиса",
		"recipient": "Сова",
		"text": "Дорогая [hint]Совушка![/hint]\nПрилагаю книгу о ночных полётах.\nС уважением, Лиса",
		"hint_type": "direct"
	},
	{
		"id": "common_02",
		"type": "common",
		"sender": "Бобр",
		"recipient": "Медведь",
		"text": "Для [hint]Медведя[/hint].\nТвой заказ на [hint]мёд[/hint] готов. Забери у реки.\n— Бобр",
		"hint_type": "direct"
	},
	{
		"id": "common_12",
		"type": "common",
		"sender": "Сова",
		"recipient": "Сова",
		"text": "Всем [hint]совам[/hint]! \nНапоминаю о ежемесячном собрании в Большом дупле сегодня в полночь. \nПовестка: предстоящее похолодание и подготовка к зиме.",
		"hint_type": "direct"
	},
	{
		"id": "common_36",
		"type": "common",
		"sender": "Бобр",
		"recipient": "Лиса",
		"text": "[hint]Лиса[/hint], строй дом на южном склоне. \nЯ уже прикинул чертёж. Три комнаты, кладовая для хвоста и запасной выход на случай, если кто-то очень громко постучит.",
		"hint_type": "direct"
	},
	{
		"id": "common_37",
		"type": "common",
		"sender": "Крот",
		"recipient": "Лиса",
		"text": "[hint]Лиса[/hint], я устроился на новую работу. Копаю тоннели под корнями по заказу. \nЗачем? Босс сказал: 'Чтобы никто не нашёл, куда я спрятал шишки'. \nЯ не спрашиваю. Я копаю. ",
		"hint_type": "direct"
	},
		{
		"id": "common_38",
		"type": "common",
		"sender": "Медведь",
		"recipient": "Кабан",
		"text": "[hint]Кабан[/hint], помнишь, как мы сидели у меня в берлоге, пили чай с мёдом и ты рассказывал про свои приключения на юге? \nТот вечер был лучшим за всю зиму. Давай повторим. Медведь",
		"hint_type": "direct"
	},
	{
		"id": "common_39",
		"type": "common",
		"sender": "Медведь",
		"recipient": "Сова",
		"text": "[hint]Сова[/hint], что там за стройка на южном склоне? \nТретий день стук.",
		"hint_type": "direct"
	},
	{
		"id": "common_43",
		"type": "common",
		"sender": "Медведь",
		"recipient": "Волк",
		"text": "Привет, [hint]Волк[/hint]. Помнишь, как мы вместе гоняли того егеря год назад? Давай повторим? Только без стрельбы. \nЯ уже старый, бегать быстро не могу. \nМедведь.",
		"hint_type": "direct"
	},
		{
		"id": "common_44",
		"type": "common",
		"sender": "Дятел",
		"recipient": "Дятел",
		"text": "Слушай, [hint]Древостук[/hint], я хочу попробовать медвежье мясо. Не говори никому. Мы могли бы просто кусочек. Откусить и убежать. \nДятел",
		"hint_type": "direct"
	},
	{
		"id": "common_46",
		"type": "common",
		"sender": "Медведь",
		"recipient": "Бобр",
		"text": "[hint]Бобр[/hint], брат, видел Кабана вчера. Глаза — красные. Изо рта — пена. Говорят, такая болезнь приходит из болот. \nДелает зверей дикими. Они кусают своих же. Предупредите остальных.",
		"hint_type": "direct"
	},
		{
		"id": "common_47",
		"type": "common",
		"sender": "Кабан",
		"recipient": "Волк",
		"text": "Эй, [hint]Волк[/hint]! Если это ты выл под окнами — попадай хотя бы в [hint]ноты[/hint].",
		"hint_type": "direct"
	},
			{
		"id": "common_48",
		"type": "common",
		"sender": "Бобр",
		"recipient": "Заяц",
		"text": "[hint]Заяц[/hint], это не свидание. Просто приходи один. \nИ расчешись.",
		"hint_type": "direct"
	},
			{
		"id": "common_50",
		"type": "common",
		"sender": "Заяц",
		"recipient": "Крот",
		"text": "[hint]Крот[/hint], перестань присылать письма без текста. \nМы понимаем, что это «атмосфера», но всё же.",
		"hint_type": "direct"
	},
	# Намёки
	{
		"id": "common_03",
		"type": "common",
		"sender": "Заяц",
		"recipient": "Дятел",
		"text": "Нашёл для тебя целое семейство [hint]жуков[/hint] под старой [hint]берёзой[/hint]. Думаю, ты будешь доволен",
		"hint_type": "hint"
	},
	{
		"id": "common_04",
		"type": "common",
		"sender": "Крот",
		"recipient": "Бобр",
		"text": "Лучшему строителю [hint]плотин[/hint]!\nНужна консультация по подземным каналам.\n— Из-под земли",
		"hint_type": "hint"
	},
	{
		"id": "common_05",
		"type": "common",
		"sender": "Волк",
		"recipient": "Заяц",
		"text": "Тому, кто [hint]быстрее всех бегает[/hint] и любит [hint]морковку[/hint]!\nПредлагаю перемирие. Обсудим?\n— Серый",
		"hint_type": "hint"
	},
	{
		"id": "common_14",
		"type": "common",
		"sender": "Бобр",
		"recipient": "Бобр",
		"text": "Уважаемые [hint]строители[/hint]! \nЯ разработал новый план укрепления [hint]плотины[/hint]. Хотелось бы обсудить его на общем собрании. \nЕсть несколько инновационных решений!",
		"hint_type": "hint"
	},	
		{
		"id": "common_15",
		"type": "common",
		"sender": "Лиса",
		"recipient": "Лиса",
		"text": "[hint]Мама, папа[/hint]! \nЯ потерял свой любимый мячик где-то у Кривой березы. Если кто-то найдет, пожалуйста, верните! \nОн красный с белыми пятнышками.",
		"hint_type": "hint"
	},	
	{
		"id": "common_17",
		"type": "common",
		"sender": "Бобр",
		"recipient": "Бобр",
		"text": "Счёт № 042/Д \nАренда [hint]дамбы[/hint] повышенной комфортности — 3 коры ивы в месяц. \nДолг за прошлый период: 1 жёлудь + извинения за [hint]прогрызенную стену[/hint]. \nПлатежи принимаются у фонаря на Старой Сосне. \nС уважением, ваш арендодатель. ",
		"hint_type": "hint"
	},
			{
		"id": "common_22",
		"type": "common",
		"sender": "Бобр",
		"recipient": "???",
		"text": "Корявый пень. Квитанция. \nПолучатель: Почтальон. \nПеревязка лап после драки с ёжиком. +15 к выносливости. \nБобры ценят ваш труд.",
		"hint_type": "hint"
	},
	{
		"id": "common_23",
		"type": "common",
		"sender": "Сова",
		"recipient": "Дятел",
		"text": "Уважаемый сосед. \nЕсли дерево звучит «немного иначе», это не повод [hint]долбить[/hint] его шесть часов подряд. \nОсобенно в брачный сезон.",
		"hint_type": "hint"
	},
	{
		"id": "common_24",
		"type": "common",
		"sender": "Сова",
		"recipient": "Медведь",
		"text": "Привет! Нашёл возле старой сосны место, где [hint]пчёлы[/hint] устроили себе новый дом. \nДумаю, тебе понравится \nБудь здоров. Сова",
		"hint_type": "hint"
	},
	{
		"id": "common_25",
		"type": "common",
		"sender": "Крот",
		"recipient": "Кабан",
		"text": "Рецепт варенья Лесная неожиданность: \n3 шишки, 5 дождевых червей, 1 стакан сосновой смолы и 2 ложки тайной обиды. Варить всю ночь. \nНе есть самому. Дарить врагам. Проверено. \n[hint]Кабану[/hint]",
		"hint_type": "hint"
	},
	{
		"id": "common_26",
		"type": "common",
		"sender": "Бобр",
		"recipient": "Волк",
		"text": "[hint]Волк[/hint], присматривай за дуплом №7. \nТам письма размножаются. Положишь одно — через день два. \nБобёр",
		"hint_type": "hint"
	},
		{
		"id": "common_27",
		"type": "common",
		"sender": "Волк",
		"recipient": "Волк",
		"text": "[hint]Брат[/hint], видел на северной опушке чужие следы. Кованые. Не лапы. Обойди туда стороной три дня. \nПередай остальным. Волк",
		"hint_type": "hint"
	},
	{
		"id": "common_28",
		"type": "common",
		"sender": "Лиса",
		"recipient": "???",
		"text": "Почтальон! \nШью бантики, брёлки из шишек и перьевые наклейки.Можно украшать письма. \nПервая партия — бесплатно.Лиса-рукодельница.",
		"hint_type": "hint"
	},
	{
		"id": "common_30",
		"type": "common",
		"sender": "Заяц",
		"recipient": "Заяц",
		"text": "Надеюсь, ты уже сменил свою [hint]шубку[/hint]. \nСнег скоро растает, а ты всё ещё [hint]белый[/hint]",
		"hint_type": "hint"
	},
		{
		"id": "common_31",
		"type": "common",
		"sender": "Кабан",
		"recipient": "Кабан",
		"text": "[hint]Брат[/hint], я вчера перепутал норы. Был в гостях у бобров, выпил забродившего березового сока. Просыпаюсь — а вокруг незнакомые шишки. И пол не тот. И жена не моя.",
		"hint_type": "hint"
	},
		{
		"id": "common_32",
		"type": "common",
		"sender": "Крот",
		"recipient": "Волк",
		"text": "[hint]Серый[/hint], ты вообще [hint]волк[/hint]? \nЯ видела, как ты бегал за палкой. \nДа, на ней была колбаса. Но всё же. \nИ хватит лезть в машину лесника.",
		"hint_type": "hint"
	},
		{
		"id": "common_40",
		"type": "common",
		"sender": "Сова",
		"recipient": "Крот",
		"text": "Видела с воздуха того пастуха, теперь у него две собаки. Ты осторожнее, когда рядом [hint]копаешь[/hint]. Одна из них любит рыть. Не хотела бы собирать тебя по кусочкам. \nСова",
		"hint_type": "hint"
	},
	{
		"id": "common_41",
		"type": "common",
		"sender": "Крот",
		"recipient": "Сова",
		"text": "Дорогая [hint]Филя Ивановна[/hint]! \nЯ наблюдал за пастухом из-под земли. Он потерял свою шапку. Ветер унёс. Я нашёл. Теперь у меня есть мягкая нора. \nСпасибо за задание.",
		"hint_type": "hint"
	},
		{
		"id": "common_42",
		"type": "common",
		"sender": "Лиса",
		"recipient": "Волк",
		"text": "Надеюсь, ты уже помирился с соседями. \nНе всем нравится, когда по ночам так громко [hint]воют[/hint] \nЛиса",
		"hint_type": "hint"
	},
				{
		"id": "common_49",
		"type": "common",
		"sender": "Лиса",
		"recipient": "???",
		"text": "УСТАЛ ОТ ЛИНЬКИ? \nНовая мазь «Пушистик+»! \nПобочные эффекты почти исчезли.",
		"hint_type": "hint"
	},
	{
		"id": "common_51",
		"type": "common",
		"sender": "Заяц",
		"recipient": "Медведь",
		"text": "[hint]Потапыч[/hint],\nесли опять полезешь за [hint]мёдом[/hint] без дымаря — я с тобой не пойду. \nВ прошлый раз пчёлы гнались за нами до самой пасеки бобра, а ты даже не заметил.",
		"hint_type": "hint"
	},
	{
		"id": "common_52",
		"type": "common",
		"sender": "Заяц",
		"recipient": "Бобр",
		"text": "[hint]Плотина[/hint] — это хорошо, но мой огород уже под водой. Морковь всплывает третий день. \nEсли к утру вода не уйдёт — приду с лопатой.",
		"hint_type": "hint"
	},
	{
		"id": "common_53",
		"type": "common",
		"sender": "Заяц",
		"recipient": "Крот",
		"text": "Я нашёл ещё один [hint]тоннель[/hint] под кладовой. \nЕсли это снова твой «короткий путь» — засыпать не буду. \nНо в следующий раз хотя бы стучи перед тем как [hint]вылезать из пола[/hint].",
		"hint_type": "hint"
	},
	
	# Загадки (нужно догадаться по контексту)
	{
		"id": "common_06",
		"type": "common",
		"sender": "Сова",
		"recipient": "Крот",
		"text": "У нас на огороде завелись вредители. Ты ведь знаешь толк в тех, кто [hint]прячется под землёй[/hint] \n— Ночной наблюдатель",
		"hint_type": "riddle"
	},
	{
		"id": "common_07",
		"type": "common",
		"sender": "Медведь",
		"recipient": "Лиса",
		"text": "[hint]Хитрейшей из хитрых![/hint]\nСлышал, ты знаешь, где грибы. Поделись секретом?\n— Косолапый",
		"hint_type": "riddle"
	},
	{
		"id": "common_08",
		"type": "common",
		"sender": "Дятел",
		"recipient": "Волк",
		"text": "[hint]Серому охотнику[/hint]!\nВидел следы у оврага. Думаю, тебе будет интересно.\n— Стук-стук",
		"hint_type": "riddle"
	},
	{
		"id": "common_09",
		"type": "common",
		"sender": "Кабан",
		"recipient": "Кабан",
		"text": "[hint]Брату по клыкам![/hint]\n[hint]Жёлуди[/hint] в этом году отменные. Встречаемся у дуба!\n— Хрюн",
		"hint_type": "riddle"
	},
	{
		"id": "common_10",
		"type": "common",
		"sender": "Лиса",
		"recipient": "Бобр",
		"text": "[hint]Мастеру по дереву[/hint]!\nМой мостик сломался. Сможешь [hint]починить[/hint]?\nЗаплачу рыбой!\n— Рыжая",
		"hint_type": "riddle"
	},
	{
		"id": "common_11",
		"type": "common",
		"sender": "Бобр",
		"recipient": "Бобр",
		"text": "Дорогие [hint]соседи[/hint]!\n Кто-нибудь видел мои очки? Я, кажется, оставил их у пруда вчера вечером.\n Без них я совсем не вижу новые чертежи [hint]плотины[/hint].",
		"hint_type": "riddle"
	},
		{
		"id": "common_13",
		"type": "common",
		"sender": "Лисы",
		"recipient": "Лисы",
		"text": "Дорогие [hint]родственники[/hint]! \nПриглашаю всех на чаепитие с земляничным вареньем завтра на закате.",
		"hint_type": "riddle"
	},
		{
		"id": "common_16",
		"type": "common",
		"sender": "Медведь",
		"recipient": "???",
		"text": "ТРЕБУЕТСЯ ТИШИНА. \nПРОДАМ МЁД. КУПЛЮ МАЛИНУ. ПРОДАМ МАЛИНУ. КУПЛЮ ТИШИНУ. \nЕСЛИ ВИДЕЛИ МОЙ ТАПОК — ПИШИТЕ.",
		"hint_type": "riddle"
	},
	{
		"id": "common_18",
		"type": "common",
		"sender": "Кабан",
		"recipient": "Кабан",
		"text": "[hint]Сосед![/hint] \nРад, что ты вернулся с юга, но твои «вечерние [hint]хрю-рок-концерты[/hint]» слышно в трёх норах. \n У меня супруги просыпаются. И копытца трясутся. Может, купишь наушники? ",
		"hint_type": "riddle"
	},
	{
		"id": "common_19",
		"type": "common",
		"sender": "Крот",
		"recipient": "Лиса",
		"text": "Твой [hint]рыжий хвост[/hint] мне снится каждую ночь. \nЯ вырыл для тебя подземный ход от твоей норы до полянки с самыми сочными мышами. Не бойся, я тихий и интеллигентный. \nP.S. Твой тайный… зверь под землёй",
		"hint_type": "riddle"
	},
	{
		"id": "common_20",
		"type": "common",
		"sender": "Сова",
		"recipient": "Медведь",
		"text": "Уважаемый клиент! \nВаша кредитная [hint]шишка[/hint] (выданная на покупку [hint]коллекции мёда[/hint]) просрочена на 3 полнолуния. Проценты капают. \nЕсли не внесёте 5 желудей до вторника, ваша коллекция будет изъята и продана на Лесном Блошином Рынке.",
		"hint_type": "riddle"
	},
		{
		"id": "common_21",
		"type": "common",
		"sender": "Волк",
		"recipient": "Заяц",
		"text": "Лучшие курсы [hint]бега[/hint] в лесу! \nИндивидуальный подход. Спуски, подъёмы, резкие повороты на трёх лапах. \nПреподаватель — чемпион леса прошлого сезона. \nПервое занятие — бесплатно (с ошейником или без — на ваш выбор). \nЖдём вас у старого пня в 6 утра.",
		"hint_type": "riddle"
	},
	{
		"id": "common_29",
		"type": "common",
		"sender": "Сова",
		"recipient": "Кабан",
		"text": "Люди с железными палками снова близко. Пусть каждый зверь сидит в норе два вечера. \nОСОБЕННО тот, кто любит громко [hint]хрюкать[/hint] на закате.",
		"hint_type": "riddle"
	},
	{
		"id": "common_33",
		"type": "common",
		"sender": "Крот",
		"recipient": "Крот",
		"text": "Ход №3, поворот налево, потом направо, потом вверх. Там вход. Скажешь шишка — откроют. Ассортимент: черви, корешки, тишина. \n[hint]Крот[/hint] поймёт",
		"hint_type": "riddle"
	},
	{
		"id": "common_34",
		"type": "common",
		"sender": "Волк",
		"recipient": "Кабан",
		"text": "Та самая лужа. За высоким пнём. Сегодня в 5. \nВода тёплая, грязь свежая. Никто не придёт. Кроме нас. \n[hint]Кабан[/hint], не опаздывай",
		"hint_type": "riddle"
	},
		{
		"id": "common_35",
		"type": "common",
		"sender": "Медведь",
		"recipient": "Заяц",
		"text": "Старая тропа за малинником до сих пор работает. Только бегать по ней нужно на трёх лапах. Четвёртую — поджать. Иначе след заметут. \n[hint]Заяц[/hint], ты знаешь какую",
		"hint_type": "riddle"
	},
	{
		"id": "common_45",
		"type": "common",
		"sender": "Дятел",
		"recipient": "Сова",
		"text": "Скажите честно. Вы [hint]сова или жаворонок[/hint]? \nМой сосед сверху говорит, что вы летаете только [hint]после заката[/hint]. А я видел вас однажды утром. Вы были злые и пушистые. Простите, если разбудил.",
		"hint_type": "riddle"
	},
	{
		"id": "common_54",
		"type": "common",
		"sender": "Дятел",
		"recipient": "Заяц",
		"text": "Если это письмо для того самого [hint]ушастого[/hint] идиота — передайте ему, что в дуплах НЕ ЖИВУТ.",
		"hint_type": "riddle"
	},
	{
		"id": "common_55",
		"type": "common",
		"sender": "Дятел",
		"recipient": "Сова",
		"text": "Вчера всю [hint]ночь[/hint] не мог уснуть. Видел, как ты [hint]сидела на ветке[/hint] и наблюдала за поляной. \nНеужели опять за всеми присматривала?",
		"hint_type": "riddle"
	},
	{
		"id": "common_56",
		"type": "common",
		"sender": "Заяц",
		"recipient": "Кабан",
		"text": "Дорогой [hint]Хрюшка[/hint], надеюсь, ты уже закончил свои грязевые процедуры",
		"hint_type": "riddle"
	},
	{
		"id": "common_57",
		"type": "common",
		"sender": "Лиса",
		"recipient": "Лиса",
		"text": "Моя дорогая [hint]сестрица[/hint], мама просила передать, чтобы ты наконец заглянула домой",
		"hint_type": "riddle"
	},
	{
		"id": "common_58",
		"type": "common",
		"sender": "Волк",
		"recipient": "Лиса",
		"text": "Привет! Надеюсь, на этот раз ты не станешь убеждать меня, что [hint]курятник[/hint] был открыт ещё до твоего прихода",
		"hint_type": "riddle"
	},
		{
		"id": "common_59",
		"type": "common",
		"sender": "Бобр",
		"recipient": "Медведь",
		"text": "Не понимаю, как ты умудряешься ловить рыбу [hint]лапами[/hint] быстрее, чем я удочкой",
		"hint_type": "riddle"
	},
	{
		"id": "common_60",
		"type": "common",
		"sender": "Лиса",
		"recipient": "Дятел",
		"text": "Как ты умудряешься доставать [hint]червячков[/hint] из таких узких щелей? Мне бы твой [hint]длинный язык![/hint]",
		"hint_type": "riddle"
	},
	{
		"id": "common_61",
		"type": "common",
		"sender": "Сова",
		"recipient": "Крот",
		"text": "Твои [hint]ладошки[/hint] наверняка справились бы с моим огородом быстрее [hint]лопаты[/hint]",
		"hint_type": "riddle"
	},
	{
		"id": "common_62",
		"type": "common",
		"sender": "Кабан",
		"recipient": "Заяц",
		"text": "Ну не знаю, [hint]Багз[/hint], я всё-таки считаю, что [hint]морковный сок[/hint] — это совершенно переоценённая вещь. Яблочный гораздо вкуснее. \nХотя ты, кажется, готов есть [hint]морковку[/hint] в любом виде",
		"hint_type": "riddle"
	},
	{
		"id": "common_63",
		"type": "common",
		"sender": "Заяц",
		"recipient": "Кабан",
		"text": "Только ты можешь найти прошлогодние [hint]жёлуди[/hint], даже если они закопаны глубоко [hint]в земле[/hint]",
		"hint_type": "riddle"
	},
		{
		"id": "common_64",
		"type": "common",
		"sender": "Кабан",
		"recipient": "Лиса",
		"text": "Помнишь историю про [hint]лису и журавля[/hint]? Предлагаю в этот раз просто поужинать, без всяких [hint]хитростей[/hint]",
		"hint_type": "riddle"
	},
	{
		"id": "common_65",
		"type": "common",
		"sender": "Бобр",
		"recipient": "Дятел",
		"text": "Да ладно тебе, [hint]Вуди[/hint], я не понимаю, почему все жалуются на [hint]шум[/hint]. \nТы ведь сам говоришь, что это музыка. Хотя лично я предпочитаю что-нибудь поспокойнее",
		"hint_type": "riddle"
	},
	{
		"id": "common_66",
		"type": "common",
		"sender": "Заяц",
		"recipient": "Медведь",
		"text": "Ну конечно, тебе легко рассуждать о режиме дня. \nТы можешь [hint]проспать ползимы[/hint], а потом рассказывать всем, как важно высыпаться.",
		"hint_type": "riddle"
	},
	{
		"id": "common_67",
		"type": "common",
		"sender": "Кабан",
		"recipient": "Волк",
		"text": "Слушай, я, конечно, понимаю, что у вас там в [hint]стае[/hint] всё решается сообща, но у меня на этот счёт другое мнение. \nЕсли каждый начнёт рыть землю там, где ему вздумается, от леса скоро ничего не останется",
		"hint_type": "riddle"
	},
	{
		"id": "common_68",
		"type": "common",
		"sender": "Кабан",
		"recipient": "Крот",
		"text": "Вот уж не думал, что кто-то может проводить [hint]под землёй больше времени[/hint], чем я провожу за поисками еды. \nХотя признаю, твои [hint]подземные ходы[/hint] впечатляют.",
		"hint_type": "riddle"
	}
]


# ОБУЧАЮЩИЕ ПИСЬМА (первый день, не повторяются)

const LETTERS_TUTORIAL := [
	{
		"id": "tutorial_01",
		"type": "tutorial",
		"sender": "Сова",
		"recipient": "???",
		"text": "Дорогой почтальон!\nДобро пожаловать в Лесную Почту! Помоги мне доставить это письмо.\n— Сова",
		"hint_type": "direct",
		"priority": 1  # высокий приоритет 
	},
	{
		"id": "tutorial_02",
		"type": "tutorial",
		"sender": "Медведь",
		"recipient": "???",
		"text": "Почтальону!\nСлышал, ты лучший в лесу. Проверим?\n— Медведь",
		"hint_type": "direct",
		"priority": 1
	},
	{
		"id": "tutorial_03",
		"type": "tutorial",
		"sender": "Заяц",
		"recipient": "Дятел",
		"text": "[hint]Дятлу[/hint]!\nГоворят, ты знаешь все [hint]деревья[/hint] в лесу. Это правда?\n— Заяц",
		"hint_type": "hint",
		"priority": 2  # ниже приоритет 
	},
	{
		"id": "tutorial_04",
		"type": "tutorial",
		"sender": "Волк",
		"recipient": "Крот",
		"text": "[hint]Кроту![/hint]\nТы меня [hint]не видишь[/hint], но я тебя слышу. Давай дружить?\n— Волк",
		"hint_type": "riddle",
		"priority": 2
	},
	{
		"id": "tutorial_05",
		"type": "tutorial",
		"sender": "Лиса",
		"recipient": "Сова",
		"text": "[hint]Сове![/hint]\nСпасибо что организовала почту! Это так удобно.\n— Лиса",
		"hint_type": "direct",
		"priority": 3  # низкий приоритет 
	},
	{
		"id": "tutorial_06",
		"type": "tutorial",
		"sender": "Бобр",
		"recipient": "Медведь",
		"text": "[hint]Медведю![/hint]\nТвоя плотина всё ещё стоит. Я проверял.\n— Бобр",
		"hint_type": "direct",
		"priority": 3
	},
		{
		"id": "tutorial_07",
		"type": "tutorial",
		"sender": "Крот",
		"recipient": "???",
		"text": "Ты снова читал чужие письма? \nЕсли да — перестань приносить их вскрытыми. \nОсобенно мои.",
		"hint_type": "direct",
		"priority": 1  
	},
		{
		"id": "tutorial_08",
		"type": "tutorial",
		"sender": "Кабан",
		"recipient": "???",
		"text": "Привет. \nЗавтра ты получишь три письма. Они будут выглядеть обычными. Но если прочитаешь их вместе — поймёшь. \nТвой тайный друг (или враг)",
		"hint_type": "direct",
		"priority": 1  
	},
			{
		"id": "tutorial_09",
		"type": "tutorial",
		"sender": "Медведь",
		"recipient": "Медведь",
		"text": "Передайте [hint]Михаилу Потапычу[/hint], что его заказ на [hint]мёд[/hint] готов. Две липовых, одна цветочная. \nПусть забирает на [hint]старой пасеке[/hint] сегодня вечером.",
		"hint_type": "direct",
		"priority": 3 
	},
]


# СЮЖЕТНЫЕ ПИСЬМА (цепочки)

const LETTERS_STORY := {
	# цепочка 1: Тайна дупла
	"story_oak_secret": [
		{
			"id": "story_oak_01",
			"type": "story",
			"story_id": "story_oak_secret",
			"step": 1,
			"requires_correct": false,  # первое письмо всегда приходит
			"sender": "Сова",
			"recipient": "Дятел",
			"text": "[hint]Дорогой Дятел[/hint]!\nВ старом дубе кто-то прячет странные вещи. Ты не замечал?\n— Сова",
			"hint_type": "direct"
		},
		{
			"id": "story_oak_02",
			"type": "story",
			"story_id": "story_oak_secret",
			"step": 2,
			"requires_correct": true,  # только если предыдущее доставлено правильно
			"next_day": true,          # приходит на следующий день
			"sender": "Дятел",
			"recipient": "Сова",
			"text": "[hint]Сова![/hint]\nЯ проверил [hint]дупло[/hint]. Там [hint]карта[/hint]! Но она порвана на три части.\n— Дятел",
			"hint_type": "hint"
		},
		{
			"id": "story_oak_03",
			"type": "story",
			"story_id": "story_oak_secret",
			"step": 3,
			"requires_correct": true,
			"next_day": true,
			"sender": "Сова",
			"recipient": "Медведь",
			"text": "[hint]Медведь![/hint]\nКажется, [hint]карта[/hint] ведёт к твоей старой берлоге. Помнишь что там?\n— Сова",
			"hint_type": "riddle"
		},
		{
			"id": "story_oak_04",
			"type": "story",
			"story_id": "story_oak_secret",
			"step": 4,
			"requires_correct": false,  # финал приходит в любом случае
			"next_day": true,
			"sender": "Медведь",
			"recipient": "Лиса",
			"text": "[hint]Лиса![/hint]\nЯ вспомнил! В [hint]берлоге[/hint] мой дед хранил легендарный рецепт малинового варенья!\n— Медведь",
			"hint_type": "direct"
		}
	],
	
	# цепочка 2: Жалоба (если игрок ошибся в story_oak_secret)
	"story_oak_complaint": [
		{
			"id": "story_oak_complaint_01",
			"type": "story",
			"story_id": "story_oak_complaint",
			"step": 1,
			"requires_correct": false,
			"sender": "Сова",
			"recipient": "Дятел",
			"text": "[hint]Дятел![/hint]\nТы не получил моё прошлое письмо? Я волнуюсь!\n— Сова",
			"hint_type": "direct"
		}
	],
	"story_noise_secret": [
		{
			"id": "story_noise_01",
			"type": "story",
			"story_id": "story_noise_secret",
			"step": 1,
			"requires_correct": false, 
			"sender": "Лиса",
			"recipient": "Дятел",
			"text": "Это уже невыносимо. Третий день подряд. [hint]Стук, стук, стук[/hint]. В 5 утра! \nУ кого там вместо мозга — долото?",
			"hint_type": "direct"
		},
		{
			"id": "story_noise_02",
			"type": "story",
			"story_id": "story_noise_secret",
			"step": 2,
			"requires_correct": true, 
			"next_day": true,          
			"sender": "Дятел",
			"recipient": "Лиса",
			"text": "Не жалуйся! Я строю дупло для твоих же будущих [hint]лисят[/hint]. \nИ это не стук, это перкуссия",
			"hint_type": "hint"
		},
				{
			"id": "story_noise_03",
			"type": "story",
			"story_id": "story_noise_secret",
			"step": 3,
			"requires_correct": true,  
			"next_day": true,          
			"sender": "Лиса",
			"recipient": "Дятел",
			"text": "Дорогой [hint]Дятел![/hint] \nПрости, что накричала на тебя из-за стука. Это была не ты, это у меня были блохи (уже нет). \nВ знак мира посылаю тебе баночку малинового варенья. ",
			"hint_type": "hint"
		}
	],
	"story_noise_complaint": [
		{
			"id": "story_noise_complaint_01",
			"type": "story",
			"story_id": "story_noise_complaint",
			"step": 1,
			"requires_correct": false,
			"sender": "Сова",
			"recipient": "Лиса",
			"text": "Я вообще сплю днём, а стучу только клювом, когда зеваю! \nЭто ваш почтальон [hint]спамит мне ложные обвинения![/hint]",
			"hint_type": "direct"
		}	
	],
	"story_rabbit_family_secret": [
		{
			"id": "story_rabbit_family_secret_01",
			"type": "story",
			"story_id": "story_rabbit_family_secret",
			"step": 1,
			"requires_correct": false,  
			"sender": "Заяц",
			"recipient": "Заяц",
			"text": "[hint]Зайка![/hint] \nЯ испекла морковный пирог с предсказаниями. Первый кусочек сказал: «Сегодня тебя кто-то ждёт». Второй: «Не ешь снег». \nP.S. Твой шарфик я постирала, он больше не колется",
			"hint_type": "direct"
		},
		{
			"id": "story_rabbit_family_secret_02",
			"type": "story",
			"story_id": "story_rabbit_family_secret",
			"step": 2,
			"requires_correct": true,  
			"next_day": true,          
			"sender": "Заяц",
			"recipient": "Заяц",
			"text": "[hint]Бабусь[/hint], ты была права! Меня ждал Волк, но он хотел не обниматься. Еле унёс ноги. Снег есть перестал. \n[hint]А шарфик...[/hint] ты его сожала, он теперь на белку влезет. \nЛюблю!",
			"hint_type": "direct"
		},
	],
	"story_missing_leaves_secret": [
		{
			"id": "story_missing_leaves_secret_01",
			"type": "story",
			"story_id": "story_missing_leaves_secret",
			"step": 1,
			"requires_correct": false,  
			"sender": "Сова",
			"recipient": "???",
			"text": "Кто-то ворует сухие листья с моего любимого дуба. \nЯ их собирала для гербария. Пропало уже три пучка. \nЕсли найду вора — выщипаю все перья. Сова",
			"hint_type": "direct"
		},		
		{
			"id": "story_missing_leaves_secret_02",
			"type": "story",
			"story_id": "story_missing_leaves_secret",
			"step": 2,
			"requires_correct": true,  
			"next_day": true,          
			"sender": "Волк",
			"recipient": "???",
			"text": "Мне нужны сухие листья. Много. Подстилка в логове прохудилась. \nЕсли у кого есть лишние — поменяю на вкусную косточку. Волк",
			"hint_type": "direct"
		},
				{
			"id": "story_missing_leaves_secret_03",
			"type": "story",
			"story_id": "story_missing_leaves_secret",
			"step": 3,
			"requires_correct": true,  
			"next_day": true,          
			"sender": "Заяц",
			"recipient": "???",
			"text": "«Кс-кс-кс. [hint]Листья[/hint] у меня. Тот самый дуб. Приходи один. \nМарки клеить не пробовал? Они же липкие. \nКс.",
			"hint_type": "direct"
		},
	],
	"story_surveillance_secret": [
		{
			"id": "story_surveillance_secret_01",
			"type": "story",
			"story_id": "story_surveillance_secret",
			"step": 1,
			"requires_correct": false,  
			"sender": "Дятел",
			"recipient": "Дятел",
			"text": "[hint]Бригада Дятлов[/hint], мы организовали наблюдение. Объект — жирный.",
			"hint_type": "direct"
		},
		{
			"id": "story_surveillance_secret_02",
			"type": "story",
			"story_id": "story_surveillance_secret",
			"step": 2,
			"requires_correct": true,  
			"next_day": true,         
			"sender": "Дятел",
			"recipient": "Дятел",
			"text": "Подозреваем, что он не настоящий медведь. Где храп? Где топот? Где объеденные кусты малины? Может, это человек в костюме? Или робот? Следим. [hint]Бригада дятлов[/hint] ",
			"hint_type": "direct"
		},
		{
			"id": "story_surveillance_secret_03",
			"type": "story",
			"story_id": "story_surveillance_secret",
			"step": 3,
			"requires_correct": true, 
			"next_day": true,          
			"sender": "Дятел",
			"recipient": "Дятел",
			"text": "Начало записи : — Давай напишем план наблюдения. \n— Погоди. А нам действительно стоит обсуждать это через почту? Почтальон всё читает. \n— И что? Он же лесной. Не выдаст. \n— Ты странный [hint]дятел[/hint]. \n— А ты параноик. \n Конец записи.",
			"hint_type": "direct"
		}, 
	],
		"story_surveillance_complaint": [
		{
			"id": "story_surveillance_complaint_01",
			"type": "story",
			"story_id": "story_surveillance_complaint",
			"step": 1,
			"requires_correct": false,
			"sender": "Медведь",
			"recipient": "Дятел",
			"text": "Наблюдайте дальше, [hint]Дятлы[/hint]. Но теперь — громко. Чтобы я слышал",
			"hint_type": "direct"
		}
	],
		"story_moles_drama_secret": [
		{
			"id": "story_moles_drama_secret_01",
			"type": "story",
			"story_id": "story_moles_drama_secret",
			"step": 1,
			"requires_correct": false,  
			"sender": "Крот",
			"recipient": "Крот",
			"text": "Всё. Ухожу. Ты слишком много [hint]копаешь[/hint] на юг, а я люблю северные [hint]норы[/hint]. Прощай. [hint]Крот[/hint]",
			"hint_type": "direct"
		},
			{
			"id": "story_moles_drama_secret_02",
			"type": "story",
			"story_id": "story_moles_drama_secret",
			"step": 2,
			"requires_correct": true,
			"next_day": true,         
			"sender": "Крот",
			"recipient": "Крот",
			"text": "Я соврала. Я никуда не ушла. Просто испугалась. Я беременна. У нас будут маленькие [hint]землекопы[/hint]. Прости за вчерашнее, [hint]Крот[/hint].",
			"hint_type": "direct"
		}
		],
		"story_letters_postman_secret": [
		{
			"id": "story_letters_postman_secret_01",
			"type": "story",
			"story_id": "story_letters_postman_secret",
			"step": 1,
			"requires_correct": false,
			"sender": "Сова",
			"recipient": "???",
			"text": "В мешке было 38 писем. \nСейчас — 37. \nКакое ты оставил себе?",
			"hint_type": "direct"
		},
			{
			"id": "story_letters_postman_secret_02",
			"type": "story",
			"story_id": "story_letters_postman_secret",
			"step": 2,
			"requires_correct": true,
			"next_day": true,
			"sender": "Сова",
			"recipient": "???",
			"text": "Ты ведь заметил, что некоторые письма уже были открыты до тебя? \nВопрос только в том — кем.",
			"hint_type": "direct"
		},
			{
			"id": "story_letters_postman_secret_03",
			"type": "story",
			"story_id": "story_letters_postman_secret",
			"step": 3,
			"requires_correct": true,
			"next_day": true,
			"sender": "Сова",
			"recipient": "???",
			"text": "Ты всё ещё думаешь, что случайно упал в тот овраг?",
			"hint_type": "direct"
		}
		]
}


const LETTERS_DAY_STORY := {
	3: [  # день 3 - слухи
		{
			"id": "day_story_03",
			"type": "day_story",
			"day": 3,
			"sender": "Волк",
			"recipient": "Волк",
			"text": "[hint]Зуб[/hint], я служил под твоим [hint]воем[/hint] семь зим, но больше не могу. Ты бросаешься даже на своих. Стая не пойдёт за [hint]«Бешеным Зубом».[/hint]",
			"hint_type": "riddle"
		}
	],
	7: [  # день 7 - разгадка
		{
			"id": "day_story_07",
			"type": "day_story",
			"day": 7,
			"sender": "Бобр",
			"recipient": "Лиса",
			"text": "[hint]Рыжая[/hint], если ты ещё раз повесишь плакат с колой на мою плотину — я прибью его вместе с тобой. Бобры и так злые из-за коры.",
			"hint_type": "riddle"
		}
	],
	9: [  
		{
			"id": "day_story_9",
			"type": "day_story",
			"day": 9,
			"sender": "Медведь",
			"recipient": "Заяц",
			"text": "Не выпускай [hint]зайчат[/hint] из дома. Вчера возле ручья олень бился рогами о камень, пока не потерял сознание. А потом встал и пошёл дальше, будто ничего не произошло.",
			"hint_type": "direct"
		}
	],
	10: [
		{
			"id": "day_story_10",
			"type": "day_story",
			"day": 10,
			"sender": "Лиса",
			"recipient": "???",
			"text": "Кто-нибудь, снимите [hint]Потапыча[/hint] с сосны. Дятлы не дают ему слезть уже второй день. Они долбят ствол каждый раз, когда он пытается спуститься.",
			"hint_type": "riddle"
		},
		{
			"id": "day_story_11",
			"type": "day_story",
			"day": 10,
			"sender": "Волк",
			"recipient": "Лиса",
			"text": "[hint]Алиса[/hint], вчера ночью дятлы стучали не по деревьям. Звук шёл из-под земли.",
			"hint_type": "riddle"
		},
	],
	11: [
		{
			"id": "day_story_12",
			"type": "day_story",
			"day": 11,
			"sender": "Волк",
			"recipient": "Крот",
			"text": "Если письмо найдёт того, кто [hint]умеет копать[/hint] — передайте: [hint]тоннели[/hint] слишком большие. Мы нашли старые балки глубоко под лесом. И чьи-то следы.",
			"hint_type": "riddle"
		}
		],
	12: [ 
		{
			"id": "day_story_13",
			"type": "day_story",
			"day": 12,
			"sender": "Заяц",
			"recipient": "Заяц",
			"text": "[hint]Банни[/hint], он вернулся сам. В том же шарфике. Только мать говорит, что раньше у него были карие глаза.",
			"hint_type": "riddle"
		}
		],
	14: [ 
		{
			"id": "day_story_14",
			"type": "day_story",
			"day": 14,
			"sender": "Сова",
			"recipient": "Сова",
			"text": "Главной [hint]сове[/hint]. Срочно. У больных одинаковая особенность: они знают то, чего не могли знать.",
			"hint_type": "riddle"
		}
		]
}


static func get_letters_for_day(day: int, active_recipients: Array,
		delivered_ids: Array, story_progress: Dictionary) -> Array:

	var result := []

	# обязательные письма окружающего мира
	# без фильтра получателем.
	var day_stories = _get_day_story_letters(day, delivered_ids)
	result.append_array(day_stories)

	if day == 1:
		result.append_array(_get_tutorial_letters(active_recipients))

		var remaining = 10 - result.size()
		if remaining > 0:
			result.append_array(
				_get_common_letters(
					remaining,
					active_recipients,
					delivered_ids,
					true
				)
			)

	else:
		var story = _get_story_letters(story_progress, delivered_ids)
		result.append_array(story)

		var remaining = 10 - result.size()
		if remaining > 0:
			result.append_array(
				_get_common_letters(
					remaining,
					active_recipients,
					delivered_ids,
					false
				)
			)

	# максимум 10 писем за день
	result = result.slice(0, 10)
	result.shuffle()

	return result

	
static func _get_tutorial_letters(active_recipients: Array) -> Array:
	"""Выбирает 2-4 обучающих письма для первого дня"""
	var selected := []
	

	var sorted = LETTERS_TUTORIAL.duplicate()
	sorted.sort_custom(func(a, b): return a["priority"] < b["priority"])
	
	for letter in sorted:
		if letter["recipient"] in active_recipients or letter["recipient"] == "???":
			selected.append(letter.duplicate())
		
		if selected.size() >= 4:
			break
	
	
	if selected.size() < 2:
		var common = _get_common_letters(2 - selected.size(), active_recipients, [], true)
		selected += common
	
	return selected

static func _get_story_letters(story_progress: Dictionary, delivered_ids: Array) -> Array:
	# выдает письма активных сюжетных цепочек
	var result := []
	
	for story_id in LETTERS_STORY:
		var steps = LETTERS_STORY[story_id]
		
		
		if "_complaint" in story_id:
			continue
		
		# определяем текущий шаг
		var current_step = 1
		if story_progress.has(story_id):
			var prog = story_progress[story_id]
			if prog.get("ended", false):
				continue
			
			if prog.get("last_correct", true):
				current_step = prog.get("last_step", 0) + 1
			else:
				# игрок ошибся - поиск ветки complaint
				var complaint_id = story_id.replace("_secret", "_complaint")
				if LETTERS_STORY.has(complaint_id):
					var complaint_letter = LETTERS_STORY[complaint_id][0].duplicate()
					if not complaint_letter["id"] in delivered_ids:
						result.append(complaint_letter)
						story_progress[story_id] = {"ended": true}
				continue
		
		
		for letter in steps:
			if letter["step"] == current_step:
				if not letter["id"] in delivered_ids:
					result.append(letter.duplicate())
					
					if current_step >= steps.size():
						story_progress[story_id] = {"ended": true}
				break  # Только одно письмо из цепочки
	
	return result


static func _get_common_letters(count: int, active_recipients: Array, 
		delivered_ids: Array, strict: bool = false) -> Array:
	# слечайные обычные письма
	var result := []
	var pool := []
	

	for letter in LETTERS_DATABASE:
		if letter["id"] in delivered_ids:
			continue
		if letter["recipient"] in active_recipients or letter["recipient"] == "???":
			pool.append(letter.duplicate())


	if not strict and pool.size() < count:
		for letter in LETTERS_DATABASE:
			if letter["id"] in delivered_ids:
				continue
			if letter["recipient"] in active_recipients or letter["recipient"] == "???":
				continue  
			pool.append(letter.duplicate())
				
	
	pool.shuffle()
	
	for i in range(min(count, pool.size())):
		result.append(pool[i])
	
	return result
	
static func get_random_letter() -> Dictionary:
	return LETTERS_DATABASE[randi() % LETTERS_DATABASE.size()].duplicate()

static func get_letter_for_recipients(valid_recipients: Array) -> Dictionary:
	# получить письмо адресат которого есть среди активных пеньков
	var valid_letters := []
	for letter in LETTERS_DATABASE:
		if letter.recipient in valid_recipients:
			valid_letters.append(letter)
	
	if valid_letters.is_empty():
		return get_random_letter()
	
	return valid_letters[randi() % valid_letters.size()].duplicate()

static func find_letter(sender_name: String, recipient_name: String) -> Dictionary:
	for letter in LETTERS_DATABASE:
		if letter["sender"] == sender_name and letter["recipient"] == recipient_name:
			return letter
 
	# поиск в обучающих
	for letter in LETTERS_TUTORIAL:
		if letter["sender"] == sender_name and letter["recipient"] == recipient_name:
			return letter
	
	# поиск в сюжетных
	for story_id in LETTERS_STORY:
		for letter in LETTERS_STORY[story_id]:
			if letter["sender"] == sender_name and letter["recipient"] == recipient_name:
				return letter
 
	push_warning("Письмо не найдено для: %s -> %s" % [sender_name, recipient_name])
	return {}  

static func _get_day_story_letters(day: int, delivered_ids: Array) -> Array:
	# возврат сюжетных писем для конкретного дня
	var result := []
	
	if not LETTERS_DAY_STORY.has(day):
		return result
	
	for letter in LETTERS_DAY_STORY[day]:
		if not letter["id"] in delivered_ids:
			result.append(letter.duplicate())
	
	return result
	
