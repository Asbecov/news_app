# News App 

Новостное приложение на Flutter.

## Архитектура

Проект построен на основе **Clean Architecture** с разделением на слои:

```
lib/
├── app/                    # Конфигурация приложения
├── common/                 # Общие компоненты
│   ├── constants/         # Константы (API, routing)
│   ├── di/                # Dependency Injection (get_it)
│   ├── error/             # Обработка ошибок
│   ├── network/           # Проверка соединения
│   ├── routing/           # Навигация (go_router)
│   ├── theme/             # Темы приложения
│   └── usecases/          # Базовые use cases
└── features/              # Фичи приложения
    ├── news/
    │   ├── data/          # Data layer (API, repositories)
    │   ├── domain/        # Domain layer (entities, use cases)
    │   └── presentation/  # Presentation layer (BLoC, UI)
    ├── news_details/
    │   └── presentation/
    └── favorites/
        ├── data/
        ├── domain/
        └── presentation/
```

## Технологический стек

- **State Management**: flutter_bloc + freezed
- **Dependency Injection**: get_it
- **Routing**: go_router
- **HTTP Client**: dio + retrofit
- **Local Storage**: shared_preferences
- **Network Check**: internet_connection_checker
- **JSON Serialization**: json_serializable + build_runner
- **Functional Programming**: dartz (Either, Option)
- **Image Caching**: cached_network_image

## Требования

- Flutter SDK 3.32.6 или выше
- API ключ от [NewsAPI.org](https://newsapi.org/)

## Инструкция по сборке

### 1. Клонирование репозитория

```bash
git clone <repository-url>
cd news_app
```

### 2. Установка зависимостей

```bash
flutter pub get
```

### 3. Получение API ключа

1. Зарегистрируйтесь на [NewsAPI.org](https://newsapi.org/)
2. Получите бесплатный API ключ в личном кабинете
3. Скопируйте ключ для использования на следующем шаге

### 4. Запуск приложения

Для запуска приложения необходимо передать API ключ через `--dart-define`:

#### Windows (PowerShell)
```powershell
flutter run --dart-define=API_KEY="ваш_api_ключ_здесь"
```

#### Запуск в режиме release
```bash
flutter run --release --dart-define=API_KEY="ваш_api_ключ_здесь"
```

### 6. Сборка APK (Android)

```bash
flutter build apk --dart-define=API_KEY="ваш_api_ключ_здесь"
```

APK файл будет создан в `build/app/outputs/flutter-apk/app-release.apk`

### 7. Сборка iOS

```bash
flutter build ios --dart-define=API_KEY="ваш_api_ключ_здесь"
```


