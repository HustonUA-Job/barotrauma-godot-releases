<p align="center">
  <img src="docs/banner.jpg" alt="Barotrauma Alpha: неофіційний порт Barotrauma на Godot 4" width="100%">
</p>

<p align="center">
  <a href="https://github.com/HustonUA-Job/barotrauma-godot-releases/releases/latest"><img alt="Остання версія" src="https://img.shields.io/github/v/release/HustonUA-Job/barotrauma-godot-releases?label=%D0%B2%D0%B5%D1%80%D1%81%D1%96%D1%8F&color=2ea37a&style=for-the-badge"></a>
  <a href="https://github.com/HustonUA-Job/barotrauma-godot-releases/releases"><img alt="Завантаження" src="https://img.shields.io/github/downloads/HustonUA-Job/barotrauma-godot-releases/total?label=%D0%B7%D0%B0%D0%B2%D0%B0%D0%BD%D1%82%D0%B0%D0%B6%D0%B5%D0%BD%D1%8C&color=1f6f5c&style=for-the-badge"></a>
  <img alt="Barotrauma 1.15.38.1" src="https://img.shields.io/badge/Barotrauma-1.15.38.1-3a7d8c?style=for-the-badge">
  <img alt="Godot 4.7" src="https://img.shields.io/badge/Godot-4.7_.NET-478cbf?style=for-the-badge&logo=godotengine&logoColor=white">
  <img alt="Windows" src="https://img.shields.io/badge/Windows-x64-0078d4?style=for-the-badge&logo=windows&logoColor=white">
</p>

<p align="center">
  <b>Та сама Barotrauma: ваші сейви, моди, Workshop і ванільні сервери, але на рушії Godot, з Vulkan і на всіх ядрах процесора.</b><br>
  <sub>Неофіційна фанатська модифікація. Не пов'язана з FakeFish, Undertow Games чи Daedalic. Лише для власників гри в Steam.</sub>
</p>

---

## 🚀 Встановлення: один рядок у Steam

1. **Steam → Бібліотека → Barotrauma →** правий клік → **Властивості → Загальні → Параметри запуску**.
2. Вставте рядок повністю:

```
powershell -nop -ep bypass -c "iex(irm 'https://raw.githubusercontent.com/HustonUA-Job/barotrauma-godot-releases/main/launch.ps1')" # %command%
```

3. Натисніть **«Грати»**. Готово.

Першого разу порт завантажиться сам у `%LOCALAPPDATA%\BarotraumaGodot`. Нові версії теж ставляться самі, а без інтернету
запускається вже встановлена. **Щоб повернутися до звичайної гри, очистіть параметри запуску.**

> [!TIP]
> Перед першим запуском зробіть копію `config_player.xml` з теки гри: порт користується тими самими налаштуваннями, сейвами й модами.

<details>
<summary><b>Встановити вручну, без завантажувача</b></summary>

1. Завантажте `BarotraumaGodot.zip` з [останнього релізу](https://github.com/HustonUA-Job/barotrauma-godot-releases/releases/latest).
2. Розпакуйте в будь-яку теку, **але не в теку гри**, наприклад `D:\BarotraumaGodot`.
3. У параметрах запуску Steam:
   ```
   "D:\BarotraumaGodot\BarotraumaGodot.exe" -- %command%
   ```
</details>

## 📸 Скріншоти

<p align="center">
  <img src="docs/gameplay-1.jpg" width="49%" alt="Підлодка біля аванпоста, з оверлеєм продуктивності порту">
  <img src="docs/gameplay-2.jpg" width="49%" alt="Екіпаж на борту, з оверлеєм продуктивності порту">
</p>
<p align="center">
  <img src="docs/loading.jpg" width="70%" alt="Екран завантаження кампанії">
</p>
<p align="center"><sub>На скріншотах увімкнено оверлей продуктивності порту: таймінги гри, фізики, світла й завантаження кожного ядра.</sub></p>

## ✨ Що всередині

| | |
|---|---|
| 🎮 **Гра без змін** | Код Barotrauma компілюється з офіційних вихідників без правок. Замінено лише «двигун»: MonoGame → Godot 4 (Vulkan). |
| 🌐 **Ванільний мультиплеєр** | Підключення до звичайних серверів, запрошення друзів у Steam, Workshop. Версія гри має збігатися (зараз 1.15.38.1). |
| 🧵 **Усі ядра процесора** | Датчики, логіка, вентиляція, реле, батареї та ін. оновлюються паралельно; статус-ефекти перевіряються наперед на всіх ядрах; тіні ламп рахуються паралельно; багатоядерне прибирання пам'яті. |
| 🧩 **Моди** | Звичайні XML-моди, C#-плагіни, LuaCs і DLC. Окремо виправлено скасування ефектів через `<LuaHook>`, від якого залежать, наприклад, Real Sonar. |
| 💬 **Статус у Discord** | Локація, глибина, місія, професія й стан екіпажу, а друзі можуть приєднатися кнопкою «Join». |
| ⚙️ **Налаштування порту в меню** | *Налаштування → Ігровий процес → «Порт на Godot»*: паралельні предмети, фізика, LOD, ліміт FPS у фоні. |
| 📈 **Інструменти** | Оверлей продуктивності, звіт «хто гальмує» по модах і предметах (**Ctrl+Shift+F10**), розширена консоль F3 з пошуком і фільтрами. |

## ❓ Питання

<details>
<summary><b>Це безпечно? Що робить цей рядок?</b></summary>

Він запускає [`launch.ps1`](launch.ps1) з цього репозиторію: скрипт завантажує архів з [релізів](https://github.com/HustonUA-Job/barotrauma-godot-releases/releases)
у `%LOCALAPPDATA%\BarotraumaGodot` і запускає `BarotraumaGodot.exe`, передаючи йому шлях до гри, який підставляє Steam.
Скрипт короткий, його можна прочитати перед запуском. Тека гри не змінюється.
</details>

<details>
<summary><b>Чи треба встановлювати .NET або Godot?</b></summary>

Ні, усе потрібне вже є в архіві.
</details>

<details>
<summary><b>Не можу підключитися до сервера</b></summary>

Порт має збігатися з версією гри в Steam (зараз **1.15.38.1**). Коли гра оновлюється, зачекайте на нову версію порту: вона встановиться сама.
</details>

<details>
<summary><b>Гра не запускається або вилітає</b></summary>

Потрібна відеокарта з підтримкою Vulkan. Журнал лежить у `%APPDATA%\Godot\app_userdata\Barotrauma\logs\`: надішліть його розробнику.
</details>

<details>
<summary><b>Як повернути звичайну гру?</b></summary>

Очистіть параметри запуску в Steam. Щоб видалити порт повністю, видаліть теку `%LOCALAPPDATA%\BarotraumaGodot`.
</details>

## ⚖️ Правове

Barotrauma © FakeFish Ltd. та Undertow Games, видавець Daedalic Entertainment. Це **неофіційна некомерційна модифікація**
відповідно до EULA гри: ассетів гри в архіві немає, вони читаються з вашої власної копії, придбаної в Steam.

Іконка порту містить логотип Godot від Andrea Calabró, ліцензія [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
Рушій [Godot Engine](https://godotengine.org) поширюється за ліцензією MIT.
