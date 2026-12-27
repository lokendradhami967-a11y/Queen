import 'package:my_flutter_app/core/constants.dart';
import 'package:my_flutter_app/models/user_model.dart';
import 'package:my_flutter_app/services/api_client.dart';

// Why: Encapsulates all authentication API calls (register, customer login,
// admin login, logout, and session lookup) outside UI and controller layers.
class AuthService {
  final ApiClient _apiClient;
  UserModel? _currentUser;

  AuthService({ApiClient? apiClient}) : _apiClient = apiClient ?? ApiClient();

  // Why: Returns the currently authenticated user stored in memory for quick access.
  UserModel? get currentUser => _currentUser;

  // Why: Registers a new customer account and stores the returned token and user profile.
  Future<UserModel> registerUser({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    final data = await _apiClient.post(
      '/auth/register',
      body: {
        'name': name,
        'email': email,
        'phone': phone,
        'password': password,
        'role': AppConstants.roleCustomer,
      },
    ) as Map<String, dynamic>;

    _applyAuthResponse(data);
    return _currentUser!;
  }

  // Why: Authenticates a customer account against the backend login endpoint.
  Future<UserModel> loginCustomer({
    required String email,
    required String password,
  }) async {
    final data = await _apiClient.post(
      '/auth/login',
      body: {
        'email': email,
        'password': password,
      },
    ) as Map<String, dynamic>;

    _applyAuthResponse(data);
    return _currentUser!;
  }

  // Why: Authenticates an admin account and verifies the returned user holds the admin role.
  Future<UserModel> loginAdmin({
    required String email,
    required String password,
  }) async {
    final data = await _apiClient.post(
      '/auth/admin/login',
      body: {
        'email': email,
        'password': password,
      },
    ) as Map<String, dynamic>;

    _applyAuthResponse(data);

    if (_currentUser!.role != AppConstants.roleAdmin) {
      await logout();
      throw const ApiException(
        statusCode: 403,
        message: 'Access denied: admin privileges required.',
      );
    }

    return _currentUser!;
  }

  // Why: Fetches the active user's profile from the server using the stored bearer token.
  Future<UserModel> fetchCurrentUser() async {
    final data = await _apiClient.get('/auth/me') as Map<String, dynamic>;
    final userJson = (data['user'] ?? data) as Map<String, dynamic>;
    _currentUser = UserModel.fromJson(userJson);
    return _currentUser!;
  }

  // Why: Invalidates the session token and clears cached user data on logout.
  Future<void> logout() async {
    try {
      await _apiClient.post('/auth/logout');
    } on ApiException {
      // Why: Always clear local session even if the server cannot be reached.
    } finally {
      _currentUser = null;
      _apiClient.setAuthToken(null);
    }
  }

  // Why: Shared helper parses both the auth token and UserModel from login/register payloads.
  void _applyAuthResponse(Map<String, dynamic> data) {
    final token = data['token'] as String?;
    if (token != null && token.isNotEmpty) {
      _apiClient.setAuthToken(token);
    }
    final userJson = (data['user'] ?? data) as Map<String, dynamic>;
    _currentUser = UserModel.fromJson(userJson);
  }
}
