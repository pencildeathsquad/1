# Переработка физического IWP PDA — SLP

## Архитектурное решение

Физический ПДА остаётся штатным SWEP из IWP и сохраняет базовый класс `weapon_sand_base`. Это важно: базовый класс предоставляет штатную механику прицеливания, AimProgress, анимации подъёма/опускания, позиционирование viewmodel и обработку жестов.

Меняется только интерфейс, который отображается на экране устройства:

- Удалены `DPropertySheet`, `spawnmenu.GetTools()`, `ToolPanel`, `CreateTools()`, `ShowOptions()` и генерация Sandbox tool pages.
- Вместо них в экран физического устройства встраивается существующий интерфейс схемы через `SLP_OpenPDA(pda, true)`.
- Физическая модель и render-target pipeline IWP сохранены.
- Стандартное Sandbox context menu блокируется, пока физический ПДА находится в руках.
- Mouse-to-SWEP CreateMove bridge удалён: элементы SLP должны получать обычные VGUI-события, а ПКМ остаётся штатным переключателем поднятия/опускания ПДА.
- Команда `/pda` при активном физическом ПДА переключает его штатное состояние Sandstorm через `SetAimState`; без физического ПДА открывает обычную оболочку SLP.
- При активном физическом ПДА не создаётся вторая отдельная оболочка.

## Файлы

- `NEWGUNPACK/lua/weapons/weapon_iwp_pda.lua` — физический SWEP и экран.
- `stalker_local_project/schema/cl_pda.lua` — общий интерфейс SLP.
- `stalker_local_project/schema/sv_pda.lua` — серверная команда и переключение физического ПДА.

## Установка

1. Закрыть Garry's Mod.
2. Обновить файл `NEWGUNPACK/lua/weapons/weapon_iwp_pda.lua` в активной папке аддона IWP/Sandstorm. Обычно это `garrysmod/addons/NEWGUNPACK/lua/weapons/weapon_iwp_pda.lua`.
3. Обновить папку схемы `garrysmod/gamemodes/stalker_local_project` из этой же ветки.
4. Убедиться, что старая копия `weapon_iwp_pda.lua` не лежит в другом аддоне с тем же SWEP class. Повторная регистрация класса другим аддоном может перезаписать нашу версию.
5. Запустить игру и в консоли клиента выполнить `slp_iwp_pda_diag`.

## Ожидаемый результат диагностики

- `Stored PrintName: ПДА`
- `Stored Base: weapon_sand_base`
- `SLP_OpenPDA: true`
- После поднятия устройства: `Embedded SLP panel: true`
- Sandbox context menu не должен открываться, пока ПДА активен.

Если `Stored PrintName` показывает `PDA` или `Embedded SLP panel` остаётся `false`, значит игра загрузила другую/старую копию SWEP либо схема SLP ещё не загрузилась.

## Ограничения проверки

Изменения проверены статически по исходникам GitHub. Запущенного клиента Garry's Mod в среде разработки нет, поэтому успешная работа в игровом runtime не заявляется. Финальная проверка требует запуска игры.
