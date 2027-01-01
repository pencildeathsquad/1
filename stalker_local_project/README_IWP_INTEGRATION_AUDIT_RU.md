# Аудит IWP / Sandstorm — этап 0

Ветка исходников: `main` (папки `NEWGUNPACK`, `SANDSTORMBASELUA`, `HANDS`). Рабочая ветка Helix-проекта: `revamp/pda-foundation`.

## Состав Lua-классов

В каталоге `NEWGUNPACK/lua/weapons` обнаружено **130 файлов** с префиксом `weapon_iwp_`. Это число включает базовые классы, которые не должны регистрироваться как игровые предметы.

- Самостоятельные классы оружия/оборудования: **108** (список ниже; требует дальнейшей проверки каждого SWEP на предмет специальных устройств и гранатомётных вариантов).
- Ножи: **5** классов.
- Медицинские предметы: **13** классов.
- ПДА: **1** класс.
- Базовые классы: **3** файла.

### Оружие и прочее оборудование
- `weapon_iwp_aa12`
- `weapon_iwp_ace22`
- `weapon_iwp_ace31`
- `weapon_iwp_ak103`
- `weapon_iwp_ak105`
- `weapon_iwp_ak12`
- `weapon_iwp_aks74n`
- `weapon_iwp_aks74un`
- `weapon_iwp_an94`
- `weapon_iwp_apb`
- `weapon_iwp_ash12`
- `weapon_iwp_asval`
- `weapon_iwp_auga1`
- `weapon_iwp_auga3`
- `weapon_iwp_awm`
- `weapon_iwp_b725`
- `weapon_iwp_bizon`
- `weapon_iwp_cz75b`
- `weapon_iwp_deagle`
- `weapon_iwp_dvl10`
- `weapon_iwp_f2000`
- `weapon_iwp_f2000t`
- `weapon_iwp_fiveseven`
- `weapon_iwp_fnx45`
- `weapon_iwp_fort12`
- `weapon_iwp_g28`
- `weapon_iwp_g36e`
- `weapon_iwp_gauss`
- `weapon_iwp_gaussm`
- `weapon_iwp_glock17`
- `weapon_iwp_glock18c`
- `weapon_iwp_groza`
- `weapon_iwp_hk416`
- `weapon_iwp_l85a2`
- `weapon_iwp_lr300`
- `weapon_iwp_m1014`
- `weapon_iwp_m1911a1`
- `weapon_iwp_m249`
- `weapon_iwp_m320`
- `weapon_iwp_m45a1`
- `weapon_iwp_m4a1`
- `weapon_iwp_m590`
- `weapon_iwp_m700`
- `weapon_iwp_m870`
- `weapon_iwp_m9a1`
- `weapon_iwp_mdr`
- `weapon_iwp_mdrdrum`
- `weapon_iwp_mg36`
- `weapon_iwp_mosin`
- `weapon_iwp_mp133`
- `weapon_iwp_mp153`
- `weapon_iwp_mp43`
- `weapon_iwp_mp43s`
- `weapon_iwp_mp5`
- `weapon_iwp_mp9`
- `weapon_iwp_mts255`
- `weapon_iwp_ots33`
- `weapon_iwp_p220`
- `weapon_iwp_p220r`
- `weapon_iwp_p90`
- `weapon_iwp_p99`
- `weapon_iwp_pb`
- `weapon_iwp_pkm`
- `weapon_iwp_pkmvist`
- `weapon_iwp_pm`
- `weapon_iwp_protecta`
- `weapon_iwp_ragingbull`
- `weapon_iwp_rg6`
- `weapon_iwp_rgm40`
- `weapon_iwp_rpg7`
- `weapon_iwp_rpk`
- `weapon_iwp_rpk16`
- `weapon_iwp_rpk74`
- `weapon_iwp_rpk74p`
- `weapon_iwp_rsh12`
- `weapon_iwp_sa58`
- `weapon_iwp_saiga12k`
- `weapon_iwp_saiga12m`
- `weapon_iwp_scarh`
- `weapon_iwp_sg550`
- `weapon_iwp_sg552`
- `weapon_iwp_silverhawk`
- `weapon_iwp_sks`
- `weapon_iwp_spas12`
- `weapon_iwp_sr1mp`
- `weapon_iwp_sr2m`
- `weapon_iwp_sr3m`
- `weapon_iwp_storm`
- `weapon_iwp_sv98`
- `weapon_iwp_sv98m`
- `weapon_iwp_svd`
- `weapon_iwp_svds`
- `weapon_iwp_svu`
- `weapon_iwp_svua`
- `weapon_iwp_toz34`
- `weapon_iwp_toz34h`
- `weapon_iwp_toz66`
- `weapon_iwp_toz66s`
- `weapon_iwp_tt33`
- `weapon_iwp_ump45`
- `weapon_iwp_usas12`
- `weapon_iwp_usp45`
- `weapon_iwp_vector`
- `weapon_iwp_vityaz`
- `weapon_iwp_vpo101`
- `weapon_iwp_vss`
- `weapon_iwp_vssm`
- `weapon_iwp_wa2000`

### Ножи
- `weapon_iwp_knife`
- `weapon_iwp_knife_extreme`
- `weapon_iwp_knife_km2000`
- `weapon_iwp_knife_m9`
- `weapon_iwp_knife_ots04`

### Медицинские предметы
- `weapon_iwp_antidote`
- `weapon_iwp_antirad`
- `weapon_iwp_bandage`
- `weapon_iwp_bandage_army`
- `weapon_iwp_biotik`
- `weapon_iwp_coagulant`
- `weapon_iwp_hercules`
- `weapon_iwp_medkit`
- `weapon_iwp_medkit_army`
- `weapon_iwp_medkit_science`
- `weapon_iwp_psyblock`
- `weapon_iwp_radioprotector`
- `weapon_iwp_stimulator`

### ПДА
- `weapon_iwp_pda`

### Базовые классы (не игровые предметы)
- `weapon_iwp_base`
- `weapon_iwp_knife_base`
- `weapon_iwp_med_base`

## Технический реестр — первая выборка (14 SWEP)

| Класс | Название из SWEP | Calibre | GMod ammo | Магазин | Патронник | Стартовые магазины |
|---|---|---:|---|---:|---|---:|
| `weapon_iwp_aa12` | AA-12 | не задан | Buckshot | 20 | нет | 5 |
| `weapon_iwp_ace22` | Galil ACE 22 | 5.56×45 | AR2 | 35 | да | 6 |
| `weapon_iwp_ace31` | Galil ACE 31 | 7.62×39 | AR2 | 30 | да | 6 |
| `weapon_iwp_ak103` | AK-103 | 7.62×39 | AR2 | 30 | да | 6 |
| `weapon_iwp_ak105` | AK-105 Tactical | 5.45×39 | AR2 | 45 | да | 6 |
| `weapon_iwp_ak12` | AK-12 | 5.45×39 | AR2 | 45 | да | 6 |
| `weapon_iwp_aks74n` | AKS-74N | 5.45×39 | AR2 | 30 | да | 6 |
| `weapon_iwp_aks74un` | AKS-74UN | 5.45×39 | AR2 | 30 | да | 6 |
| `weapon_iwp_an94` | AN-94 | 5.45×39 | AR2 | 30 | да | 6 |
| `weapon_iwp_apb` | APB | 9×18 | Pistol | 20 | да | 5 |
| `weapon_iwp_gauss` | Gauss Rifle | gauss | SniperRound | 10 | нет | 5 |
| `weapon_iwp_gaussm` | Gauss Rifle M | gauss | SniperRound | 10 | нет | 5 |
| `weapon_iwp_vss` | VSS Vintorez | 9×39 | AR2 | 10 | да | 6 |
| `weapon_iwp_vssm` | VSSM | 9×39 | AR2 | 20 | да | 6 |

### Выводы из первой выборки

- Один GMod ammo identifier (`AR2`) используется для разных реальных калибров: 5.45×39, 5.56×45, 7.62×39 и 9×39. Следовательно, ключом Helix-боеприпаса должен быть калибр IWP и вариант пули, а не `Primary.Ammo`.
- У AA-12 поле `SWEP.Calibre` в классе не задано. Базовый тип — дробовой `Buckshot`, но слот боеприпаса допускает модификацию `iwp_ammo_slug`. Для него нужно явно определить калибр 12/70 и хранить buckshot/slug как разные варианты.
- Gauss и Gauss M имеют отдельный вымышленный калибр `gauss`; не связывать его с обычными боеприпасами.
- Ёмкости магазинов нельзя выводить из названия модели: например, AK-105 и AK-12 используют 45 патронов, а AKS-74N/UN и AN-94 — 30.
- Эта выборка — первичная проверка параметров, не полная проверка модификаций, поведения магазина и каждого обработчика.

## Архитектурные решения

1. Не заменять старый оружейный каталог до завершения испытаний нового пака.
2. Сохранить Sandstorm как источник истины для магазинов, патронника, запасных магазинов, стадийной перезарядки и модификаций.
3. Для каждого Helix-экземпляра хранить собственное состояние: класс, патронник, текущий магазин, запасные магазины с остатками, тип патрона, установленные модификации, состояние подствольного модуля и состояние/прочие переменные, влияющие на игровой предмет.
4. Не использовать один только `Clip1` или стандартный `GiveAmmo` как модель боеприпасов. Требуется адаптер по калибру и варианту боеприпаса IWP.
5. Установленные модификации сначала сохранять как состояние конкретного оружия. Отдельные предметы модификаций можно добавить позднее, если это потребуется дизайном инвентаря.
6. Медицинские SWEP, ножи и ПДА интегрировать отдельными обработчиками, не маскируя их под огнестрельное оружие.

## ПДА: целевая интеграция

Исходный `weapon_iwp_pda.lua` создаёт интерфейс через `spawnmenu.GetTools()`, `ToolPanel` и `ControlPanel`, то есть фактически отображает инструменты Sandbox на экране устройства. В Helix-проекте уже есть `SLP_OpenPDA()` в `schema/cl_pda.lua` и сетевой запрос открытия `SLP_PDA_Open` в `schema/sv_pda.lua`.

Целевое поведение:

- сохранить модель, анимации, экран, звуки и физическое поднятие/опускание IWP PDA;
- заменить содержимое экрана на наш интерфейс SLP PDA;
- при поднятии/наведении устройства открывать единый интерфейс SLP, не создавать второе окно;
- при опускании, смене оружия, смерти и закрытии корректно освобождать состояние интерфейса;
- команда `/pda` остаётся доступной и открывает тот же интерфейс;
- удалить зависимость PDA от Sandbox Q-меню и списка spawnmenu tools.

Важно: сначала проверить жизненный цикл текущего SLP PDA (открытие, закрытие, фокус, звук, сетевой вызов), затем внедрять мост. Нельзя просто вызывать `SLP_OpenPDA()` каждый тик из `Think`.

### Уточнение по встраиванию SLP PDA в экран IWP

Проверка текущего `schema/cl_pda.lua` показала, что `OpenPDA()` создаёт собственный полноразмерный `DFrame` с нашей физической оболочкой КПК. Поэтому прямой вызов `SLP_OpenPDA()` из SWEP не встроит интерфейс в стекло IWP: он откроет второе отдельное окно.

Правильная реализация — отделить содержимое SLP PDA от его текущей внешней оболочки:

- вынести создание навигации, страниц и данных в общий builder, который принимает родительскую панель и размеры viewport;
- оставить текущую оболочку и способ открытия через `/pda` как один presentation mode;
- добавить второй presentation mode для IWP: тот же builder размещается в панели экрана IWP и рисуется в существующий render target оружия;
- добавить явные методы открытия/закрытия и блокировку повторного открытия, чтобы `Think` не создавал интерфейс каждый кадр;
- синхронизировать ввод мыши с текущим экранным hitbox IWP и сохранить Escape/кнопку закрытия.

Так обе точки входа будут использовать один набор страниц, данных и сетевых сообщений, но разные оболочки отображения. Это и есть настоящее встраивание нашего ПДА в физическое устройство, а не имитация вызовом второго окна.

## Следующие проверки

- Снять точные параметры каждого самостоятельного SWEP: `Base`, `PrintName`, `Calibre`, `Primary.Ammo`, `ClipSize`, камера/патронник, магазинная система, `Clip2`, гранатомёт, тип перезарядки и список допустимых модификаций.
- Проверить специальные классы: экзоскелет, гранатомёты, револьверы, дробовики с поштучной зарядкой, оружие с альтернативным типом патрона.
- Сверить число реальных игровых видов оружия с описанием самого аддона: файлы базовых классов и служебные SWEP не равны числу оружейных позиций в меню.
- После завершения реестра начать с вертикального прототипа AK-103 и затем отдельно интегрировать PDA.

## Ограничения текущего аудита

Этот документ фиксирует дерево классов и архитектурный план. Он **не утверждает**, что все 130 файлов уже прошли построчную проверку или что код проверен в Garry's Mod. Технический реестр параметров будет заполняться по мере проверки каждого класса.


## Технический реестр — вторая выборка (14 SWEP)

| Класс | Название из SWEP | Calibre | GMod ammo | Магазин/зарядка | Патронник | Стартовый запас |
|---|---|---:|---|---:|---|---:|
| `weapon_iwp_ash12` | ASh-12 | 12.7×55 | AR2 | 20 | да | 6 магазинов |
| `weapon_iwp_asval` | АС «Вал» | 9×39 | AR2 | 20 | да | 6 магазинов |
| `weapon_iwp_auga1` | Steyr AUG A1 | 5.56×45 | AR2 | 30 | да | 6 магазинов |
| `weapon_iwp_auga3` | Steyr AUG A3 | 5.56×45 | AR2 | 42 | да | 6 магазинов |
| `weapon_iwp_awm` | AWM-F | .338 Lapua Magnum | SniperRound | 5 | да | 5 магазинов |
| `weapon_iwp_b725` | Browning B725 | 12/70 (определить явно) | Buckshot | 2 | нет | 10 комплектов |
| `weapon_iwp_bizon` | ПП-19 «Бизон» | 9×18 | Pistol | 64 | да | 6 магазинов |
| `weapon_iwp_cz75b` | CZ 75B | 9×19 | Pistol | 16 | да | 5 магазинов |
| `weapon_iwp_deagle` | IMI Desert Eagle | .50 AE | 357 | 7 | да | 5 магазинов |
| `weapon_iwp_dvl10` | ДВЛ-10 | 7.62×51 | AR2 | 10 | да | 5 магазинов |
| `weapon_iwp_f2000` | FN F2000 | 5.56×45 | AR2 | 30 | да | 6 магазинов |
| `weapon_iwp_f2000t` | FN F2000 Tactical | 5.56×45 | AR2 | 40 | да | 6 магазинов |
| `weapon_iwp_fiveseven` | FN Five-seveN USG | 5.7×28 | Pistol | 20 | да | 5 магазинов |
| `weapon_iwp_fnx45` | FN FNX-45 | .45 ACP | Pistol | 15 | да | 5 магазинов |

### Особые случаи второй выборки

- **Browning B725** — двуствольное ружьё с ёмкостью 2. Нельзя обращаться с ним как с обычным коробчатым магазином: нужно проверить внутреннюю модель Sandstorm для поштучного заряжания и извлечения гильз/патронов.
- **FN F2000 / F2000 Tactical** — у обоих есть отдельный слот подствольного гранатомёта (`iwp_f2000_gl` / `iwp_f2000t_gl`). Основные патроны и боеприпас подствольного модуля должны храниться раздельно; наличие слота ещё не означает, что в базовом SWEP уже есть активный Clip2.
- **ASh-12** использует необычный калибр 12.7×55, хотя GMod ammo identifier — `AR2`. Он должен быть отдельной позицией боеприпасов, не смешиваться с 7.62×51 или другими AR2.
- **Desert Eagle** использует GMod тип `357`, но его реальный калибр — .50 AE. Нельзя связывать его с обычным .357 Magnum только по идентификатору GMod.
- **B725** не задаёт `SWEP.Calibre` в самом классе. До создания боеприпасов нужно проверить его ammo/attachment конфигурацию и закрепить 12/70 как явное правило интеграции.
- Для всех 14 классов выше базовый класс — `weapon_iwp_base`; значения магазина и стартового запаса прочитаны из конкретных SWEP, а не рассчитаны по названию оружия.

