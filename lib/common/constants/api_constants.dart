const String baseUrl = 'https://newsapi.org/v2';
final String apiKey = String.fromEnvironment("API_KEY");

const int pageCount = 20;
const String topHeadlines = '/top-headlines';

enum Category {
  health,
  business,
  entertainment,
  general,
  science,
  sports,
  technology,
}
