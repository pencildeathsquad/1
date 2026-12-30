S.T.A.L.K.E.R. THE LOCAL PROJECT
MAIN MENU ARTWORK + MENU MUSIC FIX

Исправление главного меню:
- PNG и VMT фонового изображения и логотипа размещены в content/materials/stalker_local_project/.
- Это корректная структура контента для Source/Garry's Mod gamemode.
- Lua продолжает обращаться к материалам по именам:
  stalker_local_project/menu_phon
  stalker_local_project/menu_title
- Сервер объявляет PNG/VMT клиентам через resource.AddFile с путями из content/.

Музыка главного меню:
- Исходный menu.mp3 добавлен в content/sound/PDA/menu.mp3.
- Воспроизведение запускается при создании меню персонажа.
- Громкость установлена на 0.35.
- Трек зациклен.
- При удалении/закрытии меню аудиоканал останавливается.
- Если меню закроется до завершения загрузки MP3, загруженный канал сразу останавливается.

Проверено в репозитории:
- файлы меню находятся в content/materials;
- menu.mp3 находится в content/sound/PDA;
- Lua использует sound.PlayFile для меню и останавливает канал при удалении панели;
- resource.AddFile содержит новые пути контента.

Требуется проверить отображение и воспроизведение в Garry's Mod на клиенте.
