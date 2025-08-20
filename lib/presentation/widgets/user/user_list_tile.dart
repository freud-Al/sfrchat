import 'package:flutter/material.dart';
import '../../../data/models/user.dart';
import 'user_avatar.dart';

class UserListTile extends StatelessWidget {
  final User user;
  final VoidCallback? onTap;
  final Widget? trailing;
  final bool showOnlineStatus;
  final bool showLastSeen;

  const UserListTile({
    super.key,
    required this.user,
    this.onTap,
    this.trailing,
    this.showOnlineStatus = true,
    this.showLastSeen = true,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: UserAvatar(
        imageUrl: user.profilePicture,
        name: user.username,
        showOnlineStatus: showOnlineStatus,
        isOnline: user.online,
      ),
      title: Text(
        user.username,
        style: const TextStyle(fontWeight: FontWeight.w500),
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (user.firstName != null || user.lastName != null)
            Text(
              '${user.firstName ?? ''} ${user.lastName ?? ''}'.trim(),
              style: TextStyle(color: Colors.grey[600], fontSize: 12),
            ),
          if (showLastSeen && !user.online && user.lastSeen != null)
            Text(
              'Last seen ${_formatLastSeen(user.lastSeen!)}',
              style: TextStyle(color: Colors.grey[500], fontSize: 11),
            ),
          if (user.bio != null && user.bio!.isNotEmpty)
            Text(
              user.bio!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 12,
                fontStyle: FontStyle.italic,
              ),
            ),
        ],
      ),
      trailing:
          trailing ??
          (user.online
              ? const Icon(Icons.circle, color: Colors.green, size: 12)
              : null),
      onTap: onTap,
    );
  }

  String _formatLastSeen(DateTime lastSeen) {
    final now = DateTime.now();
    final difference = now.difference(lastSeen);

    if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }
}
