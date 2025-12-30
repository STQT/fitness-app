# 🏗️ Архитектура проекта Fitness App

## 📋 Обзор

Проект построен с применением **Clean Architecture** и принципов **SOLID**, обеспечивая масштабируемость, тестируемость и поддерживаемость кода.

---

## 🎯 Применённые принципы разработки

### SOLID Principles

#### 1. **S** - Single Responsibility Principle (Принцип единственной ответственности)
Каждый класс/файл отвечает только за одну задачу:
- `OnboardingPageModel` - только данные страницы
- `OnboardingData` - только хранение данных
- `CustomButton` - только отображение кнопки
- `PageIndicator` - только индикация страниц

#### 2. **O** - Open/Closed Principle (Принцип открытости/закрытости)
Компоненты открыты для расширения, но закрыты для модификации:
- `CustomButton` может быть расширен через параметры (outlined, icon, colors)
- `IllustrationCard` переиспользуется во всех иллюстрациях без изменений

#### 3. **L** - Liskov Substitution Principle (Принцип подстановки Барбары Лисков)
Все виджеты являются StatelessWidget/StatefulWidget и могут быть заменены:
- Любая иллюстрация реализует интерфейс Widget

#### 4. **I** - Interface Segregation Principle (Принцип разделения интерфейса)
Интерфейсы максимально узкие и специфичные:
- `OnboardingPageModel` содержит только необходимые данные
- Виджеты получают только те параметры, которые им нужны

#### 5. **D** - Dependency Inversion Principle (Принцип инверсии зависимостей)
Зависимость от абстракций, а не от конкретных реализаций:
- `OnboardingData` предоставляет данные через репозиторий
- Виджеты зависят от моделей, а не от конкретной реализации

### DRY (Don't Repeat Yourself)
- Централизованные константы: `AppColors`, `AppTextStyles`, `AppDimensions`
- Переиспользуемые компоненты: `CustomButton`, `PageIndicator`, `IllustrationCard`
- Единая система темизации: `AppTheme`

### KISS (Keep It Simple, Stupid)
- Простая и понятная структура файлов
- Минимальная логика в виджетах
- Четкое разделение ответственности

### YAGNI (You Aren't Gonna Need It)
- Реализованы только необходимые функции
- Нет избыточных абстракций
- Код готов к расширению, но не перегружен

---

## 📁 Структура проекта

```
lib/
├── core/                              # Ядро приложения
│   ├── constants/                     # Константы
│   │   ├── app_colors.dart           # Цветовая палитра
│   │   ├── app_text_styles.dart      # Текстовые стили
│   │   └── app_dimensions.dart       # Размеры и отступы
│   ├── theme/                         # Темизация
│   │   └── app_theme.dart            # Material Theme
│   ├── utils/                         # Утилиты
│   │   └── responsive_helper.dart    # Responsive дизайн
│   └── widgets/                       # Общие виджеты
│       ├── custom_button.dart        # Переиспользуемая кнопка
│       └── page_indicator.dart       # Индикатор страниц
│
├── features/                          # Функциональность
│   ├── onboarding/                   # Feature: Onboarding
│   │   ├── data/                     # Слой данных
│   │   │   └── onboarding_data.dart  # Репозиторий данных
│   │   ├── domain/                   # Бизнес-логика
│   │   │   └── models/
│   │   │       └── onboarding_page_model.dart
│   │   └── presentation/             # UI слой
│   │       ├── pages/
│   │       │   └── onboarding_page.dart
│   │       └── widgets/
│   │           ├── onboarding_page_content.dart
│   │           ├── illustration_card.dart
│   │           └── illustrations/    # Иллюстрации для каждой страницы
│   │               ├── notifications_illustration.dart
│   │               ├── profile_illustration.dart
│   │               ├── schedule_illustration.dart
│   │               ├── shop_illustration.dart
│   │               └── certificates_illustration.dart
│   │
│   └── home/                         # Feature: Home
│       └── presentation/
│           └── pages/
│               └── home_page.dart
│
└── main.dart                          # Точка входа
```

---

## 🎨 Архитектурные слои

### 1. **Core Layer** (Ядро)
Содержит переиспользуемые компоненты, константы и утилиты.
- **Преимущества:** DRY, единообразие, легкость изменений
- **Зависимости:** Не зависит от features

### 2. **Features Layer** (Функциональность)
Каждая фича изолирована и содержит:

#### Data Layer (Данные)
- Репозитории
- Источники данных
- Модели данных

#### Domain Layer (Бизнес-логика)
- Модели
- Use cases (при необходимости)
- Интерфейсы репозиториев

#### Presentation Layer (Представление)
- Pages (экраны)
- Widgets (компоненты UI)
- State management (при необходимости)

---

## 📱 Responsive Design

### Адаптивность
Приложение адаптируется под различные размеры экранов:

```dart
ResponsiveHelper.getResponsiveValue<T>(
  context: context,
  mobile: mobileValue,
  tablet: tabletValue,
  desktop: desktopValue,
)
```

### Breakpoints
- **Mobile:** < 600px
- **Tablet:** 600px - 900px
- **Desktop:** > 900px

### Подход
- Использование `MediaQuery` для получения размеров экрана
- Responsive padding и font sizes
- Flexible layouts с Flex widgets
- SafeArea для учета системных элементов

---

## 🎯 Onboarding Flow

### Страницы
1. **Уведомления** - информация о push-уведомлениях
2. **Личный кабинет** - управление записями и абонементами
3. **Расписание** - просмотр и запись на занятия
4. **Магазин** - покупка абонементов и услуг
5. **Сертификаты** - создание подарочных сертификатов

### Навигация
- PageView для swipe-навигации
- Page indicator для показа текущей страницы
- Кнопка "Далее" для последовательного прохождения
- Кнопка "X" для пропуска onboarding

---

## 🧪 Тестирование

### Widget Tests
```bash
flutter test
```

### Анализ кода
```bash
flutter analyze
```

### Форматирование
```bash
flutter format .
```

---

## 🚀 Расширение функциональности

### Добавление новой страницы onboarding

1. Создать иллюстрацию в `illustrations/`
2. Добавить данные в `OnboardingData`
3. Приложение автоматически отобразит новую страницу

### Добавление новой фичи

1. Создать папку в `features/`
2. Следовать структуре: `data/`, `domain/`, `presentation/`
3. Добавить роутинг в `main.dart`

### Изменение дизайна

1. Обновить константы в `core/constants/`
2. Изменения применятся ко всему приложению автоматически

---

## 🎨 UI/UX Особенности

### Дизайн-система
- **Цвета:** Оливковый/хаки фон, белые карточки
- **Типографика:** Система heading/body стилей
- **Spacing:** Консистентная система отступов (4, 8, 16, 24, 32px)
- **Border Radius:** Скругленные углы (8, 12, 16, 20, 24px)

### Анимации
- Smooth page transitions (300ms ease-in-out)
- Page indicator transitions
- Button tap feedback

### Accessibility
- Semantic widgets
- Touch targets >= 44x44px
- High contrast colors
- Screen reader support

---

## 📦 Зависимости

Проект использует только стандартные Flutter пакеты:
- `flutter` - SDK
- `flutter_test` - тестирование
- `cupertino_icons` - иконки

---

## 🔧 Поддержка платформ

✅ **iOS** - Полная поддержка (iOS 13+)  
✅ **Android** - Полная поддержка  
✅ **Web** - Полная поддержка  
✅ **macOS** - Полная поддержка

---

## 📝 Best Practices

### Code Style
- Следование Flutter style guide
- Использование const constructors
- Immutable data models
- Named parameters для читаемости

### Performance
- Const widgets где возможно
- Lazy loading для списков
- Минимизация rebuilds
- Оптимизация изображений

### Maintainability
- Четкая структура папок
- Говорящие имена переменных
- Документация через комментарии
- Модульная архитектура

---

## 🎓 Образовательная ценность

Проект демонстрирует:
- ✅ Clean Architecture на практике
- ✅ SOLID principles в Flutter
- ✅ Responsive design patterns
- ✅ Material Design 3
- ✅ State management basics
- ✅ Navigation and routing
- ✅ Reusable component design

---

## 📚 Дополнительные ресурсы

- [Flutter Documentation](https://docs.flutter.dev/)
- [Clean Architecture](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
- [SOLID Principles](https://en.wikipedia.org/wiki/SOLID)
- [Material Design 3](https://m3.material.io/)

---

**Версия:** 1.0.0  
**Дата:** Декабрь 2025  
**Автор:** Fitness Team

