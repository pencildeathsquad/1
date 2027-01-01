-- SLP IWP Framework — dynamic Helix item registration for IWP SWEPs.
-- Loaded only after Sandstorm/IWP addon content has registered its weapon classes.
if (!ix or !ix.item or !ix.item.Register) then
    ErrorNoHalt("[SLP IWP] Helix item registry is unavailable.\n")
    return
end

Schema = Schema or {}
Schema.IWP = Schema.IWP or {}
local I = Schema.IWP

-- Fail closed if addon bases have not registered; legacy Anomaly stays active.
if (!weapons.GetStored("weapon_sand_base") or !weapons.GetStored("weapon_iwp_base")) then
    I.RegistryAudit = {registered = 0, missing = {"weapon_sand_base", "weapon_iwp_base"}, disabled = true}
    ErrorNoHalt("[SLP IWP] Sandstorm/IWP bases unavailable; new IWP items disabled.\n")
    return
end

I.Weapons = I.Weapons or {}
I.Categories = I.Categories or {
    firearm = "Оружие",
    melee = "Холодное оружие",
    medical = "Медицинские средства",
    device = "Снаряжение"
}

I.LocalizedCalibreNames = I.LocalizedCalibreNames or {
    ["1143x23"] = "11,43×23 мм (.45 ACP)",
    ["127x55"] = "12,7×55 мм",
    ["12x70"] = "12/70",
    ["12x76"] = "12/76",
    ["357"] = ".357 Magnum",
    ["46x30"] = "4,6×30 мм",
    ["50bmg"] = ".50 BMG",
    ["50ae"] = ".50 AE",
    ["545x39"] = "5,45×39 мм",
    ["556x45"] = "5,56×45 мм",
    ["57x28"] = "5,7×28 мм",
    ["762x25"] = "7,62×25 мм",
    ["762x39"] = "7,62×39 мм",
    ["762x51"] = "7,62×51 мм",
    ["762x54"] = "7,62×54 мм",
    ["762x54r"] = "7,62×54 мм R",
    ["792x57"] = "7,92×57 мм",
    ["9x18"] = "9×18 мм",
    ["9x19"] = "9×19 мм",
    ["9x39"] = "9×39 мм",
    ["9x21"] = "9×21 мм",
    ["44mag"] = ".44 Magnum",
    ["300wm"] = ".300 Winchester Magnum",
    ["338lapua"] = ".338 Lapua Magnum",
    ["45acp"] = "11,43×23 мм (.45 ACP)",
    ["gauss"] = "специализированный электромагнитный заряд Гаусса",
    ["40x46"] = "40×46 мм"
}

I.LocalizedCalibres = I.LocalizedCalibres or {
    weapon_iwp_aa12 = "12 калибр (длина патронника не задана)",
    weapon_iwp_b725 = "12 калибр (длина патронника не задана)",
    weapon_iwp_m1014 = "12 калибр (длина патронника не задана)",
    weapon_iwp_m320 = "40×46 мм (однозарядный выстрел)",
    weapon_iwp_m590 = "12 калибр (длина патронника не задана)",
    weapon_iwp_m870 = "12 калибр (длина патронника не задана)",
    weapon_iwp_mp133 = "12 калибр (длина патронника не задана)",
    weapon_iwp_mp153 = "12 калибр (длина патронника не задана)",
    weapon_iwp_mp43 = "12 калибр (длина патронника не задана)",
    weapon_iwp_mp43s = "12 калибр (длина патронника не задана)",
    weapon_iwp_mts255 = "12 калибр (длина патронника не задана)",
    weapon_iwp_protecta = "12 калибр (длина патронника не задана)",
    weapon_iwp_saiga12k = "12 калибр (длина патронника не задана)",
    weapon_iwp_saiga12m = "12 калибр (длина патронника не задана)",
    weapon_iwp_spas12 = "12 калибр (длина патронника не задана)",
    weapon_iwp_toz34 = "12 калибр (длина патронника не задана)",
    weapon_iwp_toz34h = "12 калибр (длина патронника не задана)",
    weapon_iwp_toz66 = "12 калибр (длина патронника не задана)",
    weapon_iwp_toz66s = "12 калибр (длина патронника не задана)",
    weapon_iwp_usas12 = "12 калибр (длина патронника не задана)"
}

I.WeaponLore = I.WeaponLore or {
    weapon_iwp_aa12 = "AA-12 — американский автоматический дробовик с высокой плотностью огня. В IWP используется подача Buckshot; точная длина патронника в SWEP не указана, поэтому совместимость с 12/70 и 12/76 пока не назначается.",
    weapon_iwp_ace22 = "IWI ACE 22 — израильская штурмовая винтовка семейства Galil ACE под патрон 5,56×45 мм. Компактная модификация платформы, рассчитанная на современную оптику и навесное оборудование.",
    weapon_iwp_ace31 = "IWI ACE 31 — компактная штурмовая винтовка семейства Galil ACE под патрон 7,62×39 мм. Сочетает современную эргономику платформы ACE с распространённым промежуточным патроном.",
    weapon_iwp_ak103 = "АК-103 — автомат семейства АК-100 под патрон 7,62×39 мм. Современная версия классической платформы Калашникова, рассчитанная на более тяжёлый промежуточный патрон.",
    weapon_iwp_ak105 = "АК-105 — укороченный автомат семейства АК-100 под патрон 5,45×39 мм. Компактная конфигурация для работы в ограниченном пространстве без перехода на пистолетный патрон.",
    weapon_iwp_ak12 = "АК-12 — современная модификация автомата Калашникова под патрон 5,45×39 мм. Платформа рассчитана на установку прицелов и дополнительного оборудования.",
    weapon_iwp_aks74n = "АКС-74Н — автомат с откидным металлическим прикладом под патрон 5,45×39 мм. Индекс «Н» обозначает исполнение с боковым креплением для оптических и ночных прицелов.",
    weapon_iwp_aks74un = "АКС-74УН — укороченная версия семейства АКС-74У под патрон 5,45×39 мм, оснащённая боковым креплением для прицельных устройств. Компактность достигается ценой более короткого ствола.",
    weapon_iwp_an94 = "АН-94 «Абакан» — российский автомат под патрон 5,45×39 мм. Отличительная особенность конструкции — режим двух выстрелов с высоким темпом в начальной фазе очереди.",
    weapon_iwp_gauss = "Гаусс-винтовка — экспериментальное электромагнитное оружие, созданное в условиях Зоны. Вместо обычного порохового патрона использует специализированные аккумуляторы; в проекте они учитываются как отдельные предметы боеприпасов.",
    weapon_iwp_gaussm = "Гаусс-винтовка M — модификация экспериментальной электромагнитной платформы Зоны. Сохраняет питание от специализированных аккумуляторов и баллистический профиль Гаусс-системы.",
    weapon_iwp_vss = "ВСС «Винторез» — специальная бесшумная снайперская винтовка под дозвуковой патрон 9×39 мм. Интегрированный глушитель и тяжёлый дозвуковой боеприпас рассчитаны на скрытное поражение целей.",
    weapon_iwp_vssm = "ВССМ — модернизированная конфигурация винтовки семейства «Винторез» под патрон 9×39 мм. Сохраняет интегрированный глушитель и специализированный дозвуковой боеприпас.",
    weapon_iwp_apb = "АПБ — бесшумный автоматический пистолет на базе Стечкина под патрон 9×18 мм. Комплектуется съёмным глушителем и складным плечевым упором для более устойчивой стрельбы.",
    weapon_iwp_ash12 = "АШ-12 — российская крупнокалиберная штурмовая винтовка компоновки булл-пап под специальный патрон 12,7×55 мм. Предназначена для задач, где требуется высокая энергия выстрела на коротких и средних дистанциях.",
    weapon_iwp_asval = "АС «Вал» — специальная бесшумная автоматическая винтовка под дозвуковой патрон 9×39 мм. Глушитель интегрирован в конструкцию оружия; система рассчитана на скрытное применение.",
    weapon_iwp_auga1 = "Steyr AUG A1 — австрийская винтовка компоновки булл-пап под патрон 5,56×45 мм. Отличается компактной компоновкой и интегрированным прицельным блоком в верхней части корпуса.",
    weapon_iwp_auga3 = "Steyr AUG A3 — развитие семейства AUG под патрон 5,56×45 мм с современной системой направляющих для установки прицелов и тактического оборудования.",
    weapon_iwp_awm = "AWM-F — высокоточная винтовка семейства Accuracy International Arctic Warfare Magnum под патрон .338 Lapua Magnum. Болтовая схема рассчитана на точную одиночную стрельбу на больших дистанциях.",
    weapon_iwp_b725 = "Browning B725 — двуствольное ружьё с вертикальным расположением стволов. В IWP оно использует два открытых патронника; длина патронника в SWEP не указана, поэтому 12/70 и 12/76 пока не смешиваются.",
    weapon_iwp_bizon = "ПП-19 «Бизон» — российский пистолет-пулемёт под патрон 9×18 мм. Характерная особенность конструкции — винтовой магазин большой ёмкости, размещённый под стволом.",
    weapon_iwp_cz75b = "CZ 75B — чешский самозарядный пистолет под патрон 9×19 мм. Стальная рамка и классическая курковая схема делают его полноразмерным служебным пистолетом.",
    weapon_iwp_deagle = "IMI Desert Eagle — крупнокалиберный самозарядный пистолет под .50 AE. Внутренний идентификатор GMod «357» не является его реальным калибром: для него требуется отдельная коробка .50 AE.",
    weapon_iwp_dvl10 = "ДВЛ-10 — российская высокоточная винтовка с продольно-скользящим затвором под патрон 7,62×51 мм. Платформа предназначена для точной одиночной стрельбы и работы на дистанции.",
    weapon_iwp_f2000 = "FN F2000 — бельгийская штурмовая винтовка компоновки булл-пап под патрон 5,56×45 мм. Конструкция использует переднее выбрасывание гильз, что позволяет сохранить двустороннюю эргономику.",
    weapon_iwp_f2000t = "FN F2000 Tactical — тактическая конфигурация бельгийской винтовки F2000 под патрон 5,56×45 мм. Отличается расширенными возможностями установки прицельного и вспомогательного оборудования.",
    weapon_iwp_fiveseven = "FN Five-seveN USG — бельгийский самозарядный пистолет под малокалиберный высокоскоростной патрон 5,7×28 мм. Разрабатывался как личное оружие под тот же патронный комплекс, что и P90.",
    weapon_iwp_fnx45 = "FN FNX-45 — полноразмерный самозарядный пистолет под патрон .45 ACP (11,43×23 мм). В IWP он использует отдельный профиль .45 ACP, а не внутренний идентификатор GMod.",
    weapon_iwp_fort12 = "Форт-12 — украинский самозарядный пистолет под патрон 9×18 мм. Разработан как служебная платформа для замены устаревших пистолетов семейства ПМ.",
    weapon_iwp_g28 = "HK G28 — немецкая винтовка марксмана на базе семейства HK417 под патрон 7,62×51 мм. Предназначена для точной поддержки отделения на увеличенной дистанции.",
    weapon_iwp_g36e = "HK G36E — экспортная конфигурация немецкой штурмовой винтовки G36 под патрон 5,56×45 мм. Отличается оптическим прицельным блоком и модульной полимерной конструкцией.",
    weapon_iwp_glock17 = "Glock 17 — австрийский самозарядный пистолет под патрон 9×19 мм с полимерной рамкой и ударниковым ударно-спусковым механизмом.",
    weapon_iwp_glock18c = "Glock 18C — вариант семейства Glock с возможностью автоматического огня под патрон 9×19 мм. Компенсаторные отверстия в затворе помогают контролировать подброс при стрельбе очередью.",
    weapon_iwp_groza = "ОЦ-14-4А «Гроза» — российская штурмовая система компоновки булл-пап под дозвуковой патрон 9×39 мм. Компактная компоновка и тяжёлый специальный патрон рассчитаны на применение в ограниченном пространстве.",
    weapon_iwp_hk416 = "HK416 A5 — немецкая штурмовая винтовка под патрон 5,56×45 мм, созданная на основе AR-платформы с газовым поршнем короткого хода. Версия A5 получила обновлённую эргономику и органы управления.",
    weapon_iwp_l85a2 = "Enfield L85A2 — британская штурмовая винтовка компоновки булл-пап под патрон 5,56×45 мм. Модернизация A2 повысила надёжность исходной системы SA80.",
    weapon_iwp_lr300 = "LR-300 — американская штурмовая винтовка на базе AR-15 под патрон 5,56×45 мм. Отличается переработанной газовой системой и компактной конфигурацией приклада.",
    weapon_iwp_m1014 = "Benelli M4 Super 90 — самозарядный тактический дробовик с трубчатым подствольным магазином. В SWEP используется 12-калиберная подача Buckshot; точная длина патронника не указана, поэтому 12/70 и 12/76 не назначаются.",
    weapon_iwp_m1911a1 = "Colt M1911A1 — классический американский самозарядный пистолет под патрон .45 ACP (11,43×23 мм) с односторонним действием ударно-спускового механизма.",
    weapon_iwp_m249 = "FN M249 SAW — лёгкий пулемёт под патрон 5,56×45 мм с ленточным питанием. В IWP сохранена штатная ленточная подача и крупная ёмкость, а не имитация обычного коробчатого магазина.",
    weapon_iwp_m320 = "HK M320 — отдельный однозарядный 40-мм гранатомёт под выстрел семейства 40×46 мм. В IWP используется собственный снарядный профиль M433; боеприпас хранится как отдельная граната, а не как патрон винтовочного магазина.",
    weapon_iwp_m45a1 = "Colt M45A1 — современная модификация семейства 1911 под патрон .45 ACP (11,43×23 мм), разработанная для военного применения и оснащённая современной эргономикой.",
    weapon_iwp_m4a1 = "M4A1 — американский карабин семейства AR-15 под патрон 5,56×45 мм. Газоотводная автоматика, модульная конструкция и компактная конфигурация сделали платформу распространённой среди военных и силовых подразделений.",
    weapon_iwp_m590 = "Mossberg 590 — помповый дробовик с трубчатым подствольным магазином. Перезаряжание выполняется движением цевья; точная длина патронника в SWEP не указана.",
    weapon_iwp_m700 = "Remington 700 — американская винтовка с продольно-скользящим затвором. Точная затворная схема и прочная конструкция сделали платформу основой множества охотничьих и снайперских вариантов.",
    weapon_iwp_m870 = "Remington 870 — помповый дробовик с трубчатым магазином под стволом. Простая механика и прочная конструкция обеспечили широкое применение в охоте, полиции и армии; длина патронника в SWEP не задана.",
    weapon_iwp_m9a1 = "Beretta M9A1 — модернизированный вариант семейства Beretta 92 под патрон 9×19 мм. Версия A1 получила планку для вспомогательного оборудования и изменения для интенсивной служебной эксплуатации.",
    weapon_iwp_mdr = "Desert Tech MDR — модульная винтовка компоновки булл-пап. В данной конфигурации IWP используется патрон 7,62×51 мм; короткая общая длина сочетается с полноразмерным винтовочным стволом.",
    weapon_iwp_mdrdrum = "Desert Tech MDR с барабанным магазином — вариант модульной винтовки MDR под патрон 7,62×51 мм. Увеличенная ёмкость магазина в SWEP составляет 50 патронов; это игровая конфигурация пака.",
    weapon_iwp_mg36 = "HK MG36 — вариант семейства G36, предназначенный для роли лёгкого оружия поддержки. Использует патрон 5,56×45 мм и увеличенный барабанный магазин на 100 патронов.",
    weapon_iwp_mosin = "Винтовка Мосина — российская магазинная винтовка с продольно-скользящим затвором под патрон 7,62×54 мм R. Классическая конструкция с ручным перезаряжанием сохраняет актуальность благодаря простоте и распространённости боеприпаса.",
    weapon_iwp_mp133 = "МР-133 — российский помповый дробовик с подствольным трубчатым магазином. Перезаряжание производится вручную цевьём; длина патронника в конфигурации SWEP не указана.",
    weapon_iwp_mp153 = "МР-153 — российский самозарядный дробовик с газоотводной автоматикой и трубчатым магазином. Система рассчитана на последовательную стрельбу без ручного передёргивания цевья; длина патронника в SWEP не задана.",
    weapon_iwp_mp43 = "МР-43 — двуствольное охотничье ружьё с горизонтальным расположением стволов. Два открытых патронника снаряжаются поштучно; точная длина патронника в SWEP не указана.",
    weapon_iwp_mp43s = "МР-43 с укороченными стволами — компактный вариант двуствольного ружья с горизонтальным расположением стволов. Использует два открытых патронника и поштучное снаряжение; длина патронника не задана.",
    weapon_iwp_mp5 = "HK MP5 — немецкий пистолет-пулемёт под патрон 9×19 мм с полусвободным затвором и роликовым замедлением. Система отличается мягкой работой автоматики и высокой управляемостью при стрельбе.",
    weapon_iwp_mp9 = "Brügger & Thomet MP9 — компактный швейцарский пистолет-пулемёт под патрон 9×19 мм. Оружие рассчитано на мобильные подразделения и может использоваться как личное оружие экипажа или средство ближней самообороны.",
    weapon_iwp_mts255 = "МЦ-255 — российский револьверный дробовик с вращающимся барабаном на пять патронов. Барабанная схема позволяет последовательно использовать несколько выстрелов; длина патронника в SWEP не указана.",
    weapon_iwp_ots33 = "ОЦ-33 «Пернач» — российский автоматический пистолет под патрон 9×18 мм. Конструкция развивает идеи АПС и допускает автоматический огонь; в конфигурации IWP магазин рассчитан на 27 патронов.",
    weapon_iwp_p220 = "SIG-Sauer P220 — полноразмерный самозарядный пистолет под патрон .45 ACP (11,43×23 мм). Классическая схема с коротким ходом ствола и проверенная эргономика сделали платформу известной служебным применением.",
    weapon_iwp_p220r = "SIG-Sauer P220R — вариант пистолета P220 под патрон .45 ACP с интегрированной направляющей для вспомогательного оборудования. В конфигурации IWP используется магазин на 10 патронов.",
    weapon_iwp_p90 = "FN P90 — бельгийский компактный пистолет-пулемёт под патрон 5,7×28 мм. Компоновка булл-пап и горизонтальный магазин над ствольной коробкой позволяют разместить до 50 патронов.",
    weapon_iwp_p99 = "Walther P99 — немецкий самозарядный пистолет с полимерной рамкой под патрон 9×19 мм. Эргономичная рукоять и ударниковый механизм рассчитаны на современное служебное применение.",
    weapon_iwp_pb = "ПБ — советский бесшумный пистолет под патрон 9×18 мм, созданный на базе конструкции ПМ. Интегрированный съёмный глушитель снижает звук выстрела, а компактная схема предназначена для скрытного применения.",
    weapon_iwp_pkm = "ПКМ — советский единый пулемёт под патрон 7,62×54 мм R с ленточным питанием. Газоотводная автоматика и сменный ствол рассчитаны на продолжительный огонь в роли оружия поддержки.",
    weapon_iwp_pkmvist = "ПКМ «Вист» — модифицированная конфигурация пулемёта ПКМ под патрон 7,62×54 мм R. Сохраняет ленточную подачу и назначение оружия поддержки; дополнительные особенности исполнения определяются моделью и настройками IWP.",
    weapon_iwp_pm = "Пистолет Макарова — советский самозарядный пистолет под патрон 9×18 мм. Простая конструкция, небольшое число деталей и удобство обслуживания сделали его одним из наиболее распространённых служебных пистолетов своего времени.",
    weapon_iwp_protecta = "Armsel Protecta — южноафриканский револьверный дробовик с вращающимся барабаном. Механизм позволяет последовательно использовать несколько патронов без трубчатого магазина; точная длина патронника в SWEP не указана.",
    weapon_iwp_ragingbull = "Taurus Raging Bull — крупный револьвер под мощный патрон .44 Magnum. Усиленная рамка и массивный барабан рассчитаны на высокую нагрузку при стрельбе крупнокалиберными боеприпасами.",
    weapon_iwp_rg6 = "РГ-6 — российский шестизарядный ручной револьверный гранатомёт. Вращающийся блок камор обеспечивает последовательную подачу выстрелов; гранаты должны учитываться отдельно от винтовочных патронов.",
    weapon_iwp_rgm40 = "РГМ-40 «Кастет» — российский однозарядный ручной гранатомёт калибра 40 мм. Переломная схема позволяет снаряжать оружие по одному выстрелу; боеприпас учитывается как отдельный гранатомётный предмет.",
    weapon_iwp_rpg7 = "РПГ-7 — советский многоразовый ручной противотанковый гранатомёт. Боеприпас устанавливается в направляющую перед выстрелом; в инвентаре проекта выстрел ОГ-7В хранится отдельным предметом, а не обычной коробкой патронов.",
    weapon_iwp_rpk = "РПК — советский ручной пулемёт под патрон 7,62×39 мм, созданный на базе автомата Калашникова. Удлинённый ствол, сошки и увеличенные магазины позволяют использовать его как оружие огневой поддержки отделения.",
    weapon_iwp_rpk16 = "РПК-16 — российский ручной пулемёт под патрон 5,45×39 мм с модульной конструкцией. Варианты питания и сменная конфигурация ствола позволяют адаптировать оружие под разные задачи поддержки.",
    weapon_iwp_rpk74 = "РПК-74 — советский ручной пулемёт под патрон 5,45×39 мм, разработанный на базе автомата АК-74. Отличается удлинённым стволом, сошками и увеличенным магазином для продолжительного огня.",
    weapon_iwp_rpk74p = "РПК-74(P) — вариант ручного пулемёта семейства РПК-74 под патрон 5,45×39 мм. В IWP используется отдельная конфигурация магазина на 60 патронов; обозначение и игровые параметры соответствуют конкретному SWEP.",
    weapon_iwp_rsh12 = "РШ-12 — российский крупнокалиберный револьвер под специальный патрон 12,7×55 мм. Оружие использует боеприпас семейства, разработанного для крупнокалиберных систем, и отличается массивной конструкцией.",
    weapon_iwp_sa58 = "DS Arms SA-58 — современная версия платформы FN FAL под патрон 7,62×51 мм НАТО. Газоотводная автоматика и мощный винтовочный патрон обеспечивают роль боевой винтовки для увеличенных дистанций.",
    weapon_iwp_saiga12k = "Сайга-12К — самозарядный гладкоствольный карабин на базе автомата Калашникова. Использует коробчатый магазин и газоотводную автоматику; длина патронника в SWEP не указана.",
    weapon_iwp_saiga12m = "Сайга-12М — самозарядный гладкоствольный карабин семейства «Сайга-12». В отличие от компактной версии, конфигурация рассчитана на более длинное исполнение; точная длина патронника в SWEP не задана.",
    weapon_iwp_scarh = "FN SCAR-H — модульная боевая винтовка под патрон 7,62×51 мм НАТО. Разработана для военных подразделений и сочетает регулируемую компоновку с возможностью установки прицелов и дополнительного оборудования.",
    weapon_iwp_sg550 = "SIG SG 550 Sniper — швейцарская винтовка семейства SG 550 под патрон 5,56×45 мм. Точная конфигурация ориентирована на прицельную стрельбу и оснащение оптическими приборами.",
    weapon_iwp_sg552 = "SIG SG 552 Commando — компактная штурмовая винтовка семейства SG 550 под патрон 5,56×45 мм. Укороченная конфигурация рассчитана на действия в ограниченном пространстве и мобильные подразделения.",
    weapon_iwp_silverhawk = "Silver Hawk — крупнокалиберный самозарядный пистолет под патрон .50 AE. Внутренние обозначения GMod не определяют реальный калибр: оружию требуется отдельная совместимость с .50 AE, а не с .50 BMG.",
    weapon_iwp_sks = "Молот ОП-СКС — самозарядная гражданская версия карабина СКС под патрон 7,62×39 мм. В отличие от штатного военного исполнения, конфигурация IWP использует съёмный магазин увеличенной ёмкости.",
    weapon_iwp_spas12 = "Franchi SPAS-12 — итальянский дробовик с возможностью помпового и самозарядного режимов работы. Конструкция создавалась для служебного применения; длина патронника в конфигурации SWEP не указана.",
    weapon_iwp_sr1mp = "СР-1МП «Гюрза» — российский самозарядный пистолет под высокоимпульсный патрон 9×21 мм. Разработан для поражения целей в индивидуальной защите; его боеприпас нельзя смешивать с обычным 9×19 мм.",
    weapon_iwp_sr2m = "СР-2МП «Вереск» — российский пистолет-пулемёт под патрон 9×21 мм. Компактная система предназначена для ближнего боя и использует специальный боеприпас повышенной мощности.",
    weapon_iwp_sr3m = "СР-3М «Вихрь» — компактный российский автомат под дозвуковой патрон 9×39 мм. Создан на базе системы АС «Вал» и рассчитан на скрытное применение в условиях ограниченного пространства.",
    weapon_iwp_storm = "ОЦ-14-1А «Гроза» Storm M1 — конфигурация семейства «Гроза» под патрон 7,62×39 мм. Компоновка булл-пап уменьшает общую длину оружия, сохраняя винтовочный патрон и возможности установки дополнительных модулей.",
    weapon_iwp_sv98 = "СВ-98 — российская магазинная снайперская винтовка с продольно-скользящим затвором под патрон 7,62×54 мм R. Предназначена для точной одиночной стрельбы и оснащается оптическими прицельными системами.",
    weapon_iwp_sv98m = "СВ-98М — модернизированная конфигурация российской снайперской винтовки СВ-98 под патрон 7,62×54 мм R. Сохраняет затворную схему и назначение высокоточного оружия для увеличенных дистанций.",
    weapon_iwp_svd = "СВД — советская самозарядная снайперская винтовка под патрон 7,62×54 мм R. Разработана как оружие меткого стрелка подразделения, обеспечивающее точную стрельбу на дистанциях за пределами возможностей обычного автомата.",
    weapon_iwp_svds = "СВД-С — вариант винтовки Драгунова с укороченным стволом и складным прикладом. Сохраняет патрон 7,62×54 мм R и предназначена для подразделений, которым важны компактность и возможность точной стрельбы.",
    weapon_iwp_svu = "СВУ — снайперская винтовка компоновки булл-пап на базе СВД под патрон 7,62×54 мм R. Перенос спускового механизма вперёд уменьшает общую длину оружия без отказа от винтовочного ствола.",
    weapon_iwp_svua = "СВУ-А — автоматический вариант винтовки СВУ под патрон 7,62×54 мм R. Помимо одиночного огня, конструкция допускает автоматический режим; увеличенная ёмкость магазина отражена в настройках IWP.",
    weapon_iwp_toz34 = "ТОЗ-34 — советское двуствольное охотничье ружьё с вертикальным расположением стволов. Два открытых патронника снаряжаются вручную; точная длина патронника в SWEP не указана.",
    weapon_iwp_toz34h = "ТОЗ-34 «Hunter» — охотничья конфигурация двуствольного ружья с вертикальным расположением стволов. Использует два открытых патронника и поштучное снаряжение; длина патронника не задана.",
    weapon_iwp_toz66 = "ТОЗ-66 — двуствольное охотничье ружьё с горизонтальным расположением стволов. Простая переломная схема обеспечивает два последовательных выстрела; точная длина патронника в SWEP не указана.",
    weapon_iwp_toz66s = "ТОЗ-66 с укороченными стволами — компактный вариант двуствольного ружья с горизонтальной компоновкой. Два открытых патронника снаряжаются поштучно; длина патронника в SWEP не задана.",
    weapon_iwp_tt33 = "ТТ-33 — советский самозарядный пистолет под патрон 7,62×25 мм ТТ. Мощный для своего класса патрон и простая конструкция сделали его широко распространённым военным пистолетом.",
    weapon_iwp_ump45 = "HK UMP-45 — немецкий пистолет-пулемёт под патрон .45 ACP (11,43×23 мм). Конструкция с полимерными элементами и свободным затвором рассчитана на служебное применение и ближний бой.",
    weapon_iwp_usas12 = "Daewoo USAS-12 — южнокорейский автоматический дробовик с газоотводной автоматикой и коробчатым магазином. В SWEP используется подача Buckshot; точная длина патронника не указана.",
    weapon_iwp_usp45 = "HK USP .45 Compact — компактный самозарядный пистолет под патрон .45 ACP (11,43×23 мм). Разработан как служебная платформа с высокой стойкостью к нагрузкам и удобством скрытого ношения.",
    weapon_iwp_vector = "KRISS Vector — пистолет-пулемёт под патрон .45 ACP с системой Super V, направляющей импульс отдачи вниз для снижения подброса ствола. Компактная компоновка и высокая скорострельность ориентированы на ближний бой.",
    weapon_iwp_vityaz = "ПП-19-01 «Витязь» — российский пистолет-пулемёт под патрон 9×19 мм. Создан на базе автомата Калашникова и рассчитан на использование распространённых пистолетных боеприпасов.",
    weapon_iwp_vpo101 = "ВПО-101 «Вепрь-Хантер» — российский самозарядный охотничий карабин под патрон 7,62×51 мм. Разработан на базе платформы семейства «Вепрь» и предназначен для точной стрельбы мощным винтовочным боеприпасом.",
    weapon_iwp_wa2000 = "Walther WA 2000 — немецкая полуавтоматическая снайперская винтовка необычной компоновки под патрон .300 Winchester Magnum. Разрабатывалась как высокоточная система для специальных подразделений; её калибр не следует путать с .338 Lapua Magnum.",
}

I.LocalizedNames = I.LocalizedNames or {
    weapon_iwp_bandage = "Бинт",
    weapon_iwp_bandage_army = "Армейский бинт",
    weapon_iwp_medkit = "Аптечка",
    weapon_iwp_medkit_army = "Армейская аптечка",
    weapon_iwp_medkit_science = "Научная аптечка",
    weapon_iwp_stimulator = "Стимулятор",
    weapon_iwp_antidote = "Антидот",
    weapon_iwp_antirad = "Антирад",
    weapon_iwp_biotik = "Анабиотик",
    weapon_iwp_coagulant = "Барвинок",
    weapon_iwp_hercules = "Геркулес",
    weapon_iwp_psyblock = "Пси-блок",
    weapon_iwp_radioprotector = "Радиопротектор",
    weapon_iwp_knife = "Нож «Барс А-2607»",
    weapon_iwp_knife_extreme = "MTech USA Xtreme",
    weapon_iwp_knife_km2000 = "KM2000",
    weapon_iwp_knife_m9 = "Нож M9",
    weapon_iwp_knife_ots04 = "Нож OTs-04",
    weapon_iwp_pda = "ПДА"
}

local EXCLUDED = {
    weapon_iwp_base = true,
    weapon_iwp_med_base = true,
    weapon_iwp_knife_base = true
}

local function GetInheritedField(swep, key)
    local current = swep
    for _ = 1, 12 do
        if (!istable(current)) then return nil end
        local value = current[key]
        if (value != nil) then return value end
        current = weapons.GetStored(current.Base or "")
    end
end

local function IsDerivedFrom(swep, baseName)
    local current = swep
    for _ = 1, 12 do
        if (!istable(current)) then return false end
        if (current.Base == baseName) then return true end
        current = weapons.GetStored(current.Base or "")
    end
    return false
end

local function GetKind(className, swep)
    if (className == "weapon_iwp_pda") then return "device" end
    if (IsDerivedFrom(swep, "weapon_iwp_med_base")) then return "medical" end
    if (IsDerivedFrom(swep, "weapon_iwp_knife_base")) then return "melee" end
    local primary = GetInheritedField(swep, "Primary") or {}
    if (primary.Ammo == "none" and (tonumber(primary.ClipSize) or 0) < 0) then
        return "melee"
    end
    return "firearm"
end

local function IsHeavyWeapon(className, swep)
    if (GetInheritedField(swep, "Launcher") or GetInheritedField(swep, "BeltLinkBones")) then
        return true
    end

    local lowered = string.lower(className or "")
    return string.find(lowered, "gauss", 1, true) != nil
        or string.find(lowered, "rpg", 1, true) != nil
        or string.find(lowered, "m249", 1, true) != nil
        or string.find(lowered, "pkm", 1, true) != nil
        or string.find(lowered, "mg36", 1, true) != nil
end

local function IsSidearm(swep)
    local slot = tonumber(GetInheritedField(swep, "Slot"))
    local holdType = string.lower(tostring(GetInheritedField(swep, "HoldType") or ""))
    return slot == 0 or holdType == "pistol" or holdType == "revolver"
end

local function GetMass(className, swep, kind)
    -- Conservative first-pass estimates. The named real-world mass catalogue
    -- will replace these broad classes after every SWEP has been audited.
    if (kind == "medical") then return 100, "estimated_medical" end
    if (kind == "device") then return 450, "estimated_pda" end
    if (kind == "melee") then
        if (string.find(className, "axe", 1, true) or string.find(className, "hatchet", 1, true)) then
            return 450, "estimated_hand_tool"
        end
        return 320, "estimated_knife"
    end

    if (IsSidearm(swep)) then return 900, "estimated_pistol" end

    local holdType = string.lower(tostring(GetInheritedField(swep, "HoldType") or ""))
    if (holdType == "smg" or holdType == "smg1") then
        return 2500, "estimated_smg"
    end

    if (IsHeavyWeapon(className, swep)) then
        return 6500, "estimated_heavy_weapon"
    end

    return 3600, "estimated_long_gun"
end

local function GetWeaponCategory(kind, className, swep)
    if (kind == "medical") then return "slp_iwp_medical" end
    if (kind == "device") then return "slp_iwp_device" end
    if (kind == "melee") then return "slp_iwp_melee" end

    if (IsSidearm(swep)) then return "slp_iwp_sidearm" end

    local holdType = string.lower(tostring(GetInheritedField(swep, "HoldType") or ""))
    if (holdType == "smg" or holdType == "smg1") then
        return "slp_iwp_smg"
    end

    if (IsHeavyWeapon(className, swep)) then return "slp_iwp_heavy" end
    return "slp_iwp_primary"
end

local function GetWidth(kind, className, swep)
    if (kind == "medical" or kind == "device" or kind == "melee") then return 1 end
    if (IsSidearm(swep)) then return 1 end

    local holdType = string.lower(tostring(GetInheritedField(swep, "HoldType") or ""))
    if (holdType == "smg" or holdType == "smg1") then return 2 end
    if (IsHeavyWeapon(className, swep)) then return 4 end
    return 3
end

local function GetDescription(className, swep, kind, mass)
    local name = I.LocalizedNames[className] or tostring(swep.PrintName or className)
    local massText = string.format("%.2f кг", mass / 1000)

    if (kind == "medical") then
        local primary = GetInheritedField(swep, "Primary") or {}
        local effect = swep.Effect or {}
        local charges = math.max(0, math.floor(tonumber(primary.ClipSize) or 1))
        local details = {
            "Запас: " .. charges .. (charges == 1 and " применение." or " применений."),
            "Один заряд расходуется при наступлении лечебного эффекта."
        }

        if (tonumber(effect.Heal) and tonumber(effect.HealTime)) then
            details[#details + 1] = "Восстанавливает " .. tostring(effect.Heal)
                .. " ед. здоровья за " .. string.format("%.1f", effect.HealTime) .. " сек."
        end

        if (effect.Protect) then
            local protectTime = tonumber(effect.ProtectTime) or 0
            local protectScale = tonumber(effect.ProtectScale) or 1
            local protectName = "указанного типа урона"
            if (effect.Protect == -1) then
                protectName = "всего входящего урона"
            elseif (effect.Protect == DMG_RADIATION) then
                protectName = "радиационного урона"
            elseif (bit.band(effect.Protect, bit.bor(DMG_POISON, DMG_NERVEGAS, DMG_ACID, DMG_PARALYZE))
                == effect.Protect) then
                protectName = "урона от яда, нервно-паралитического газа, кислоты и парализующих воздействий"
            elseif (bit.band(effect.Protect, bit.bor(DMG_SONIC, DMG_SHOCK, DMG_ENERGYBEAM, DMG_DISSOLVE))
                == effect.Protect) then
                protectName = "звукового, электрического, энергетического и растворяющего урона"
            end

            if (protectScale <= 0) then
                details[#details + 1] = "Полностью блокирует " .. protectName .. " на "
                    .. string.format("%.0f", protectTime) .. " сек."
            elseif (protectScale < 1) then
                details[#details + 1] = "Снижает " .. protectName .. " на "
                    .. string.format("%.0f", (1 - protectScale) * 100) .. "% на "
                    .. string.format("%.0f", protectTime) .. " сек."
            end
        end

        if (tonumber(effect.Melee) and tonumber(effect.MeleeTime)) then
            if (effect.Melee >= 2) then
                details[#details + 1] = "Удваивает урон холодного оружия на "
                    .. string.format("%.0f", effect.MeleeTime) .. " сек."
            else
                details[#details + 1] = "Множитель урона холодного оружия: x"
                    .. tostring(effect.Melee) .. " на " .. string.format("%.0f", effect.MeleeTime) .. " сек."
            end
        end

        if (tonumber(effect.Blackout) and effect.Blackout > 0) then
            details[#details + 1] = "Вызывает полное затемнение экрана на "
                .. string.format("%.1f", effect.Blackout) .. " сек."
        end

        if (tonumber(effect.Speed) and tonumber(effect.SpeedTime)) then
            local percent = math.floor((effect.Speed - 1) * 100 + 0.5)
            details[#details + 1] = (percent >= 0 and "Увеличивает" or "Снижает")
                .. " скорость передвижения на " .. math.abs(percent) .. "% на "
                .. string.format("%.0f", effect.SpeedTime) .. " сек."
        end

        if (tonumber(swep.UseTime)) then
            details[#details + 1] = "Время применения: " .. string.format("%.2f", swep.UseTime)
                .. " сек.; лечебный эффект начинается через "
                .. string.format("%.2f", tonumber(swep.EffectTime) or 0) .. " сек."
        end

        if (istable(swep.Exo) and tonumber(swep.Exo.UseTime) and swep.Exo.UseTime < (tonumber(swep.UseTime) or 0)) then
            details[#details + 1] = "С интерфейсом экзоскелета время применения сокращается до "
                .. string.format("%.2f", swep.Exo.UseTime) .. " сек."
        end

        return name .. " — расходуемое медицинское средство полевого применения.\n"
            .. table.concat(details, "\n") .. "\nМасса: " .. massText
    elseif (kind == "melee") then
        local lightDamage = tonumber(GetInheritedField(swep, "LightDamage")) or 0
        local heavyDamage = tonumber(GetInheritedField(swep, "HeavyDamage")) or 0
        local reach = tonumber(GetInheritedField(swep, "Reach")) or 0
        local lightTime = tonumber(GetInheritedField(swep, "LightHitTime")) or 0
        local heavyTime = tonumber(GetInheritedField(swep, "HeavyHitTime")) or 0

        return name .. " — клинковое оружие ближнего боя. Не использует патроны и не требует перезарядки.\n"
            .. "Лёгкая атака: " .. tostring(lightDamage) .. " ед. урона; тяжёлая атака: "
            .. tostring(heavyDamage) .. " ед. урона.\nДальность удара по конфигурации IWP: "
            .. tostring(reach) .. " единиц Source. Время попадания: лёгкая атака "
            .. string.format("%.2f", lightTime) .. " сек., тяжёлая — "
            .. string.format("%.2f", heavyTime) .. " сек.\n"
            .. "Значения урона и дальности — игровые параметры SWEP, а не физические характеристики клинка."
            .. "\nМасса: " .. massText
    elseif (kind == "device") then
        return "Персональный полевой информационный терминал сталкера. Корпус защищён от пыли, влаги и механических повреждений; устройство рассчитано на автономную работу вдали от населённых пунктов.\n"
            .. "Используется для обмена сообщениями, получения оперативных сводок, просмотра доступных сведений о Зоне и хранения личных записей. Доступ к отдельным каналам и данным зависит от возможностей сети и установленного оборудования.\n"
            .. "Масса: " .. massText
    end

    local calibre = GetInheritedField(swep, "Calibre")
    if (!isstring(calibre)) then
        local referenceID = GetInheritedField(swep, "AmmoReference")
        local reference = isstring(referenceID) and SandSwep and SandSwep.Attachments
            and SandSwep.Attachments[referenceID]
        calibre = istable(reference) and reference.Calibre
            or (I.WeaponInfo and I.WeaponInfo[className] and I.WeaponInfo[className].calibre)
            or "не указан в SWEP"
    end
    calibre = I.LocalizedCalibres[className] or I.LocalizedCalibreNames[string.lower(tostring(calibre))] or calibre

    local primary = GetInheritedField(swep, "Primary") or {}
    local ammo = tostring(primary.Ammo or "none")
    local clip = tonumber(primary.ClipSize) or 0
    local startingMags = tonumber(GetInheritedField(swep, "StartingMags"))
    local fireModes = GetInheritedField(swep, "FireModes") or {}
    local modeNames = {safe = "предохранитель", semi = "одиночный", auto = "автоматический", burst = "очередь"}
    local readableModes = {}
    for _, mode in ipairs(fireModes) do
        readableModes[#readableModes + 1] = modeNames[mode] or tostring(mode)
    end

    local special = {}
    if (GetInheritedField(swep, "BeltLinkBones")) then
        special[#special + 1] = "Питание: ленточное."
    elseif (GetInheritedField(swep, "OpenChambers")) then
        special[#special + 1] = "Конструкция: открывающиеся патронники / поштучное снаряжение."
    elseif (GetInheritedField(swep, "ChamberRound") == true) then
        special[#special + 1] = "Предусмотрен отдельный патрон в патроннике."
    end

    if (GetInheritedField(swep, "Launcher")) then
        special[#special + 1] = "Платформа: отдельный гранатомёт."
    end

    local capacity = clip > 0 and tostring(clip) or "неприменимо"
    local description = name .. " — огнестрельное оружие из комплекта IWP.\n"
        .. "Калибр по конфигурации SWEP: " .. tostring(calibre) .. ".\n"
        .. "Внутренний идентификатор боеприпаса GMod: " .. ammo .. ".\n"
        .. "Ёмкость по конфигурации: " .. capacity .. "."

    if (startingMags) then
        description = description .. "\nНачальный запас магазинов/подач SWEP: " .. startingMags .. "."
    end
    if (#readableModes > 0) then
        description = description .. "\nРежимы огня: " .. table.concat(readableModes, ", ") .. "."
    end
    if (#special > 0) then
        description = description .. "\n" .. table.concat(special, "\n")
    end

    local lore = I.WeaponLore[className]
    if (isstring(lore) and lore != "") then
        description = lore .. "\n\n" .. description
    end

    return description .. "\nМасса без боеприпасов: " .. massText
end


local function InstallGroundActions(item)
    -- Keep Helix's native take key present, but route world interaction through
    -- the explicit SLP menu so Take/Equip behave like the Anomaly arsenal.
    item.functions = item.functions or {}
    item.functions.take = {
        name = "take",
        OnCanRun = function(self) return false end
    }

    item.functions.SLP_1_Take = {
        name = "Взять",
        tip = "Поместить предмет в инвентарь",
        icon = "icon16/box.png",
        OnRun = function(self)
            local client = self.player
            local character = IsValid(client) and client:GetCharacter()
            if (!character) then return false end

            local success, err = self:Transfer(character:GetInventory():GetID(), nil, nil, client)
            if (!success) then
                client:NotifyLocalized(err or "unknownError")
                return false
            end

            client:EmitSound("npc/zombie/foot_slide" .. math.random(1, 3) .. ".wav", 75, math.random(90, 120), 1)
            return true
        end,
        OnCanRun = function(self)
            return IsValid(self.entity) and IsValid(self.player) and self.player:GetCharacter() != nil
        end
    }

    item.functions.SLP_2_Equip = {
        name = "Экипировать",
        tip = "Поместить предмет в активный слот",
        icon = "icon16/gun.png",
        OnRun = function(self)
            local client = self.player
            local character = IsValid(client) and client:GetCharacter()
            if (!character) then return false end

            local inventory = character:GetInventory()
            local itemID = self.id
            local success, err = self:Transfer(inventory:GetID(), nil, nil, client)
            if (!success) then
                client:NotifyLocalized(err or "unknownError")
                return false
            end

            timer.Simple(0, function()
                if (!IsValid(client) or !client:GetCharacter()) then return end
                local inventoryItem = ix.item.instances[itemID]
                if (!inventoryItem) then
                    client:Notify("Предмет перемещён в инвентарь, но экземпляр не найден для экипировки.")
                    return
                end

                if (hook.Run("CanPlayerEquipItem", client, inventoryItem) == false) then
                    client:Notify("Предмет помещён в инвентарь, но экипировка запрещена текущими правилами.")
                    return
                end

                inventoryItem:Equip(client)
                if (inventoryItem:GetData("equip", false) != true) then
                    client:Notify("Предмет помещён в инвентарь, но экипировать его не удалось.")
                end
            end)

            client:EmitSound("npc/zombie/foot_slide" .. math.random(1, 3) .. ".wav", 75, math.random(90, 120), 1)
            return true
        end,
        OnCanRun = function(self)
            return IsValid(self.entity) and IsValid(self.player) and self.player:GetCharacter() != nil
        end
    }
end

local function RegisterIWPWeapon(className, swep)
    local kind = GetKind(className, swep)
    local shortName = string.gsub(className, "^weapon_iwp_", "")
    local uniqueID = "slp_iwp_" .. shortName
    local item = ix.item.Register(uniqueID, nil, false, nil, true)

    if (!item) then
        ErrorNoHalt("[SLP IWP] Failed to register item: " .. className .. "\n")
        return false
    end

    local mass, massSource = GetMass(className, swep, kind)
    item.name = I.LocalizedNames[className] or swep.PrintName or shortName
    item.description = GetDescription(className, swep, kind, mass)
    item.model = GetInheritedField(swep, "WorldModel") or "models/weapons/w_pistol.mdl"
    item.class = className
    item.isWeapon = true
    item.isGrenade = false
    item.isIWP = true
    item.iwpKind = kind
    item.weaponCategory = GetWeaponCategory(kind, className, swep)
    item.width = GetWidth(kind, className, swep)
    item.height = 1
    item.category = I.Categories[kind] or I.Categories.firearm
    item.noBusiness = true
    item.weightGrams = mass
    item.weightSource = massSource
    item.useSound = "items/ammo_pickup.wav"

    -- IWP medical SWEPs remove themselves when their final charge is used.
    -- Bridge that native lifecycle back to the owning Helix item instance.
    if (kind == "medical" and !swep.SLP_MedicalLifecycle) then
        local originalOnRemove = GetInheritedField(swep, "OnRemove")
        swep.SLP_MedicalLifecycle = true
        swep.OnRemove = function(weapon)
            if (SERVER and istable(weapon.ixItem) and weapon.ixItem.isIWP
                and weapon.ixItem.iwpKind == "medical") then
                local medItem = weapon.ixItem
                local owner = weapon:GetOwner()
                local charges = math.max(0, math.floor(tonumber(weapon:Clip1()) or 0))
                local state = Schema.IWP and Schema.IWP.CaptureWeapon
                    and Schema.IWP.CaptureWeapon(weapon)

                if (charges > 0 and !state) then
                    state = {
                        version = Schema.IWP and Schema.IWP.STATE_VERSION or 1,
                        class = weapon:GetClass(),
                        clip1 = charges,
                        clip2 = 0,
                        mags = {},
                        pooled = false,
                        attachments = isfunction(weapon.GetAttData) and weapon:GetAttData() or "",
                        extra = {UseEnd = 0, EffectAt = 0}
                    }
                    ErrorNoHalt("[SLP IWP] Medical state fallback used for " .. weapon:GetClass() .. "\n")
                end

                weapon.ixItem = nil
                medItem:SetData("equip", nil)

                if (charges > 0 and state) then
                    medItem:SetData("iwpState", state)
                elseif (charges <= 0) then
                    local inventory = ix.item.inventories[medItem.invID]
                    if (inventory) then
                        inventory:Remove(medItem.id)
                    else
                        ErrorNoHalt("[SLP IWP] Depleted medical item has no inventory; removing orphan instance: "
                            .. tostring(medItem.uniqueID) .. "\n")
                        if (isfunction(medItem.Remove)) then medItem:Remove() end
                    end
                end

                if (IsValid(owner) and owner.carryWeapons) then
                    owner.carryWeapons[medItem.weaponCategory] = nil
                end
            end

            if (isfunction(originalOnRemove)) then
                originalOnRemove(weapon)
            end
        end
    end

    function item:GetDescription()
        return self.description
    end

    -- Item methods are bound here rather than inheriting base_weapons:
    -- the stock base serializes Clip1 only and would conflict with Sandstorm.
    function item:Equip(client, noSelect, noSound)
        return Schema.IWP.EquipItem(self, client or self.player, noSelect, noSound)
    end

    function item:Unequip(client, playSound)
        return Schema.IWP.UnequipItem(self, client or self.player, playSound)
    end

    function item:CanTransfer(oldInventory, newInventory)
        -- Equipped instances must pass through our serializer before transfer.
        return self:GetData("equip", false) != true
    end

    function item:OnLoadout()
        if (self:GetData("equip", false) and IsValid(self.player)) then
            self:Equip(self.player, true, true)
        end
    end

    function item:OnSave()
        if (SERVER and IsValid(self.player)) then
            local weapon = self.player:GetWeapon(self.class)
            if (IsValid(weapon) and weapon.ixItem == self) then
                local ok, err = Schema.IWP.SaveItemState(self, weapon)
                if (!ok) then
                    ErrorNoHalt("[SLP IWP] Save failed for " .. self.class .. ": " .. tostring(err) .. "\n")
                end
            end
        end
    end

    function item:OnRemoved()
        if (!SERVER) then return end
        local inventory = ix.item.inventories[self.invID]
        local owner = inventory and inventory.GetOwner and inventory:GetOwner()
        if (!IsValid(owner) or !owner:IsPlayer()) then return end
        local weapon = owner:GetWeapon(self.class)
        if (IsValid(weapon) and weapon.ixItem == self) then
            weapon.ixItem = nil
            owner:StripWeapon(self.class)
        end
        if (owner.carryWeapons) then owner.carryWeapons[self.weaponCategory] = nil end
    end

    item.functions.Equip = {
        name = "Экипировать",
        tip = "Надеть оружие или снаряжение",
        icon = "icon16/tick.png",
        OnRun = function(self)
            self:Equip(self.player)
            return false
        end,
        OnCanRun = function(self)
            return IsValid(self.player) and !IsValid(self.entity)
                and !self:GetData("equip", false)
        end
    }

    item.functions.EquipUn = {
        name = "Снять",
        tip = "Убрать оружие в инвентарь",
        icon = "icon16/cross.png",
        OnRun = function(self)
            self:Unequip(self.player, true)
            return false
        end,
        OnCanRun = function(self)
            local client = self.player
            if (!IsValid(client) or IsValid(self.entity) or !self:GetData("equip", false)) then
                return false
            end

            local weapon = client:GetWeapon(self.class)
            if (IsValid(weapon)) then
                if (isfunction(weapon.IsReloading) and weapon:IsReloading()) then return false end
                if (isfunction(weapon.GetReloadStage) and weapon:GetReloadStage() != 0) then return false end
                if (isfunction(weapon.IsGLReloading) and weapon:IsGLReloading()) then return false end
                if (isfunction(weapon.IsUsing) and weapon:IsUsing()) then return false end
                if (isfunction(weapon.GetSwingEnd) and weapon:GetSwingEnd() > CurTime()) then return false end
            end

            return true
        end
    }

    item.functions.drop = {
        name = "Выбросить",
        tip = "Оставить предмет на земле",
        icon = "icon16/world.png",
        OnRun = function(self)
            local client = self.player
            if (self:GetData("equip", false) and !self:Unequip(client, false)) then
                return false
            end
            local ok, err = self:Transfer(nil, nil, nil, client)
            if (!ok and isstring(err)) then client:NotifyLocalized(err) end
            return false
        end,
        OnCanRun = function(self)
            return IsValid(self.player) and !IsValid(self.entity)
        end
    }

    InstallGroundActions(item)

    if (CLIENT) then
        function item.PaintOver(panel, itemTable, w, h)
            if (istable(itemTable) and itemTable.GetData and itemTable:GetData("equip", false)) then
                surface.SetDrawColor(170, 190, 145, 210)
                surface.DrawOutlinedRect(2, 2, w - 4, h - 4, 2)
            end
        end

        function item:PopulateTooltip(tooltip)
            if (self:GetData("equip", false)) then
                local row = tooltip:GetRow("name")
                if (row) then row:SetBackgroundColor(Color(92, 112, 76)) end
            end
        end
    end

    I.Weapons[className] = uniqueID
    return true
end

function I.GetItemID(className)
    return I.Weapons[className]
end

local classes = {}
for _, entry in ipairs(weapons.GetList()) do
    local className = entry.ClassName
    if (isstring(className) and string.StartWith(className, "weapon_iwp_")
        and !EXCLUDED[className]) then
        classes[className] = true
    end
end

local registered, missing = 0, {}
for className in pairs(classes) do
    local swep = weapons.GetStored(className)
    if (istable(swep) and isstring(GetInheritedField(swep, "WorldModel"))) then
        if (RegisterIWPWeapon(className, swep)) then registered = registered + 1 end
    else
        missing[#missing + 1] = className
    end
end

table.sort(missing)
I.RegistryAudit = {registered = registered, missing = missing}

if (#missing > 0) then
    ErrorNoHalt("[SLP IWP] Classes without registered WorldModel: " .. table.concat(missing, ", ") .. "\n")
end

if (registered != 127) then
    ErrorNoHalt("[SLP IWP] Expected 127 playable classes (130 files minus 3 bases), registered " .. registered .. ". Review load order and missing classes.\n")
else
    print("[SLP IWP] Registry audit passed: 127 playable item definitions registered.")
end

if (SERVER and ix.command) then
    ix.command.Add("SLPIWPAudit", {
        description = "Проверить регистрацию предметов IWP и их базовые данные.",
        adminOnly = true,
        OnRun = function(self, client)
            local total, absent, badMass = 0, {}, {}
            local missingTake, missingEquip = {}, {}
            for className, uniqueID in pairs(I.Weapons) do
                if (string.StartWith(className, "weapon_iwp_")) then
                    total = total + 1
                    local item = ix.item.list[uniqueID]
                    if (!item) then
                        absent[#absent + 1] = className
                    else
                        if (!isnumber(item.weightGrams) or item.weightGrams < 0) then
                            badMass[#badMass + 1] = className
                        end
                        if (!item.functions or !item.functions.SLP_1_Take) then
                            missingTake[#missingTake + 1] = className
                        end
                        if (!item.functions or !item.functions.SLP_2_Equip) then
                            missingEquip[#missingEquip + 1] = className
                        end
                    end
                end
            end

            local missingAmmoLoad = {}
            for uniqueID in pairs(I.AmmoBoxByItem or {}) do
                local ammoItem = ix.item.list[uniqueID]
                if (!ammoItem or !ammoItem.functions or !ammoItem.functions.SLP_2_Load) then
                    missingAmmoLoad[#missingAmmoLoad + 1] = uniqueID
                end
            end

            local hookTable = hook.GetTable()
            local spawnHookOK = hookTable.PlayerSpawnedSWEP
                and hookTable.PlayerSpawnedSWEP.SLP_IWPConvertSpawnedSWEP != nil
            local giveHookOK = hookTable.PlayerGiveSWEP
                and hookTable.PlayerGiveSWEP.SLP_IWPConvertQMenuWeapon != nil

            table.sort(absent)
            table.sort(badMass)
            table.sort(missingTake)
            table.sort(missingEquip)
            table.sort(missingAmmoLoad)
            client:ChatPrint("[SLP IWP] Предметов: " .. total .. "; без item definition: " .. #absent
                .. "; без массы: " .. #badMass .. "; без наземного Take: " .. #missingTake
                .. "; без наземного Equip: " .. #missingEquip)
            client:ChatPrint("[SLP IWP] Ammo Load actions: " .. (#missingAmmoLoad == 0 and "OK" or ("отсутствуют " .. #missingAmmoLoad))
                .. "; PlayerSpawnedSWEP: " .. (spawnHookOK and "OK" or "НЕТ")
                .. "; PlayerGiveSWEP: " .. (giveHookOK and "OK" or "НЕТ"))
            if (#absent > 0) then client:ChatPrint("Не зарегистрированы: " .. table.concat(absent, ", ")) end
            if (#badMass > 0) then client:ChatPrint("Проблемы массы: " .. table.concat(badMass, ", ")) end
            if (#missingTake > 0) then client:ChatPrint("Без наземного Take: " .. table.concat(missingTake, ", ")) end
            if (#missingEquip > 0) then client:ChatPrint("Без наземного Equip: " .. table.concat(missingEquip, ", ")) end
            if (#missingAmmoLoad > 0) then client:ChatPrint("Коробки без Load: " .. table.concat(missingAmmoLoad, ", ")) end
            return "Проверка IWP завершена."
        end
    })

    ix.command.Add("SLPSpawnIWP", {
        description = "Создать предмет IWP на земле по его ID или классу.",
        adminOnly = true,
        arguments = {ix.type.string},
        OnRun = function(self, client, requested)
            local uniqueID = I.Weapons[requested] or requested
            if (!ix.item.list[uniqueID]) then return "Предмет IWP не найден: " .. tostring(requested) end
            local trace = client:GetEyeTraceNoCursor()
            ix.item.Spawn(uniqueID, trace.HitPos + trace.HitNormal * 12, nil, Angle(0, client:EyeAngles().y, 0))
            return "Предмет IWP создан: " .. uniqueID
        end
    })
end


-- Sandbox weapon spawns are converted into Helix item entities. A newly
-- created item has no saved state; EquipItem therefore initializes firearms empty.
if (SERVER) then
    local function ConvertSpawnedIWP(client, entity, uniqueID)
        if (!IsValid(entity) or !uniqueID) then return end
        local position = entity:GetPos()
        local angles = entity:GetAngles()

        ix.item.Spawn(uniqueID, position, function(item, itemEntity)
            if (IsValid(itemEntity)) then
                itemEntity:SetPos(position)
                itemEntity:SetAngles(angles)
                itemEntity:SetCreator(client)
            end
            if (IsValid(entity)) then entity:Remove() end
        end, angles)
    end

    hook.Add("PlayerSpawnedSWEP", "SLP_IWPConvertSpawnedSWEP", function(client, entity)
        if (!IsValid(entity)) then return end
        local uniqueID = I.Weapons and I.Weapons[entity:GetClass()]
        if (uniqueID) then ConvertSpawnedIWP(client, entity, uniqueID) end
    end)

    hook.Add("PlayerGiveSWEP", "SLP_IWPConvertQMenuWeapon", function(client, className)
        local uniqueID = I.Weapons and I.Weapons[className]
        if (!uniqueID or !IsValid(client)) then return end

        -- Do not mint a second item when the player already owns this SWEP
        -- through a legitimate equipped Helix item.
        if (client:HasWeapon(className)) then return false end

        local previousWeapon = client:GetActiveWeapon()
        local definition = weapons.GetStored(className)
        local ammoBuckets = {}

        local function SaveAmmoBucket(ammoName)
            if (!isstring(ammoName) or ammoName == "none") then return end
            local ammoID = game.GetAmmoID(ammoName)
            if (ammoID == nil or ammoID < 0 or ammoBuckets[ammoID] != nil) then return end
            ammoBuckets[ammoID] = client:GetAmmoCount(ammoID)
        end

        SaveAmmoBucket(definition and definition.Primary and definition.Primary.Ammo)
        SaveAmmoBucket(definition and definition.Secondary and definition.Secondary.Ammo)

        local trace = client:GetEyeTraceNoCursor()
        local position
        if (trace.Hit and !trace.HitSky) then
            position = trace.HitPos + trace.HitNormal * 24
        else
            position = client:GetPos() + client:GetForward() * 48 + Vector(0, 0, 12)
        end

        ix.item.Spawn(uniqueID, position, function(item, itemEntity)
            if (IsValid(itemEntity)) then
                itemEntity:SetPos(position)
                itemEntity:SetAngles(Angle(0, client:EyeAngles().y, 0))
                itemEntity:SetCreator(client)
            end
        end, Angle(0, client:EyeAngles().y, 0))

        timer.Simple(0, function()
            if (!IsValid(client) or !client:HasWeapon(className)) then return end
            client:StripWeapon(className)

            for ammoID, amount in pairs(ammoBuckets) do
                client:SetAmmo(amount, ammoID)
            end

            if (IsValid(previousWeapon) and client:HasWeapon(previousWeapon:GetClass())) then
                client:SelectWeapon(previousWeapon:GetClass())
            end
        end)
    end)
end
