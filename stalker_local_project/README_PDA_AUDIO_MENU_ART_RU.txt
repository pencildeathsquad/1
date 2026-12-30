S.T.A.L.K.E.R. THE LOCAL PROJECT
PDA AUDIO + MAIN MENU ART UPDATE

Что изменено:
1. Входящие сообщения и объявления ПДА используют MP3 pda-soobschenie-stalker-63d369c.mp3.
   Файл подключён как sound/slp/pda_message.mp3.
2. Системные события ПДА используют отдельный MP3 pda_4LbLWWH.mp3
   (sound/slp/pda_event.mp3).
3. Нажатия кнопок ПДА используют button.mp3
   (sound/slp/pda_button.mp3).
4. Все три MP3 объявляются через resource.AddFile и воспроизводятся через sound.PlayFile.
5. Всплывающие панели входящих сообщений и событий отключены.
   Текстовые уведомления остаются в игровом чате и данные — в разделах ПДА.
6. Главное меню использует phon.png как полноэкранный фон с затемнением,
   а nadpis.png — как прозрачный логотип в левой колонке.
   Существующие кнопки и правая панель меню сохранены.

Новые ресурсы:
- materials/stalker_local_project/menu_phon.png
- materials/stalker_local_project/menu_title.png
- sound/slp/pda_button.mp3

Примечание:
Проверена структура файлов и привязки Lua-кода в репозитории.
Запуск Garry's Mod и проверка воспроизведения/отрисовки в игровом клиенте
в этой среде недоступны; необходима проверка в локальной сессии.
