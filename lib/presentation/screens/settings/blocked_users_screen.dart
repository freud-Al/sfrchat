import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sfrchat/data/repositories/controller/Provider/authRepositoryProvider.dart';
import 'package:sfrchat/presentation/providers/user_provider.dart';
import '../../../data/models/user.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/user/user_list_tile.dart';
import '../../widgets/common/loading_widget.dart';

class BlockedUsersScreen extends ConsumerWidget {
  const BlockedUsersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Blocked Users')),
      body: authState.when(
        loading: () => const LoadingWidget(),
        error: (error, _) => Center(child: Text('Error: $error')),
        data: (user) {
          if (user == null) {
            return const Center(child: Text('No user data'));
          }

          final blockedUserIds = user.blockedUserIds ?? [];

          if (blockedUserIds.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.block, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'No blocked users',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Users you block will appear here',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            itemCount: blockedUserIds.length,
            itemBuilder: (context, index) {
              final userId = blockedUserIds[index];

              return FutureBuilder<User>(
                future: ref
                    .read(userProvider.notifier)
                    .getUserByUsername(userId.toString()),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const ListTile(
                      leading: CircularProgressIndicator(),
                      title: Text('Loading...'),
                    );
                  }

                  if (snapshot.hasError) {
                    return ListTile(
                      leading: const Icon(Icons.error),
                      title: Text('Error loading user $userId'),
                    );
                  }

                  final blockedUser = snapshot.data!;

                  return UserListTile(
                    user: blockedUser,
                    showOnlineStatus: false,
                    showLastSeen: false,
                    trailing: TextButton(
                      onPressed: () {
                        _showUnblockDialog(context, ref, blockedUser);
                      },
                      child: const Text('Unblock'),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  void _showUnblockDialog(BuildContext context, WidgetRef ref, User user) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Unblock User'),
            content: Text('Are you sure you want to unblock ${user.username}?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () async {
                  // TODO: Implement unblock functionality
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${user.username} has been unblocked'),
                    ),
                  );
                },
                child: const Text('Unblock'),
              ),
            ],
          ),
    );
  }
}
