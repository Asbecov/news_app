# News Feature - Data & UseCase Implementation

## ✅ Implemented Files

### 1. UseCase Layer
**File:** `lib/features/news/domain/usecases/get_top_headlines.dart`
- ✅ Implemented `GetTopHeadlines.call()` method
- ✅ Delegates to repository's `getTopHeadlines()`
- ✅ Added `page` parameter to `TopHeadlinesParams` (default: 1)
- ✅ Returns `Either<Failure, List<Article>>`

### 2. Network Layer
**Files:** 
- `lib/common/network/network_info.dart` - Interface
- `lib/common/network/network_info_impl.dart` - Implementation

- ✅ Created `NetworkInfo` interface for checking internet connection
- ✅ Implemented `NetworkInfoImpl` using `internet_connection_checker` package
- ✅ Provides async check for network connectivity

### 3. Data Source Implementation
**File:** `lib/features/news/data/datasources/news_remote_data_source_impl.dart`
- ✅ Implements `NewsRemoteDataSource` interface
- ✅ Uses `NewsApi` (Retrofit client) to fetch news
- ✅ Returns full `ApiResponse` with `totalResults` for pagination
- ✅ Comprehensive error handling:
  - HTTP errors with status codes
  - Timeout errors
  - Network connectivity errors
  - Generic errors
- ✅ Throws appropriate exceptions (`ServerException`, `NetworkException`)
- ✅ Converts `Category` enum to string for API

### 4. Repository Implementation with Smart Pagination
**File:** `lib/features/news/data/repositories/news_repository_impl.dart`

#### ✅ Internet Connection Check
- Checks network connectivity **before** making API requests
- Returns `NetworkFailure` if no internet connection available
- Prevents unnecessary API calls when offline

#### ✅ Automatic Pagination with Intelligent Caching
- **Caches `totalResults`** from API response for each category/query combination
- **Validates page numbers** before making requests:
  - Returns error if `page < 1`
  - Calculates max available pages based on `totalResults`
  - Prevents requests for non-existent pages
- **Smart error handling**:
  - Detects when no articles exist (`totalResults = 0`)
  - Detects when requested page exceeds available data
  - Provides clear error messages with max page information
  
#### ✅ Cache Management
- `clearPaginationCache()` - Clears all pagination cache
- `clearCacheFor()` - Clears cache for specific category/query
- Cache key based on category + query combination
- Stores `totalResults` and last successful page per cache key

### 5. Fixed Import Conflicts
**File:** `lib/features/news/domain/repositories/news_repository.dart`
- ✅ Fixed naming conflict between `api_constants.Category` and Flutter's `@Category` annotation
- ✅ Used alias `constants.Category` to resolve conflict

## 🔄 Data Flow

```
UI/BLoC
  ↓
GetTopHeadlines (UseCase)
  ↓
NewsRepository (Interface)
  ↓
NewsRepositoryImpl
  ├─→ NetworkInfo (Check Connection)
  │     ↓
  │   ✅/❌
  └─→ NewsRemoteDataSource
        ↓
      NewsApi (Retrofit)
        ↓
      NewsAPI.org
        ↓
      ApiResponse (articles + totalResults)
```

## 🎯 Key Features

### 1. Network Check Before Requests
```dart
// Automatically checked in repository
if (!await networkInfo.isConnected) {
  return NetworkFailure('No internet connection...');
}
```

### 2. Smart Pagination
```dart
// Example: Request page 5
final result = await getTopHeadlines(
  TopHeadlinesParams(page: 5, category: Category.tech),
);

// If totalResults = 80 and pageSize = 20:
// maxPage = 80 / 20 = 4
// → Returns ServerFailure: "No more pages available. Maximum page is 4"
```

### 3. Cache-Based Optimization
```dart
// First request: fetches from API, caches totalResults
await repo.getTopHeadlines(page: 1, category: tech);
// → Caches: totalResults = 100

// Second request: checks cache before API call
await repo.getTopHeadlines(page: 10, category: tech);
// → Checks: maxPage = 100/20 = 5
// → Returns error immediately without API call
```

## 📝 Usage Example

```dart
// In BLoC or ViewModel
final getTopHeadlines = sl<GetTopHeadlines>();

final result = await getTopHeadlines(
  TopHeadlinesParams(
    page: 2,
    category: Category.technology,
    query: 'flutter',
  ),
);

result.fold(
  (failure) {
    if (failure is NetworkFailure) {
      print('No internet: ${failure.message}');
    } else if (failure is ServerFailure) {
      print('Server/Pagination error: ${failure.message}');
    }
  },
  (articles) => print('Got ${articles.length} articles'),
);
```

## 🔧 Error Handling Scenarios

### 1. No Internet Connection
```dart
❌ NetworkFailure('No internet connection. Please check your network.')
```

### 2. Invalid Page Number
```dart
❌ ServerFailure('Invalid page number. Page must be greater than 0.')
```

### 3. Page Exceeds Available Data (from cache)
```dart
❌ ServerFailure('No more pages available. Maximum page is 5 (total: 100 articles).')
```

### 4. Page Exceeds Available Data (from API)
```dart
❌ ServerFailure('Page 10 does not exist. Maximum page is 5 (total: 100 articles).')
```

### 5. No Results Found
```dart
❌ ServerFailure('No articles found for the given criteria.')
```

### 6. Server/Network Errors
```dart
❌ ServerFailure('Error 500: Internal server error')
❌ ServerFailure('Request timeout. Please try again.')
❌ NetworkFailure('Network error. Please check your connection.')
```

## 🧹 Cache Management

```dart
// Clear all pagination cache (e.g., on app refresh)
newsRepository.clearPaginationCache();

// Clear cache for specific category (e.g., when search query changes)
newsRepository.clearCacheFor(
  category: Category.technology,
  query: 'flutter',
);
```

## ✨ Benefits

1. **Bandwidth Saving**: No unnecessary API calls for non-existent pages
2. **Better UX**: Immediate feedback for pagination errors
3. **Offline Support**: Clear error when no internet
4. **Intelligent Caching**: Remembers total results per category/query
5. **Type Safety**: Strongly typed with interfaces and abstractions
6. **Clean Architecture**: Proper separation of concerns

## 🔧 Dependency Injection Setup

```dart
// Network Info
sl.registerLazySingleton<NetworkInfo>(
  () => NetworkInfoImpl(sl<InternetConnectionChecker>()),
);

// Internet Connection Checker
sl.registerLazySingleton(() => InternetConnectionChecker());

// News API
sl.registerLazySingleton<NewsApi>(
  () => NewsApi(sl<Dio>()),
);

// Remote Data Source
sl.registerLazySingleton<NewsRemoteDataSource>(
  () => NewsRemoteDataSourceImpl(
    newsApi: sl<NewsApi>(),
  ),
);

// Repository
sl.registerLazySingleton<NewsRepository>(
  () => NewsRepositoryImpl(
    remoteDataSource: sl<NewsRemoteDataSource>(),
    networkInfo: sl<NetworkInfo>(),
  ),
);

// UseCase
sl.registerLazySingleton(() => GetTopHeadlines(sl<NewsRepository>()));
```
