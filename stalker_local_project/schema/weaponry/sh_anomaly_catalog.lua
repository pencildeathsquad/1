-- S.T.A.L.K.E.R. the Local Project
-- Dynamic Helix item definitions for the Anomaly TFA weapon pack.
-- The weapon pack, TFA Base and TFA INS2 Shared Parts must be mounted by the game.

if (!ix or !ix.item or !ix.item.Register) then
    ErrorNoHalt("[SLP Arsenal] Helix item registry is unavailable.\n")
    return
end

Schema = Schema or {}
Schema.AnomalyArsenal = Schema.AnomalyArsenal or {}
local A = Schema.AnomalyArsenal

local SLOT_2 = {
    bizon = true, kiparis = true, mp5 = true, mp5_nimble = true,
    mp5sd = true, mp7 = true, p90 = true, pp2000 = true,
    ppsh41 = true, ump45 = true, vityaz = true, vz61 = true
}

local SLOT_4 = {
    m249 = true, m60 = true, pkm = true, pkm_zulus = true,
    pkp = true, rpd = true, rpk = true, rpk74 = true,
    gauss = true, m82 = true, m98b = true, vssk = true,
    m79 = true, rg6 = true, rpg7 = true
}

local THROWABLES = {
    bolt = true, bolt_bullet = true, f1 = true, gd5 = true, rgd5 = true
}

local function GetWeaponSlotSize(className, swep)
    local shortName = string.gsub(className, "^tfa_anomaly_", "")

    if (swep.Slot == 0 or swep.Slot == 1 or THROWABLES[shortName]) then
        return 1
    end

    if (SLOT_2[shortName]) then
        return 2
    end

    if (SLOT_4[shortName]) then
        return 4
    end

    return 3
end

-- Short in-world item descriptions based on the real firearm's development history.
-- Variants inherit the history of their underlying platform.
local WEAPON_LORE = {
    {"knife", "Боевой нож — компактный клинковый инструмент для ближнего боя и полевых работ. В Зоне такие ножи используют сталкеры для самообороны, хозяйственных задач и добивания мутантов."},
    {"axe", "Полевой топор — холодное оружие и универсальный инструмент выживания. Его конструкция восходит к обычным походным и плотницким топорам; в Зоне он пригоден для рубки древесины и ближнего боя."},
    {"hatchet", "Туристический топорик — компактный рубящий инструмент, созданный для лагерных и хозяйственных работ. В условиях Зоны его также используют как импровизированное холодное оружие."},
    {"bayonet", "Штык-нож — клинковое оружие, разработанное для установки на штатную винтовку и использования отдельно. Конкретная форма и крепление зависят от базовой модели автомата."},
    {"bolt", "Металлический болт — простой расходный предмет, который сталкеры бросают перед собой для проверки подозрительных участков и реакции аномалий."},
    {"f1", "Ручная оборонительная граната Ф-1 разработана на основе французской гранаты F1 и принята на вооружение в СССР в 1940-х годах. Её характерный рифлёный корпус рассчитан на образование осколков."},
    {"rgd5", "РГД-5 — советская ручная наступательная граната, принятая на вооружение в 1954 году. Компактный корпус и сравнительно небольшая масса сделали её распространённым образцом пехотного вооружения."},
    {"gd5", "Ручная граната семейства ГД-5 в арсенале Зоны представляет собой компактное осколочное средство ближнего боя, рассчитанное на применение пехотой и полевыми группами."},
    {"pm", "Пистолет Макарова разработан Николаем Макаровым в конце 1940-х годов и принят на вооружение СССР в 1951 году. Компактное оружие стало одним из самых массовых советских служебных пистолетов."},
    {"pb", "ПБ создан в ЦНИИточмаш на базе конструкции ПМ и принят на вооружение в 1967 году. Его интегрированный глушитель предназначен для снижения звука выстрела."},
    {"aps", "Автоматический пистолет Стечкина разработан Игорем Стечкиным в конце 1940-х годов и принят на вооружение в 1951-м. Рассчитывался на экипажи и подразделения, которым требовалось компактное оружие с автоматическим огнём."},
    {"tt33", "ТТ образца 1933 года создан Фёдором Токаревым на Тульском оружейном заводе. До появления ПМ был штатным советским армейским пистолетом."},
    {"m1911", "Конструкция Джона Браунинга принята армией США в 1911 году. M1911 десятилетиями оставался основным американским армейским пистолетом и получил множество модернизаций."},
    {"browning", "Browning Hi-Power разработан Джоном Браунингом и завершён Дьёдонне Сэвом; серийное производство началось в 1935 году. Пистолет получил широкое распространение среди армий и полиции разных стран."},
    {"beretta", "Семейство Beretta 92 разработано итальянской компанией Fabbrica d'Armi Pietro Beretta в 1970-х годах. В 1985 году вариант M9 был принят на вооружение вооружённых сил США."},
    {"cz52", "CZ vz. 52 разработан в Чехословакии под руководством Яна и Ярослава Кратoхвилов и принят на вооружение в 1952 году. Отличается необычной роликовой системой запирания."},
    {"cz75", "CZ 75 создан братьями Йозефом и Франтишеком Коуцкими на заводе Česká zbrojovka; представлен в 1975 году. Удачная эргономика и конструкция сделали его популярным далеко за пределами Чехословакии."},
    {"five_seven", "FN Five-seveN разработан бельгийской Fabrique Nationale в связке с патроном 5,7×28 мм. Пистолет появился в конце 1990-х годов как часть комплекса оружия для персональной обороны."},
    {"fn57", "FN Five-seveN разработан бельгийской Fabrique Nationale в связке с патроном 5,7×28 мм. Пистолет появился в конце 1990-х годов как часть комплекса оружия для персональной обороны."},
    {"glock", "Пистолеты Glock разработаны австрийской компанией Glock GmbH под руководством Гастона Глока. Первое поколение Glock 17 поступило на вооружение Австрии в 1982 году."},
    {"desert_eagle", "Desert Eagle разработан американской Magnum Research при участии израильской IMI; проект появился в 1980-х годах. Крупнокалиберный самозарядный пистолет известен массивной конструкцией и мощными патронами."},
    {"mp412", "Револьвер МР-412 «Рекс» разработан на Ижевском механическом заводе в 1990-х годах. Экспортный проект с переломной рамкой и экстракцией гильз не получил широкого распространения."},
    {"kiparis", "ПП-91 «Кипарис» разработан в ЦКИБ СОО в начале 1990-х годов на основе более ранней разработки Евгения Драгунова. Компактный пистолет-пулемёт предназначался для силовых структур."},
    {"vz61", "Škorpion vz. 61 разработан Мирославом Рыбаржем в Чехословакии и принят на вооружение в 1961 году. Компактный автомат предназначался для экипажей, связистов и подразделений специальных задач."},
    {"pp2000", "ПП-2000 разработан в КБП в Туле в начале 2000-х годов. Компактный российский пистолет-пулемёт создавался для подразделений, которым требовалось лёгкое оружие под 9×19 мм."},
    {"p90", "FN P90 создан бельгийской Fabrique Nationale в конце 1980-х годов как оружие персональной обороны. Его компоновка булл-пап и горизонтальный магазин рассчитаны на компактность и большую ёмкость."},
    {"bizon", "ПП-19 «Бизон» разработан в Ижевске Виктором и Алексеем Калашниковыми в начале 1990-х годов. Главная особенность конструкции — цилиндрический шнековый магазин большой ёмкости."},
    {"vityaz", "ПП-19-01 «Витязь» разработан концерном «Ижмаш» на основе автомата АКС-74У. Принят на вооружение МВД России в 2000-х годах; использует обычные коробчатые магазины."},
    {"mp5", "Heckler & Koch MP5 разработан в Германии в 1960-х годах на основе конструкции G3. Став одним из наиболее известных пистолетов-пулемётов, он широко использовался полицией и спецподразделениями."},
    {"mp7", "HK MP7 разработан немецкой Heckler & Koch в конце 1990-х годов под патрон 4,6×30 мм. Создавался как компактное оружие персональной обороны с повышенной пробивной способностью."},
    {"ump", "Heckler & Koch UMP разработан в 1990-х годах как более лёгкая и доступная альтернатива MP5. Семейство выпускалось под несколько распространённых пистолетных патронов."},
    {"ppsh", "ППШ-41 разработан Георгием Шпагиным и принят на вооружение СССР в декабре 1940 года. Простота массового производства и высокая скорострельность сделали его одним из символов советского оружия Второй мировой войны."},
    {"ak47", "АК разработан Михаилом Калашниковым и принят на вооружение СССР в 1949 году. Простая и надёжная конструкция стала основой огромного семейства автоматов."},
    {"akm", "АКМ принят на вооружение СССР в 1959 году как модернизация автомата Калашникова. Изменения упростили производство и снизили массу оружия."},
    {"ak74", "АК-74 разработан под руководством Михаила Калашникова и принят на вооружение СССР в 1974 году. Переход на патрон 5,45×39 мм уменьшил отдачу и массу боекомплекта."},
    {"ak12", "АК-12 разработан концерном «Калашников» в рамках программы создания экипировки «Ратник». Современная версия семейства получила обновлённую эргономику и интерфейсы для установки оборудования."},
    {"aek971", "АЕК-971 создан на Ковровском механическом заводе под руководством Станислава Кокшарова в 1970-х годах. Сбалансированная автоматика разрабатывалась для уменьшения подброса при стрельбе очередями."},
    {"an94", "АН-94 «Абакан» разработан Геннадием Никоновым и принят на вооружение России в 1997 году. Его сложная система автоматики обеспечивает режим сдвоенного темпа стрельбы."},
    {"galil", "Galil разработан Israel Military Industries на основе опыта эксплуатации автоматов семейства АК и финского Valmet. Принят на вооружение Армии обороны Израиля в 1970-х годах."},
    {"fal", "FN FAL разработан бельгийской Fabrique Nationale в послевоенные годы и выпускался с 1950-х. Благодаря широкому экспорту получил прозвище «правая рука свободного мира»."},
    {"fnc", "FN FNC создан бельгийской Fabrique Nationale в 1970-х годах как современный автомат под патрон 5,56×45 мм. В 1980-х годах его приняли на вооружение Бельгии."},
    {"lr300", "LR-300 разработан американской компанией Leitner-Wise Rifle Company на базе платформы AR-15. Отличается переработанной газовой системой и компактной компоновкой."},
    {"m16", "M16 вырос из экспериментальной винтовки AR-15 конструкции Юджина Стоунера. Принятие на вооружение США состоялось в 1960-х годах; поздние версии получили многочисленные улучшения."},
    {"m4", "Карабин M4 разработан на базе семейства M16 компанией Colt для вооружённых сил США. В 1990-х годах он стал стандартным компактным оружием американской армии."},
    {"l85", "L85 — британская винтовка компоновки булл-пап, разработанная в рамках программы SA80. Принята на вооружение Великобритании в 1980-х годах."},
    {"hk416", "HK416 разработан немецкой Heckler & Koch в 2000-х годах на основе AR-15 с газовым поршнем короткого хода. Платформа создавалась с учётом требований специальных подразделений."},
    {"g36", "G36 разработана Heckler & Koch в 1990-х годах и принята на вооружение Бундесвера в 1995 году. В конструкции широко применены полимерные детали и модульные узлы."},
    {"famas", "FAMAS разработан французской государственной оружейной мастерской MAS в 1960–1970-х годах. Винтовка булл-пап стала штатным оружием французской армии с 1978 года."},
    {"aug", "Steyr AUG разработан австрийской Steyr-Daimler-Puch и представлен в 1977 году. Модульная компоновка булл-пап позволяла менять конфигурацию оружия заменой основных узлов."},
    {"xm8", "XM8 — американский опытный автомат, созданный в начале 2000-х годов компанией Heckler & Koch для программы OICW. Несмотря на испытания, на вооружение он принят не был."},
    {"sg550", "SIG SG 550 разработан швейцарской SIG в 1970–1980-х годах и принят на вооружение Швейцарии в 1990 году под обозначением Stgw 90."},
    {"scar", "FN SCAR разработан бельгийской Fabrique Nationale для конкурса USSOCOM в начале 2000-х годов. Семейство создавалось в вариантах под разные боеприпасы и задачи."},
    {"f2000", "FN F2000 разработан бельгийской Fabrique Nationale и представлен в 2001 году. Винтовка булл-пап получила необычную систему выброса гильз вперёд."},
    {"ash12", "АШ-12 разработан ЦКИБ СОО по заказу российских сил специальных операций в 2000-х годах. Крупнокалиберная система предназначена для задач на коротких дистанциях."},
    {"g3", "Heckler & Koch G3 разработана в послевоенной Германии на основе конструкции CETME. В 1959 году винтовка была принята на вооружение Бундесвера и экспортировалась во многие страны."},
    {"asval", "АС «Вал» разработан в ЦНИИточмаш Петром Сердюковым в 1980-х годах. Комплекс под патрон 9×39 мм изначально создавался для бесшумной стрельбы и оснащён интегрированным глушителем."},
    {"vintorez", "ВСС «Винторез» разработана Петром Сердюковым в ЦНИИточмаш и принята на вооружение в конце 1980-х годов. Снайперская винтовка использует специальный дозвуковой патрон 9×39 мм."},
    {"9a91", "9А-91 разработан в КБП в начале 1990-х годов как компактное оружие под специальные патроны 9×39 мм. Предназначался для подразделений, которым требовалась высокая эффективность на малых дистанциях."},
    {"vsk94", "ВСК-94 создан в КБП на базе автомата 9А-91 в 1990-х годах. Компактная бесшумная снайперская система использует патрон 9×39 мм."},
    {"sr3", "СР-3 «Вихрь» разработан в ЦНИИточмаш на базе автомата АС «Вал». Компактная система под 9×39 мм предназначалась для скрытого ношения и специальных подразделений."},
    {"groza", "ОЦ-14 «Гроза» разработан в ЦКИБ СОО в начале 1990-х годов. Модульная система булл-пап могла комплектоваться под разные боеприпасы и дополнительными узлами."},
    {"svt40", "СВТ-40 разработана Фёдором Токаревым и принята на вооружение СССР в 1940 году. Самозарядная винтовка использовалась Красной армией в годы Второй мировой войны."},
    {"mosin", "Винтовка Мосина принята на вооружение Российской императорской армии в 1891 году. Конструкция Сергея Мосина стала одной из самых долгоживущих армейских винтовочных систем."},
    {"sks", "СКС разработан Сергеем Симоновым в конце Второй мировой войны и принят на вооружение СССР в 1949 году. Карабин использует промежуточный патрон 7,62×39 мм."},
    {"kar98", "Karabiner 98k создан немецкой Mauser и принят на вооружение Германии в 1935 году. Болтовая винтовка стала основным индивидуальным оружием Вермахта во Второй мировой войне."},
    {"remington700", "Remington Model 700 представлен американской компанией Remington Arms в 1962 году. Болтовая платформа получила широкое распространение среди охотников, стрелков и военных."},
    {"m24", "M24 — снайперская система армии США на базе Remington Model 700, принятая на вооружение в 1988 году. Комплекс рассчитан на точную стрельбу на большие дистанции."},
    {"sv98", "СВ-98 разработана Ижевским машиностроительным заводом в конце 1990-х годов как высокоточная магазинная винтовка для российских силовых структур."},
    {"trg", "Sako TRG разработана финской компанией Sako в 1990-х годах. Семейство высокоточных винтовок предназначено для спортивной, полицейской и военной стрельбы."},
    {"l96", "Accuracy International Arctic Warfare создана британской компанией Accuracy International в 1980-х годах. Винтовка получила широкое распространение благодаря точности и надёжности в сложных условиях."},
    {"mk14", "Mk 14 Enhanced Battle Rifle создана на базе M14 для вооружённых сил США в 2000-х годах. Модернизация добавила регулируемый приклад и интерфейсы для оборудования."},
    {"sr25", "SR-25 разработана Юджином Стоунером и компанией Knight's Armament на базе AR-10. Винтовка под винтовочный патрон предназначена для точной стрельбы и поддержки подразделений."},
    {"svd", "СВД разработана Евгением Драгуновым и принята на вооружение СССР в 1963 году. Самозарядная винтовка предназначена для повышения дальности эффективного огня стрелкового отделения."},
    {"svu", "СВУ создана в ЦКИБ СОО на базе СВД с переходом к компоновке булл-пап. Разработка предназначалась для получения более компактной снайперской винтовки."},
    {"wa2000", "Walther WA 2000 разработана немецкой Carl Walther в конце 1970-х годов. Высокоточная винтовка булл-пап выпускалась небольшими сериями и стала редкой коллекционной системой."},
    {"vssk", "ВССК «Выхлоп» разработан в ЦКИБ СОО для специальных подразделений. Крупнокалиберная малошумная система использует специально созданный дозвуковой патрон 12,7×55 мм."},
    {"m98b", "Barrett Model 98B разработана американской Barrett Firearms в 2000-х годах. Болтовая винтовка под .338 Lapua Magnum рассчитана на точную стрельбу на большие дистанции."},
    {"m82", "Barrett M82 разработана американцем Ронни Барреттом в 1980-х годах. Самозарядная крупнокалиберная винтовка получила известность как противоматериальная система."},
    {"gauss", "Гаусс-пушка, известная как «Изделие № 62», была разработана в секретных научных лабораториях Зоны на базе проекта электромагнитного ускорителя. Система разгоняет специальный снаряд электромагнитным полем и стала уникальным высокоточным оружием, созданным уже после появления Зоны."},
    {"pkm", "ПКМ разработан Михаилом Калашниковым и принят на вооружение СССР в 1969 году. Модернизация пулемёта Калашникова уменьшила массу и упростила эксплуатацию."},
    {"pkp", "ПКП «Печенег» создан на базе ПКМ в ЦНИИточмаш в 1990-х годах. Изменённый ствол и система охлаждения рассчитаны на длительный интенсивный огонь."},
    {"rpd", "РПД разработан Василием Дегтярёвым под промежуточный патрон 7,62×39 мм и принят на вооружение в 1948 году. Лёгкий пулемёт использовался в послевоенных армиях многих стран."},
    {"m249", "M249 — американское обозначение FN Minimi, разработанного бельгийской Fabrique Nationale в 1970-х годах. Принят на вооружение США в 1984 году как лёгкий пулемёт отделения."},
    {"rpk", "РПК разработан Михаилом Калашниковым на базе автомата АКМ и принят на вооружение СССР в 1961 году. Усиленный ствол и сошки предназначены для ведения продолжительного огня."},
    {"rpg7", "РПГ-7 разработан ГСКБ-47 и принят на вооружение СССР в 1961 году. Реактивный гранатомёт получил широкое распространение благодаря простоте и разнообразию боеприпасов."},
    {"m79", "M79 разработан в США в рамках программы создания 40-мм гранатомёта и принят на вооружение в 1961 году. Однозарядная схема обеспечивает применение различных типов гранат."},
    {"rg6", "РГ-6 разработан в России в начале 1990-х годов как шестизарядный ручной гранатомёт. Барабанная схема позволяет быстро производить несколько выстрелов подряд."},
    {"m203", "M203 разработан американской AAI и принят на вооружение в конце 1960-х годов. Подствольный гранатомёт устанавливается на винтовки семейства M16 и их производные."},
    {"spas12", "Franchi SPAS-12 разработан итальянской компанией Franchi в 1970-х годах. Ружьё сочетает помповый и самозарядный режимы работы."},
    {"protecta", "Armsel Striker и его развитие Protecta созданы в Южной Африке в 1980-х годах. Вращающийся барабан обеспечивает многозарядность без обычного трубчатого магазина."},
    {"saiga", "Семейство «Сайга» создано на Ижмаше на базе автомата Калашникова для гражданского рынка. Гладкоствольные варианты получили широкое распространение с 1990-х годов."},
    {"vepr", "«Вепрь» разработан заводом «Молот» на базе ручного пулемёта Калашникова. Самозарядные карабины семейства выпускаются с 1990-х годов."},
    {"usas12", "USAS-12 разработан Джоном Тревором и компанией Gilbert Equipment в 1980-х годах. Автоматическое гладкоствольное оружие выпускалось для военного и полицейского применения."},
    {"remington870", "Remington Model 870 представлен компанией Remington Arms в 1950 году. Помповое ружьё стало одной из наиболее массовых платформ своего класса."},
    {"mossberg590", "Mossberg 590 создан американской O.F. Mossberg & Sons как служебное помповое ружьё. Семейство 590 получило распространение в полиции и вооружённых силах."},
    {"toz34", "ТОЗ-34 разработано в Тульском оружейном заводе под руководством Николая Королёва и выпускалось с 1960-х годов. Переломное двуствольное ружьё известно низкой массой и характерным профилем."},
    {"mp133", "МР-133 разработан Ижевским механическим заводом как помповое гладкоствольное ружьё для гражданского и служебного применения."},
    {"mp153", "МР-153 разработан Ижевским механическим заводом и серийно выпускался с начала 2000-х годов. Самозарядное ружьё получило широкое распространение благодаря надёжной газоотводной системе."}
}

local function GetWeaponDescription(className, swep)
    local shortName = string.lower(string.gsub(className, "^tfa_anomaly_", ""))
    local displayName = string.lower(tostring(swep.PrintName or ""))
    local haystack = shortName .. " " .. displayName

    -- Classify melee/throwable equipment before firearm platform matching.
    if (string.find(haystack, "axe", 1, true) or string.find(haystack, "hatchet", 1, true)
        or string.find(haystack, "топор", 1, true)) then
        return "Полевой топор — холодное оружие и универсальный инструмент выживания. Его конструкция восходит к походным и плотницким топорам; в Зоне он пригоден для хозяйственных работ и ближнего боя."
    end
    if (string.find(haystack, "knife", 1, true) or string.find(haystack, "нож", 1, true)) then
        return "Боевой нож — компактное клинковое оружие для ближнего боя и полевых работ. Подобные ножи используют военные, охотники и сталкеры как инструмент выживания."
    end
    if (string.find(haystack, "bayonet", 1, true) or string.find(haystack, "штык", 1, true)) then
        return "Штык-нож — клинковое оружие, разработанное для установки на винтовку и использования отдельно. Конструкция сочетает функции штыка и полевого ножа."
    end
    if (string.find(haystack, "bolt", 1, true) or string.find(haystack, "болт", 1, true)) then
        return "Металлический болт — простой расходный предмет, который сталкеры бросают перед собой для проверки подозрительных участков и реакции аномалий."
    end
    if (string.find(haystack, "gauss", 1, true) or string.find(haystack, "гаус", 1, true)) then
        return "Гаусс-пушка, известная как «Изделие № 62», была разработана в секретных научных лабораториях Зоны на базе проекта электромагнитного ускорителя. Система разгоняет специальный снаряд электромагнитным полем и стала уникальным высокоточным оружием, созданным уже после появления Зоны."
    end
    if (string.find(haystack, "grenade", 1, true) or string.find(haystack, "гранат", 1, true)
        or string.find(haystack, "rgd", 1, true) or string.find(haystack, "f1", 1, true)) then
        return "Ручная граната — штатное осколочное средство пехоты, предназначенное для поражения целей за укрытиями и на короткой дистанции. В Зоне подобные боеприпасы ценятся за компактность и универсальность."
    end

    -- Prefer the most specific known platform entry so variants inherit the
    -- correct real-world history rather than a generic description.
    local bestDescription
    local bestKeyLength = 0
    for _, entry in ipairs(WEAPON_LORE) do
        if (#entry[1] > bestKeyLength and string.find(haystack, entry[1], 1, true)) then
            bestDescription = entry[2]
            bestKeyLength = #entry[1]
        end
    end
    if (bestDescription) then return bestDescription end

    -- Every remaining pack entry receives a useful role-specific field note;
    -- never expose missing-origin/unknown placeholder text to the player.
    local slot = tonumber(swep.Slot)
    local name = tostring(swep.PrintName or className)
    if (slot == 0) then
        return name .. " — компактный короткоствольный образец, предназначенный для индивидуальной самообороны и ношения в качестве личного оружия."
    elseif (slot == 1) then
        return name .. " — компактное автоматическое оружие под пистолетный или малокалиберный патрон. Такой класс систем предназначен для мобильных подразделений и ближних дистанций."
    elseif (slot == 2) then
        return name .. " — индивидуальная винтовочная система для полевых условий. Конструкция этого класса рассчитана на применение винтовочного боеприпаса и универсальные боевые задачи."
    elseif (slot == 3) then
        return name .. " — тяжёлый образец вооружения поддержки. Подобные системы используют для поражения укреплённых целей, ведения длительного огня или применения специальных боеприпасов."
    end

    return name .. " — полевой инструмент или специальное снаряжение, используемое сталкерами для работы в условиях Зоны."
end

local function RegisterWeapon(className, swep)
    local shortName = string.gsub(className, "^tfa_anomaly_", "")
    local uniqueID = "slp_anomaly_weapon_" .. shortName
    local item = ix.item.Register(uniqueID, "base_weapons", false, nil, true)

    if (!item) then
        ErrorNoHalt("[SLP Arsenal] Failed to register weapon item: " .. className .. "\n")
        return false
    end

    item.name = swep.PrintName or shortName
    item.description = GetWeaponDescription(className, swep)
    item.useSound = "items/ammo_pickup.wav"

    -- Apply the named platform mass before the catalog audit runs. The weight
    -- catalog is included before this file by sh_schema.lua.
    local weightGrams, weightSource
    if (isfunction(A.GetWeaponWeight)) then
        weightGrams, weightSource = A.GetWeaponWeight(className, swep)
    end
    item.weightGrams = math.max(0, math.floor(tonumber(weightGrams) or 3500))
    item.weightSource = tostring(weightSource or "estimated_general_weapon")

    A.Weapons = A.Weapons or {}
    A.Weapons[className] = uniqueID
    return true
end

local weaponCount = 0
local weaponClasses = {}

for _, weaponInfo in ipairs(weapons.GetList()) do
    local className = weaponInfo.ClassName

    if (isstring(className) and string.StartWith(className, "tfa_anomaly_")) then
        weaponClasses[className] = true
    end
end

for className in pairs(weaponClasses) do
    local swep = weapons.GetStored(className)

    if (istable(swep) and isstring(swep.WorldModel)) then
        if (RegisterWeapon(className, swep)) then
            weaponCount = weaponCount + 1
        end
    else
        ErrorNoHalt("[SLP Arsenal] Missing TFA weapon definition/model: " .. className .. "\n")
    end
end

if (weaponCount != 160) then
    ErrorNoHalt("[SLP Arsenal] Expected 160 Anomaly weapons, registered " .. weaponCount .. ". Check the TFA pack and dependencies.\n")
else
    print("[SLP Arsenal] Registered " .. weaponCount .. " Anomaly weapon items.")
end

local AMMO = {
    {"anomaly_ammo_1143x23_fmj", "Патроны .45 ACP", "models/flaymi/anomaly/ammo/ammo_1143x23_fmj.mdl", 50, "ammo_1143x23_fmj"},
    {"anomaly_ammo_1143x23_hydro", "Патроны .45 ACP Hydra-shock", "models/flaymi/anomaly/ammo/ammo_1143x23_hydro.mdl", 50, "ammo_1143x23_hydro"},
    {"anomaly_ammo_127x55_ap", "Патроны 12,7x55 мм СЦ-130 ВПС", "models/flaymi/anomaly/ammo/ammo_127x55_ap.mdl", 10, "ammo_127x55_ap"},
    {"anomaly_ammo_127x55_fmj", "Патроны 12,7x55 мм СЦ-130", "models/flaymi/anomaly/ammo/ammo_127x55_fmj.mdl", 10, "ammo_127x55_fmj"},
    {"anomaly_ammo_12x70_buck", "Патроны 12x70 мм Дробь", "models/flaymi/anomaly/ammo/ammo_12x70_buck.mdl", 15, "ammo_12x70_buck"},
    {"anomaly_ammo_12x76_bull", "Патроны 12x76 мм «Bull»", "models/flaymi/anomaly/ammo/ammo_12x76_dart.mdl", 15, "ammo_12x76_bull"},
    {"anomaly_ammo_12x76_dart", "Патроны 12x76 мм Дротик", "models/flaymi/anomaly/ammo/ammo_12x76_dart.mdl", 15, "ammo_12x76_dart"},
    {"anomaly_ammo_12x76_zhekan", "Патроны 12x76 мм Жекан", "models/flaymi/anomaly/ammo/ammo_12x76_zhekan.mdl", 15, "ammo_12x76_zhekan"},
    {"anomaly_ammo_357_hp_mag", "Патроны .357 HP", "models/flaymi/anomaly/ammo/ammo_357_jhp.mdl", 50, "ammo_357_hp_mag"},
    {"anomaly_ammo_46x30_fmj", "Патроны 4.6x30 мм FMJ", "models/flaymi/anomaly/ammo/ammo_46x30_fmj.mdl", 50, "ammo_46x30_fmj"},
    {"anomaly_ammo_50_bmg", "Патроны .50 BMG", "models/flaymi/anomaly/ammo/ammo_50_bmg.mdl", 10, "ammo_50_bmg"},
    {"anomaly_ammo_545x39_ap", "Патроны 5,45x39 мм БП", "models/flaymi/anomaly/ammo/ammo_545x39_ap.mdl", 30, "ammo_545x39_ap"},
    {"anomaly_ammo_545x39_ep", "Патроны 5,45x39 мм ПП", "models/flaymi/anomaly/ammo/ammo_545x39_fmj.mdl", 30, "ammo_545x39_ep"},
    {"anomaly_ammo_545x39_fmj", "Патроны 5,45x39 мм ПС", "models/flaymi/anomaly/ammo/ammo_545x39_fmj.mdl", 30, "ammo_545x39_fmj"},
    {"anomaly_ammo_556x45_ap", "Патроны 5,56x45 мм EPR", "models/flaymi/anomaly/ammo/ammo_556x45_ap.mdl", 30, "ammo_556x45_ap"},
    {"anomaly_ammo_556x45_fmj", "Патроны 5,56x45 мм FMJ", "models/flaymi/anomaly/ammo/ammo_556x45_s190.mdl", 30, "ammo_556x45_fmj"},
    {"anomaly_ammo_556x45_ss190", "Патроны 5,56x45 мм EP", "models/flaymi/anomaly/ammo/ammo_556x45_s190.mdl", 30, "ammo_556x45_ss190"},
    {"anomaly_ammo_57x28_ss190", "Патроны 5.7х28 мм SS190", "models/flaymi/anomaly/ammo/ammo_57x28_s190.mdl", 50, "ammo_57x28_ss190"},
    {"anomaly_ammo_57x28_ss195", "Патроны 5.7x28 мм ЭП", "models/flaymi/anomaly/ammo/ammo_57x28_s195.mdl", 50, "ammo_57x28_ss195"},
    {"anomaly_ammo_762x25_p", "Патроны 7,62x25 мм П", "models/flaymi/anomaly/ammo/ammo_762x25_p.mdl", 50, "ammo_762x25_p"},
    {"anomaly_ammo_762x25_ps", "Патроны 7,62x25 мм Пст", "models/flaymi/anomaly/ammo/ammo_762x25_ps.mdl", 50, "ammo_762x25_ps"},
    {"anomaly_ammo_762x39_ap", "Патроны 7,62x39 мм M43", "models/flaymi/anomaly/ammo/ammo_762x39_ap.mdl", 30, "ammo_762x39_ap"},
    {"anomaly_ammo_762x39_fmj", "Патроны 7,62x39 мм FMJ", "models/flaymi/anomaly/ammo/ammo_762x39_fmj.mdl", 30, "ammo_762x39_fmj"},
    {"anomaly_ammo_762x51_ap", "Патроны 7,62x51 мм НАТО AP", "models/flaymi/anomaly/ammo/ammo_762x51_ap.mdl", 20, "ammo_762x51_ap"},
    {"anomaly_ammo_762x51_fmj", "Патроны 7,62x51 мм НАТО FMJ", "models/flaymi/anomaly/ammo/ammo_762x51_fmj.mdl", 20, "ammo_762x51_fmj"},
    {"anomaly_ammo_762x54_7h1", "Патроны 7,62x54 мм 7Н1", "models/flaymi/anomaly/ammo/ammo_762x54_7h1.mdl", 20, "ammo_762x54_7h1"},
    {"anomaly_ammo_762x54_7h14", "Патроны 7,62x54 мм 7Н14", "models/flaymi/anomaly/ammo/ammo_762x54_7h14.mdl", 20, "ammo_762x54_7h14"},
    {"anomaly_ammo_762x54_ap", "Патроны 7,62x54 мм ПП", "models/flaymi/anomaly/ammo/ammo_762x54_ap.mdl", 20, "ammo_762x54_ap"},
    {"anomaly_ammo_792x33_ap", "Патроны 7,92x57 мм ПС", "models/flaymi/anomaly/ammo/ammo_792x33_ap.mdl", 20, "ammo_792x33_ap"},
    {"anomaly_ammo_792x33_fmj", "Патроны 7,92x57 мм Mauser", "models/flaymi/anomaly/ammo/ammo_792x33_fmj.mdl", 20, "ammo_792x33_fmj"},
    {"anomaly_ammo_9x18_ap", "Патроны 9x18 мм РГ028", "models/flaymi/anomaly/ammo/ammo_9x18_fmj.mdl", 50, "ammo_9x18_ap"},
    {"anomaly_ammo_9x18_fmj", "Патроны 9x18 мм FMJ", "models/flaymi/anomaly/ammo/ammo_9x18_fmj.mdl", 50, "ammo_9x18_fmj"},
    {"anomaly_ammo_9x18_pmm", "Патроны 9x18 мм +P+", "models/flaymi/anomaly/ammo/ammo_9x18_pmm.mdl", 50, "ammo_9x18_pmm"},
    {"anomaly_ammo_9x19_ap", "Патроны 9x19 мм БП", "models/flaymi/anomaly/ammo/ammo_9x19_fmj.mdl", 50, "ammo_9x19_ap"},
    {"anomaly_ammo_9x19_fmj", "Патроны 9x19 мм FMJ", "models/flaymi/anomaly/ammo/ammo_9x19_fmj.mdl", 50, "ammo_9x19_fmj"},
    {"anomaly_ammo_9x19_pbp", "Патроны 9×19 мм ПБП (7Н31)", "models/flaymi/anomaly/ammo/ammo_9x19_pbp.mdl", 50, "ammo_9x19_pbp"},
    {"anomaly_ammo_9x39_ap", "Патроны 9x39 мм СП-6", "models/flaymi/anomaly/ammo/ammo_9x39_ap.mdl", 20, "ammo_9x39_ap"},
    {"anomaly_ammo_9x39_pab9", "Патроны 9×39 мм ПАБ-9", "models/flaymi/anomaly/ammo/ammo_9x39_pab9.mdl", 20, "ammo_9x39_pab9"},
    {"anomaly_ammo_gauss", "Аккумуляторы", "models/flaymi/anomaly/ammo/ammo_gauss.mdl", 8, "ammo_gauss"},
    {"anomaly_ammo_gauss_cardan", "Самодельные аккумуляторы", "models/flaymi/anomaly/ammo/ammo_gauss_custom.mdl", 6, "ammo_gauss"},
    {"anomaly_ammo_m209", "Граната М209", "models/flaymi/anomaly/ammo/ammo_m209.mdl", 1, "ammo_m209", "40-мм выстрел М209 для подствольного гранатомёта M203. В мире S.T.A.L.K.E.R. применяется на западных винтовках с подствольным гранатомётом и в интегрированной системе FT-200M. Это отдельный тип боеприпаса; снаряд снаряжён ударным взрывателем и предназначен для поражения целей осколочным действием."},
    {"anomaly_ammo_m433", "Граната M433 HEDP", "models/flaymi/anomaly/ammo/ammo_m209.mdl", 1, "ammo_m433", "M433 — американский 40×46 мм выстрел типа HEDP (осколочно-фугасный с кумулятивным действием), применяемый в подствольных гранатомётах. В проекте он выделен в самостоятельный боеприпас для подствольных модулей IWP и не взаимозаменяется с предметом М209."},
    {"anomaly_ammo_magnum_300", "Патроны .338 Lapua Magnum", "models/flaymi/anomaly/ammo/ammo_338_lapua.mdl", 10, "ammo_magnum_300"},
    {"anomaly_ammo_300wm", "Патроны .300 Winchester Magnum", "models/flaymi/anomaly/ammo/ammo_338_lapua.mdl", 10, "ammo_300wm", "Патрон .300 Winchester Magnum разработан компанией Winchester и представлен в 1963 году. Мощный винтовочный боеприпас используется в охотничьих и высокоточных системах; в нашем арсенале предназначен для WA 2000."},
    {"anomaly_ammo_44mag", "Патроны .44 Magnum", "models/flaymi/anomaly/ammo/ammo_357_jhp.mdl", 20, "ammo_44mag", ".44 Remington Magnum появился в 1950-х годах благодаря сотрудничеству энтузиаста Эльмера Кейта и компании Remington. Крупнокалиберный револьверный патрон получил широкое распространение в спортивной стрельбе и охоте; в IWP используется револьвером Raging Bull."},
    {"anomaly_ammo_50ae", "Патроны .50 Action Express", "models/flaymi/anomaly/ammo/ammo_50_bmg.mdl", 20, "ammo_50ae", ".50 Action Express разработан в конце 1980-х годов для мощных самозарядных пистолетов. Боеприпас получил известность благодаря платформе Desert Eagle; в IWP он совместим с Desert Eagle и Silver Hawk и не взаимозаменяем с .50 BMG."},
    {"anomaly_ammo_9x21", "Патроны 9×21 мм", "models/flaymi/anomaly/ammo/ammo_9x19_fmj.mdl", 50, "ammo_9x21", "9×21 мм IMI создан в Италии в конце 1980-х годов как самостоятельный пистолетный боеприпас. Несмотря на близкие размеры, он не является 9×19 мм и в арсенале IWP предназначен исключительно для SR-1MP и SR-2M."},
    {"anomaly_ammo_og-7b", "Выстрел ОГ-7В", "models/flaymi/anomaly/ammo/ammo_og_7b.mdl", 1, "ammo_og-7b"},
    {"anomaly_ammo_pkm_100", "Патроны 7,62x54 мм R", "models/flaymi/anomaly/ammo/ammo_pkm.mdl", 100, "ammo_pkm_100"},
    {"anomaly_ammo_vog-25", "Граната ВОГ-25", "models/flaymi/anomaly/ammo/ammo_vog_25.mdl", 1, "ammo_vog-25"}
}

local function RegisterAmmo(entry)
    local className, name, model, amount, ammoType, lore = unpack(entry)
    local shortName = string.gsub(className, "^anomaly_ammo_", "")
    shortName = string.gsub(shortName, "[^%w_]", "_")
    local uniqueID = "slp_anomaly_ammo_" .. shortName
    local item = ix.item.Register(uniqueID, nil, false, nil, true)

    if (!item) then
        ErrorNoHalt("[SLP Arsenal] Failed to register ammo item: " .. className .. "\n")
        return false
    end

    item.name = name
    item.model = model
    item.width = 1
    item.height = 1
    item.category = "Боеприпасы"
    item.noBusiness = true
    item.ammo = ammoType
    item.ammoAmount = amount
    -- Standard ammunition packages are always 100 g; launcher rounds use
    -- approximate individual projectile mass where a single round is packed.
    local SPECIAL_ROUND_MASS = {
        ammo_m209 = 230,
        ammo_m433 = 230,
        ["ammo_og-7b"] = 2000,
        ["ammo_vog-25"] = 278
    }
    item.weightGrams = SPECIAL_ROUND_MASS[ammoType] or 100

    local function BuildAmmoDescription(rounds)
        local intro = lore or ("Боеприпасы для оружия калибра " .. string.gsub(name, "^Патроны%s*", "") .. ".")
        return intro .. "\nВ упаковке: " .. tostring(rounds) .. " шт.\nМасса: " .. string.format("%.2f кг", item.weightGrams / 1000)
    end

    item.description = BuildAmmoDescription(amount)
    item.useSound = "items/ammo_pickup.wav"

    function item:GetDescription()
        local rounds = self:GetData("rounds", self.ammoAmount)
        local intro = lore or ("Боеприпасы для оружия калибра " .. string.gsub(self.name or "", "^Патроны%s*", "") .. ".")
        return intro .. "\nВ упаковке: " .. tostring(rounds) .. " шт.\nМасса: " .. string.format("%.2f кг", (tonumber(self.weightGrams) or 100) / 1000)
    end

    if (CLIENT) then
        function item.PaintOver(panel, itemTable, w, h)
            -- Helix invokes this as itemTable.PaintOver(panel, itemTable, w, h).
            -- This is a dot-style callback: there is no implicit self argument.
            local rounds = istable(itemTable) and tonumber(itemTable.ammoAmount) or 0

            if (istable(itemTable) and isfunction(itemTable.GetData)) then
                rounds = itemTable:GetData("rounds", rounds)
            end

            draw.SimpleText(
                tostring(rounds),
                "DermaDefault",
                w - 5, h - 5,
                color_white,
                TEXT_ALIGN_RIGHT,
                TEXT_ALIGN_BOTTOM,
                1,
                color_black
            )
        end
    end

    item.functions.Load = {
        name = "Зарядить",
        tip = "Загрузить боеприпасы в запас",
        icon = "icon16/add.png",
        OnRun = function(self)
            local client = self.player

            if (!IsValid(client) or !client:IsPlayer()) then
                return false
            end

            local rounds = math.max(0, math.floor(tonumber(self:GetData("rounds", self.ammoAmount)) or 0))

            if (rounds <= 0) then
                return false
            end

            client:GiveAmmo(rounds, self.ammo)
            client:EmitSound(self.useSound, 80)
            return true
        end,
        OnCanRun = function(self)
            return !IsValid(self.entity) and IsValid(self.player)
        end
    }

    A.Ammo = A.Ammo or {}
    A.Ammo[ammoType] = A.Ammo[ammoType] or uniqueID
    A.AmmoItems = A.AmmoItems or {}
    A.AmmoItems[className] = uniqueID
    return true
end

local ammoCount = 0

for _, entry in ipairs(AMMO) do
    if (RegisterAmmo(entry)) then
        ammoCount = ammoCount + 1
    end
end

if (ammoCount != 50) then
    ErrorNoHalt("[SLP Arsenal] Expected 50 Anomaly ammo items, registered " .. ammoCount .. ".\n")
else
    print("[SLP Arsenal] Registered " .. ammoCount .. " Anomaly ammunition items.")
end



-- Final first-stage audit: every Anomaly weapon and ammunition item must have
-- a positive mass before the catalog is considered complete.
local function AuditAnomalyItemWeights()
    local checked, missing = 0, {}

    for className, uniqueID in pairs(A.Weapons or {}) do
        local item = ix.item.list[uniqueID]
        checked = checked + 1

        if (!item or !tonumber(item.weightGrams) or tonumber(item.weightGrams) < 0) then
            missing[#missing + 1] = tostring(className)
        end
    end

    for className, uniqueID in pairs(A.AmmoItems or {}) do
        local item = ix.item.list[uniqueID]
        checked = checked + 1

        if (!item or !tonumber(item.weightGrams) or tonumber(item.weightGrams) < 0) then
            missing[#missing + 1] = tostring(className)
        end
    end

    if (#missing > 0) then
        ErrorNoHalt("[SLP Weight] Missing mass for " .. #missing .. " Anomaly items: " .. table.concat(missing, ", ") .. "\\n")
    else
        print("[SLP Weight] Mass audit passed: " .. checked .. " Anomaly weapon/ammo item definitions have non-negative weight (zero is valid for anomaly bolts).")
    end

    A.WeightAudit = {checked = checked, missing = missing}
    return #missing == 0
end

AuditAnomalyItemWeights()


-- Admin helper for placing a registered weapon/ammo item into the world.
-- Accepts an item uniqueID, SWEP class, or original ammo entity class.
if (SERVER and ix.command) then
    ix.command.Add("SLPAmmoBoxAudit", {
        description = "Показать вместимость всех коробок боеприпасов.",
        adminOnly = true,
        OnRun = function(self, client)
            local total, missing = 0, {}
            local capacities = {}
            for className, uniqueID in pairs(A.AmmoItems or {}) do
                local item = ix.item.list[uniqueID]
                if (!item) then
                    missing[#missing + 1] = tostring(className)
                else
                    total = total + 1
                    local amount = math.max(0, math.floor(tonumber(item.ammoAmount) or 0))
                    capacities[amount] = (capacities[amount] or 0) + 1
                    client:ChatPrint(uniqueID .. " — " .. amount .. " шт.")
                end
            end
            local summary = {}
            for amount, count in pairs(capacities) do
                summary[#summary + 1] = tostring(amount) .. " шт.: " .. tostring(count)
            end
            table.sort(summary)
            client:ChatPrint("[SLP Ammo Boxes] Проверено: " .. total .. "; отсутствует: " .. #missing)
            client:ChatPrint("[SLP Ammo Boxes] Вместимость: " .. table.concat(summary, " | "))
            if (#missing > 0) then client:ChatPrint("Не найдены: " .. table.concat(missing, ", ")) end
            return "Проверка вместимости боеприпасов завершена."
        end
    })

    ix.command.Add("SLPSpawnItem", {
        description = "Создать предмет арсенала на земле по его ID или классу.",
        adminOnly = true,
        arguments = {ix.type.string},
        OnRun = function(self, client, requestedID)
            local uniqueID = requestedID

            if (A.Weapons and A.Weapons[requestedID]) then
                uniqueID = A.Weapons[requestedID]
            elseif (A.AmmoItems and A.AmmoItems[requestedID]) then
                uniqueID = A.AmmoItems[requestedID]
            end

            if (!ix.item.list[uniqueID]) then
                return "Предмет не найден: " .. tostring(requestedID)
            end

            local trace = client:GetEyeTraceNoCursor()
            local position = trace.HitPos + trace.HitNormal * 12

            ix.item.Spawn(uniqueID, position, nil, Angle(0, client:EyeAngles().y, 0))
            return "Предмет создан: " .. uniqueID
        end
    })
end
