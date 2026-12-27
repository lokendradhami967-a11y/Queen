import 'package:material_ui/material_ui.dart';
import 'package:my_flutter_app/core/constants.dart';
import 'package:my_flutter_app/models/user_model.dart';

// Why: Manages customer and admin authentication state using ChangeNotifier so
// screens update automatically on login, signup, and logout without extra packages.
class AuthController extends ChangeNotifier {
  UserModel? _currentUser;

  // Why: Exposes the active user and quick role checks to UI widgets.
  UserModel? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;
  bool get isAdmin => _currentUser?.role == AppConstants.roleAdmin;

  // Why: Mock customer database allows testing login/signup offline until the
  // Node.js backend API is connected.
  final Map<String, ({String password, UserModel user})> _users = {
    'priya@queen.com': (
      password: 'password123',
      user: const UserModel(
        userId: 'USER001',
        name: 'Priya Sharma',
        email: 'priya@queen.com',
        phone: '9876543210',
        role: AppConstants.roleCustomer,
      ),
    ),
    'admin@queen.com': (
      password: 'admin123',
      user: const UserModel(
        userId: 'ADMIN001',
        name: 'Queen Admin',
        email: 'admin@queen.com',
        phone: '9000000000',
        role: AppConstants.roleAdmin,
      ),
    ),
  };

  // Why: Authenticates a customer account and returns an error string if invalid.
  String? loginCustomer({
    required String emailOrPhone,
    required String password,
  }) {
    final normalized = emailOrPhone.trim().toLowerCase();
    final record = _users[normalized];

    // Why: Allow signing in with either an existing demo account or a quick guest
    // customer account so learners can test the full shopping flow immediately.
    if (record != null) {
      if (record.password != password) {
        return 'Incorrect password. Try password123 for priya@queen.com.';
      }
      _currentUser = record.user;
      notifyListeners();
      return null;
    }

    if (password.length < 6) {
      return 'Password must be at least 6 characters.';
    }

    _currentUser = UserModel(
      userId: 'USER_${DateTime.now().millisecondsSinceEpoch}',
      name: normalized.split('@').first,
      email: normalized,
      phone: '',
      role: AppConstants.roleCustomer,
    );
    notifyListeners();
    return null;
  }

  // Why: Creates a new customer account in memory and signs the user in.
  String? signupCustomer({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) {
    final normalized = email.trim().toLowerCase();
    if (_users.containsKey(normalized)) {
      return 'An account with this email already exists.';
    }

    final newUser = UserModel(
      userId: 'USER_${DateTime.now().millisecondsSinceEpoch}',
      name: name.trim(),
      email: normalized,
      phone: phone.trim(),
      role: AppConstants.roleCustomer,
    );
    _users[normalized] = (password: password, user: newUser);
    _currentUser = newUser;
    notifyListeners();
    return null;
  }

  // Why: Restricts access to the admin dashboard to accounts with the admin role.
  String? loginAdmin({
    required String email,
    required String password,
  }) {
    final normalized = email.trim().toLowerCase();
    final record = _users[normalized];

    if (record == null ||
        record.user.role != AppConstants.roleAdmin ||
        record.password != password) {
      return 'Invalid admin credentials. Use admin@queen.com / admin123.';
    }

    _currentUser = record.user;
    notifyListeners();
    return null;
  }

  // Why: Clears the current session when the user taps Logout.
  void logout() {
    _currentUser = null;
    notifyListeners();
  }
}
