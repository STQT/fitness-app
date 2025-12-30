# Fitness App 🏋️

Современное фитнес-приложение на Flutter с приветственными экранами (onboarding) и чистой архитектурой.

## ✨ Особенности

- 🎨 **Современный дизайн** - Красивый UI с анимациями
- 📱 **5 Onboarding экранов** - Интерактивное знакомство с приложением
- 🏗️ **Clean Architecture** - Масштабируемая архитектура
- 🎯 **SOLID Principles** - Чистый и поддерживаемый код
- 📐 **Responsive Design** - Адаптивно на всех устройствах
- ⚡ **Hot Reload** - Быстрая разработка

## 📱 Приветственные экраны

1. **Уведомления** - Push-уведомления о тренировках
2. **Личный кабинет** - Управление записями и абонементами
3. **Расписание** - Просмотр и запись на занятия
4. **Магазин** - Покупка абонементов и услуг
5. **Сертификаты** - Подарочные сертификаты

## 🚀 Быстрый старт

### Запустить на iPhone:
```bash
flutter run -d 00008030-001D05141E29802E
```

### Запустить на других платформах:
```bash
# Web
flutter run -d chrome

# macOS
flutter run -d macos

# Android
flutter run -d android
```

## 📋 Доступные платформы:
- ✅ **Web (Chrome)** - готов к использованию
- ✅ **macOS Desktop** - готов к использованию
- 🔧 **Android** - Android Studio установлен, требуется настройка → [Инструкция](QUICK_START_PLATFORMS.md)
- 🔧 **iOS** - требуется установка Xcode → [Инструкция](QUICK_START_PLATFORMS.md)

## 📚 Документация

### Для разработчиков:
- 🏗️ **[ARCHITECTURE.md](ARCHITECTURE.md)** - Архитектура и принципы разработки
- 👨‍💻 **[DEVELOPMENT_GUIDE.md](DEVELOPMENT_GUIDE.md)** - Руководство разработчика
- 📝 **[.flutter-commands.txt](.flutter-commands.txt)** - Шпаргалка команд

### Установка Flutter:
- 📘 **[SETUP.md](SETUP.md)** - Установка Flutter
- 📱 **[QUICK_START_PLATFORMS.md](QUICK_START_PLATFORMS.md)** - Настройка iOS/Android
- 🎯 **[START_HERE.md](START_HERE.md)** - С чего начать

## 🏗️ Архитектура проекта

```
lib/
├── core/                   # Ядро приложения
│   ├── constants/         # Цвета, стили, размеры
│   ├── theme/             # Material Theme
│   ├── utils/             # Утилиты (responsive и др.)
│   └── widgets/           # Переиспользуемые виджеты
│
├── features/              # Функциональность
│   ├── onboarding/       # Приветственные экраны
│   │   ├── data/         # Данные
│   │   ├── domain/       # Модели
│   │   └── presentation/ # UI (страницы, виджеты)
│   └── home/             # Главный экран
│
└── main.dart              # Точка входа
```

## 🎯 Применённые принципы

- ✅ **SOLID** - Single Responsibility, Open/Closed, Liskov Substitution, Interface Segregation, Dependency Inversion
- ✅ **DRY** - Don't Repeat Yourself (константы, переиспользуемые компоненты)
- ✅ **KISS** - Keep It Simple, Stupid
- ✅ **Clean Architecture** - Разделение на слои (data, domain, presentation)
- ✅ **Responsive Design** - Адаптивная верстка для всех экранов

## 🛠️ Полезные команды

```bash
# Разработка
flutter run                 # Запуск приложения
flutter pub get            # Установить зависимости
flutter analyze            # Анализ кода
flutter test               # Запустить тесты
flutter format .           # Форматировать код

# Сборка
flutter build apk          # Android APK
flutter build ios          # iOS
flutter build web          # Web
```

## 🔗 Полезные ссылки:

- [Flutter Documentation](https://docs.flutter.dev/)
- [Dart Documentation](https://dart.dev/guides)
- [Flutter Cookbook](https://docs.flutter.dev/cookbook)

## 🎨 Технологии

- **Flutter** 3.38.5
- **Dart** 3.10.4  
- **Material Design 3**
- **Clean Architecture**

## 📱 Поддержка платформ

- ✅ iOS 13+
- ✅ Android 5.0+
- ✅ Web (Chrome, Safari, Firefox)
- ✅ macOS 10.14+

## 🚀 Что дальше?

1. Изучите **[ARCHITECTURE.md](ARCHITECTURE.md)** для понимания структуры
2. Прочитайте **[DEVELOPMENT_GUIDE.md](DEVELOPMENT_GUIDE.md)** для разработки
3. Начните разработку новых фичей!

---

**Made with ❤️ using Flutter**
