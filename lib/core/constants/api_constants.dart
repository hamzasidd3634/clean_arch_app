/// Centralized API constants used across the application.
class ApiConstants {
  // Private constructor to prevent instantiation
  ApiConstants._();

  /// Base URL for the JSONPlaceholder API
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  /// API Endpoints
  static const String loginEndpoint = '/posts'; // Mock login endpoint
  static const String postsEndpoint = '/posts';
}
