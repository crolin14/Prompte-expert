import 'package:flutter/material.dart';

import '../core/services/log_service.dart';
import '../core/services/storage_service.dart';

class AdminProvider extends ChangeNotifier {
  bool _isLoading = false;
  List<Map<String, dynamic>> _admins = [];
  Map<String, dynamic>? _appStats;

  bool get isLoading => _isLoading;
  List<Map<String, dynamic>> get admins => List.from(_admins);
  Map<String, dynamic>? get appStats => _appStats;

  AdminProvider() {
    _loadAdmins();
    _loadAppStats();
  }

  Future<void> _loadAdmins() async {
    try {
      _isLoading = true;
      notifyListeners();

      // Load admins from storage
      final adminsData = await StorageService.getStringList('admins');
      if (adminsData != null && adminsData.isNotEmpty) {
        _admins = adminsData
            .map((data) => {'id': data, 'email': data})
            .toList();
      } else {
        // Default admin data if none stored
        _admins = [
          {'id': 'admin1', 'email': 'admin@Prompt Expert.com'},
          {'id': 'admin2', 'email': 'support@Prompt Expert.com'},
        ];
      }

      LogService.info('Loaded ${_admins.length} admins');
    } catch (e) {
      LogService.error('Failed to load admins', error: e);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _loadAppStats() async {
    try {
      // Simulate loading app statistics
      await Future.delayed(const Duration(milliseconds: 500));

      _appStats = {
        'totalUsers': 1250,
        'activeUsers': 890,
        'totalPrompts': 5432,
        'activePrompts': 1234,
        'totalRevenue': '\$12,345',
        'monthlyRevenue': '\$2,345',
        'avgSessionDuration': '12m 34s',
        'serverUptime': '99.9%',
        'lastUpdated': DateTime.now().toIso8601String(),
      };

      LogService.info('App statistics loaded');
    } catch (e) {
      LogService.error('Failed to load app stats', error: e);
    }
  }

  Future<void> refreshData() async {
    await Future.wait([_loadAdmins(), _loadAppStats()]);
  }

  // Public methods for AdminPage
  Future<void> loadAdmins() async {
    await _loadAdmins();
  }

  Future<void> loadAppStats() async {
    await _loadAppStats();
  }

  Future<bool> createAdmin({
    required String email,
    required String role,
    required String displayName,
  }) async {
    return await addAdmin(email);
  }

  Future<bool> addAdmin(String email) async {
    try {
      _isLoading = true;
      notifyListeners();

      // Validate email
      if (email.isEmpty) {
        return false;
      }

      // Check if admin already exists
      if (_admins.any((admin) => admin['email'] == email)) {
        return false;
      }

      // Add new admin
      final newAdmin = {
        'id': 'admin_${DateTime.now().millisecondsSinceEpoch}',
        'email': email,
        'createdAt': DateTime.now().toIso8601String(),
      };

      _admins.add(newAdmin);

      // Save to storage
      final emails = _admins.map((admin) => admin['email'] as String).toList();
      await StorageService.setStringList('admins', emails);

      LogService.info('Admin added: $email');
      return true;
    } catch (e) {
      LogService.error('Failed to add admin', error: e);
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> removeAdmin(String adminId) async {
    try {
      _isLoading = true;
      notifyListeners();

      // Find and remove admin
      final adminIndex = _admins.indexWhere((admin) => admin['id'] == adminId);
      if (adminIndex == -1) {
        return false;
      }

      final removedAdmin = _admins.removeAt(adminIndex);

      // Update storage
      final emails = _admins.map((admin) => admin['email'] as String).toList();
      await StorageService.setStringList('admins', emails);

      LogService.info('Admin removed: ${removedAdmin['email']}');
      return true;
    } catch (e) {
      LogService.error('Failed to remove admin', error: e);
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> updateAdmin(String adminId, String newEmail) async {
    try {
      _isLoading = true;
      notifyListeners();

      // Find admin
      final adminIndex = _admins.indexWhere((admin) => admin['id'] == adminId);
      if (adminIndex == -1) {
        return false;
      }

      // Check if new email already exists
      if (_admins.any(
        (admin) => admin['email'] == newEmail && admin['id'] != adminId,
      )) {
        return false;
      }

      // Update admin
      _admins[adminIndex] = {
        ..._admins[adminIndex],
        'email': newEmail,
        'updatedAt': DateTime.now().toIso8601String(),
      };

      // Update storage
      final emails = _admins.map((admin) => admin['email'] as String).toList();
      await StorageService.setStringList('admins', emails);

      LogService.info('Admin updated: $newEmail');
      return true;
    } catch (e) {
      LogService.error('Failed to update admin', error: e);
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<Map<String, dynamic>> getAdminStats() async {
    try {
      final stats = {
        'totalAdmins': _admins.length,
        'activeAdmins': _admins.length, // All admins are considered active
        'totalUsers': _appStats?['totalUsers'] ?? 0,
        'activeUsers': _appStats?['activeUsers'] ?? 0,
        'totalPrompts': _appStats?['totalPrompts'] ?? 0,
        'activePrompts': _appStats?['activePrompts'] ?? 0,
        'revenue': _appStats?['totalRevenue'] ?? '\$0',
        'monthlyRevenue': _appStats?['monthlyRevenue'] ?? '\$0',
        'avgSessionDuration': _appStats?['avgSessionDuration'] ?? '0m 0s',
        'serverUptime': _appStats?['serverUptime'] ?? '0%',
        'lastUpdated': DateTime.now().toIso8601String(),
      };

      LogService.info('Admin stats retrieved');
      return stats;
    } catch (e) {
      LogService.error('Failed to get admin stats', error: e);
      return {};
    }
  }

  Future<bool> sendNotification(
    String title,
    String message,
    List<String> recipients,
  ) async {
    try {
      _isLoading = true;
      notifyListeners();

      LogService.info(
        'Sending notification: $title to ${recipients.length} recipients',
      );

      // Simulate sending notification
      await Future.delayed(const Duration(seconds: 2));

      LogService.info('Notification sent successfully');
      return true;
    } catch (e) {
      LogService.error('Failed to send notification', error: e);
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> banUser(String userId, String reason) async {
    try {
      _isLoading = true;
      notifyListeners();

      LogService.info('Banning user: $userId for: $reason');

      // Simulate banning user
      await Future.delayed(const Duration(seconds: 1));

      // Update app stats
      if (_appStats != null) {
        _appStats = Map<String, dynamic>.from(_appStats!);
        final currentActiveUsers = _appStats!['activeUsers'] as int;
        _appStats!['activeUsers'] = currentActiveUsers > 0
            ? currentActiveUsers - 1
            : 0;
      }

      LogService.info('User banned successfully: $userId');
      return true;
    } catch (e) {
      LogService.error('Failed to ban user', error: e);
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> unbanUser(String userId) async {
    try {
      _isLoading = true;
      notifyListeners();

      LogService.info('Unbanning user: $userId');

      // Simulate unbanning user
      await Future.delayed(const Duration(seconds: 1));

      // Update app stats
      if (_appStats != null) {
        _appStats = Map<String, dynamic>.from(_appStats!);
        final currentActiveUsers = _appStats!['activeUsers'] as int;
        _appStats!['activeUsers'] = currentActiveUsers + 1;
      }

      LogService.info('User unbanned successfully: $userId');
      return true;
    } catch (e) {
      LogService.error('Failed to unban user', error: e);
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}

