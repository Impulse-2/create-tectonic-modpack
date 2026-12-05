# Create + Tectonic 1.21.1

Сборка для Minecraft **1.21.1** на **NeoForge 21.1.268**.

- **Create** и около 30 дополнений: электричество, поезда, нефть (TFMG), летающие корабли (Aeronautics), пушки (Big Cannons), декор
- **Tectonic** (только на сервере): новый рельеф, высота мира до 400 блоков
- **Distant Horizons**: дальняя прорисовка
- **Rechiseled**: резьба по блокам
- **Serene Seasons** и **Tough As Nails**: смена сезонов, температура и жажда
- Оптимизация: Sodium, ImmediatelyFast, Entity Culling, ModernFix, FerriteCore и др.

Полный список в [MODS.md](MODS.md). Адрес сервера спрашивайте у админа.

## Установка

### Prism Launcher или Modrinth App (нужна лицензия)

Скачайте `Create-Tectonic-1.21.1.mrpack` и импортируйте его в лаунчер:
- **Prism Launcher**: «Добавить экземпляр» → «Импорт» → выбрать файл.
- **Modrinth App**: «+» → «Import from file».

NeoForge и моды установятся сами.

### TLauncher

1. **NeoForge 21.1.268.** Скачайте [установщик](https://maven.neoforged.net/releases/net/neoforged/neoforge/21.1.268/neoforge-21.1.268-installer.jar), запустите, выберите **Install client** и папку `%appdata%\.minecraft`. Перезапустите TLauncher, в списке версий появится `neoforge-21.1.268`.
2. **Моды**, один из двух способов:
   - **Скрипт:** скачайте репозиторий (Code → Download ZIP), распакуйте, запустите `install-mods.bat`. Скрипт скачает все моды с Modrinth в `%appdata%\.minecraft\mods` и проверит контрольные суммы. Старые моды он не удаляет, а переносит в папку `mods_backup_...`.
   - **Архив:** скачайте `Create-Tectonic-1.21.1-client-mods.zip` из [Releases](../../releases) и распакуйте его в `%appdata%\.minecraft`, чтобы `.jar` оказались в папке `mods`.
3. В настройках TLauncher выделите **6–8 ГБ** памяти и запускайте версию `neoforge-21.1.268`.

Если в TLauncher у версии своя папка (например `F:\Minecraft maps\versions\serv`), моды нужно класть в её `mods`, а скрипт запускать с этой папкой: `install-mods.bat -McDir "F:\Minecraft maps\versions\serv"`.

**Важно:** не добавляйте другие моды, набор модов должен совпадать с серверным.

## Рекомендуемые настройки

| Настройка | Значение |
|---|---|
| Прорисовка (обычная) | 8–10 чанков |
| Distant Horizons | 128 чанков, на мощном ПК до 256 |
| Качество DH | Medium, нагрузка на CPU «Low impact» |
| Память | 6–8 ГБ |
| Шейдеры | только с поддержкой DH (Complementary, Bliss) |

## Права

Моды принадлежат их авторам и распространяются по их лицензиям (см. [MODS.md](MODS.md)). Скачать каждый мод можно на его странице на Modrinth. Если вы автор мода и хотите, чтобы его убрали из архива, создайте issue.
