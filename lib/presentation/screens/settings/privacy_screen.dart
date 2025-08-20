import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sfrchat/data/repositories/controller/Provider/authRepositoryProvider.dart';
import 'package:sfrchat/presentation/screens/settings/blocked_users_screen.dart';
import '../../providers/auth_provider.dart';
import '../../providers/user_provider.dart';

class PrivacyScreen extends ConsumerStatefulWidget {
  const PrivacyScreen({super.key});

  @override
  ConsumerState<PrivacyScreen> createState() => _PrivacyScreenState();
}

class _PrivacyScreenState extends ConsumerState<PrivacyScreen> {
  String _lastSeenVisibility = 'everyone';
  String _profileVisibility = 'public';

  @override
  void initState() {
    super.initState();
    _loadUserPrivacySettings();
  }

  void _loadUserPrivacySettings() {
    final authState = ref.read(authControllerProvider);
    authState.whenData((user) {
      if (user != null) {
        setState(() {
          _lastSeenVisibility = user.lastSeenVisibility;
          _profileVisibility = user.profileVisibility;
        });
      }
    });
  }

  Future<void> _updatePrivacySettings() async {
    try {
      await ref.read(userProvider.notifier).updateProfile({
        'last_seen_visibility': _lastSeenVisibility,
        'profile_visibility': _profileVisibility,
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Privacy settings updated'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to update settings: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacy Settings'),
        actions: [
          TextButton(
            onPressed: _updatePrivacySettings,
            child: const Text('Save'),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Last Seen Visibility',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Choose who can see when you were last online',
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 16),
                  RadioListTile<String>(
                    title: const Text('Everyone'),
                    subtitle: const Text('Anyone can see your last seen'),
                    value: 'everyone',
                    groupValue: _lastSeenVisibility,
                    onChanged: (value) {
                      setState(() {
                        _lastSeenVisibility = value!;
                      });
                    },
                  ),
                  RadioListTile<String>(
                    title: const Text('Contacts'),
                    subtitle: const Text(
                      'Only your contacts can see your last seen',
                    ),
                    value: 'contacts',
                    groupValue: _lastSeenVisibility,
                    onChanged: (value) {
                      setState(() {
                        _lastSeenVisibility = value!;
                      });
                    },
                  ),
                  RadioListTile<String>(
                    title: const Text('Nobody'),
                    subtitle: const Text('Hide your last seen from everyone'),
                    value: 'nobody',
                    groupValue: _lastSeenVisibility,
                    onChanged: (value) {
                      setState(() {
                        _lastSeenVisibility = value!;
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Profile Visibility',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Choose who can see your profile information',
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 16),
                  RadioListTile<String>(
                    title: const Text('Public'),
                    subtitle: const Text('Anyone can see your profile'),
                    value: 'public',
                    groupValue: _profileVisibility,
                    onChanged: (value) {
                      setState(() {
                        _profileVisibility = value!;
                      });
                    },
                  ),
                  RadioListTile<String>(
                    title: const Text('Contacts Only'),
                    subtitle: const Text(
                      'Only your contacts can see your profile',
                    ),
                    value: 'contacts',
                    groupValue: _profileVisibility,
                    onChanged: (value) {
                      setState(() {
                        _profileVisibility = value!;
                      });
                    },
                  ),
                  RadioListTile<String>(
                    title: const Text('Private'),
                    subtitle: const Text('Hide your profile from everyone'),
                    value: 'private',
                    groupValue: _profileVisibility,
                    onChanged: (value) {
                      setState(() {
                        _profileVisibility = value!;
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.block),
                  title: const Text('Blocked Users'),
                  subtitle: const Text('Manage blocked users'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const BlockedUsersScreen(),
                      ),
                    );
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.security),
                  title: const Text('Two-Factor Authentication'),
                  subtitle: const Text('Add an extra layer of security'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    // TODO: Navigate to 2FA setup
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
