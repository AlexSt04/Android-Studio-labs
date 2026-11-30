/// Toate adresele API-ului sunt intr-un singur loc.
class ApiConfig {
  static const String baseUrl = 'https://test-api-jlbn.onrender.com/lab2026/v2';

  // GET (API-ul profesorului)
  static const String feed = '$baseUrl/feed';
  static const String details = '$baseUrl/feed/details';

  // POST (API de test: accepta orice si raspunde cu un id)
  static const String bookings = 'https://jsonplaceholder.typicode.com/posts';
}
