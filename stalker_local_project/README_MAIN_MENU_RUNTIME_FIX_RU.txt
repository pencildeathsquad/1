S.T.A.L.K.E.R. THE LOCAL PROJECT
MAIN MENU RUNTIME FIX — BUTTONS, ARTWORK, MUSIC CLEANUP

Исправления:
1. Удалён menu:CallOnRemove(), отсутствующий у объекта меню Helix в этой реализации.
   Остановка фоновой музыки привязана к screen.OnRemove. BuildEntryScreen больше не прерывается до создания кнопок.
2. Изображения загружаются напрямую как PNG-материалы:
   Material("stalker_local_project/menu_phon.png", "smooth")
   Material("stalker_local_project/menu_title.png", "smooth")
   Для PNG-импорта Garry's Mod создаёт материал на лету; VMT для этих двух PNG не нужен.
3. Музыка продолжает запускаться при создании меню, зацикливаться и останавливаться при удалении экранной панели.

Ресурсы:
content/materials/stalker_local_project/menu_phon.png
content/materials/stalker_local_project/menu_title.png
content/sound/PDA/menu.mp3

Проверка кода:
- CallOnRemove отсутствует.
- screen.OnRemove останавливает аудиоканал.
- Material() получает пути PNG с расширением.
- Сервер объявляет PNG и MP3 для раздачи клиентам.

Проверить в Garry's Mod: кнопки, фон/логотип и остановку музыки после закрытия меню.
