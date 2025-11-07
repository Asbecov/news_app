const String baseUrl = 'https://newsapi.org/v2/';
const String apiKey = String.fromEnvironment("API_KEY");

const int pageSize = 20;

enum Category {
  health,
  business,
  entertainment,
  general,
  science,
  sports,
  technology,
}
