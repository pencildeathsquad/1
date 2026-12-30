S.T.A.L.K.E.R. THE LOCAL PROJECT
PDA FINAL AUDIO / NAVIGATION / MENU MATERIAL FIX

ПДА:
- Открытие ПДА: pda_draw.ogg.
- Закрытие ПДА (клавиша корпуса, ESC или повторная команда открытия): pda_holster.ogg.
- Нажатия кнопок и действий интерфейса: pda_btn_press.ogg.
- Системные события / задания / выбросы: pda_quest.mp3.
- Входящие сообщения и объявления: pda_message.mp3.
- Убрана вкладка РАДИО.
- Вкладка СООБЩЕНИЯ расположена сразу после ОБЪЯВЛЕНИЯ.
- В чат добавлен источник [Единая сталкерская сеть] приглушённым оранжевым цветом перед меткой [Сообщение] или [Объявление].
- Все пользовательские кнопки ПДА вызывают общий проигрыватель pda_btn_press.ogg.
- Звуки загружаются через sound.PlayFile с путями внутри gamemodes/stalker_local_project.
- Сервер объявляет звуковые и графические ресурсы через resource.AddFile.

Главное меню:
- Для menu_phon.png и menu_title.png созданы VMT-материалы.
  Это исправляет причину, по которой PNG могли не отображаться как Source materials.
- В cl_total_ui.lua Material() теперь ссылается на VMT-материалы без расширения.
- VMT и PNG добавлены в ресурсную раздачу клиентам.

Файлы звуков находятся в:
stalker_local_project/sound/PDA/

Материалы меню:
stalker_local_project/materials/stalker_local_project/menu_phon.png
stalker_local_project/materials/stalker_local_project/menu_phon.vmt
stalker_local_project/materials/stalker_local_project/menu_title.png
stalker_local_project/materials/stalker_local_project/menu_title.vmt

Проверено по GitHub:
- все пять исходных аудиофайлов скопированы в папку gamemode;
- все пути проигрывания совпадают с путями ресурсов;
- вкладка РАДИО удалена, ОБЪЯВЛЕНИЯ и СООБЩЕНИЯ стоят рядом;
- изображения и VMT присутствуют, Material() использует новые VMT;
- уведомления ЕСС добавлены к обоим типам сообщений.

Требуется игровая проверка на клиенте Garry's Mod. Запуск GMod в этой среде недоступен.
