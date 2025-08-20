import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sfrchat/data/repositories/controller/Provider/authRepositoryProvider.dart';
import '../../../data/models/user.dart';
import '../../providers/user_provider.dart';
import '../../widgets/common/custom_button.dart';
import '../../widgets/common/custom_text_field.dart';
import '../../widgets/common/loading_widget.dart';
import '../../widgets/user/user_avatar.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _usernameController;
  late TextEditingController _firstNameController;
  late TextEditingController _lastNameController;
  late TextEditingController _emailController;
  late TextEditingController _bioController;
  bool _isEditing = false;

  @override
  void initState() {
    super.initState();
    _usernameController = TextEditingController();
    _firstNameController = TextEditingController();
    _lastNameController = TextEditingController();
    _emailController = TextEditingController();
    _bioController = TextEditingController();
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  void _initializeControllers(User user) {
    _usernameController.text = user.username;
    _firstNameController.text = user.firstName ?? '';
    _lastNameController.text = user.lastName ?? '';
    _emailController.text = user.email;
    _bioController.text = user.bio ?? '';
  }

  void _handleUpdate() async {
    if (_formKey.currentState!.validate()) {
      final updateData = {
        'username': _usernameController.text.trim(),
        'first_name':
            _firstNameController.text.trim().isEmpty
                ? null
                : _firstNameController.text.trim(),
        'last_name':
            _lastNameController.text.trim().isEmpty
                ? null
                : _lastNameController.text.trim(),
        'email': _emailController.text.trim(),
        'bio':
            _bioController.text.trim().isEmpty
                ? null
                : _bioController.text.trim(),
      };

      try {
        await ref.read(userProvider.notifier).updateProfile(updateData);
        setState(() {
          _isEditing = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Profile updated successfully'),
            backgroundColor: Colors.green,
          ),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to update profile: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);
    final userState = ref.watch(userProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          if (!_isEditing)
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () {
                setState(() {
                  _isEditing = true;
                });
              },
            ),
          if (_isEditing) ...[
            TextButton(
              onPressed: () {
                setState(() {
                  _isEditing = false;
                });
                // Reset controllers to original values
                authState.whenData((user) {
                  if (user != null) _initializeControllers(user);
                });
              },
              child: const Text('Cancel'),
            ),
            TextButton(onPressed: _handleUpdate, child: const Text('Save')),
          ],
        ],
      ),
      body: authState.when(
        loading: () => const LoadingWidget(),
        error: (error, _) => Center(child: Text('Error: $error')),
        data: (user) {
          if (user == null) {
            return const Center(child: Text('No user data'));
          }

          if (!_isEditing) {
            _initializeControllers(user);
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  // Profile Picture
                  Stack(
                    children: [
                      UserAvatar(
                        imageUrl: user.profilePicture,
                        name: user.username,
                        size: 120,
                      ),
                      if (_isEditing)
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Theme.of(context).primaryColor,
                              shape: BoxShape.circle,
                            ),
                            child: IconButton(
                              icon: const Icon(
                                Icons.camera_alt,
                                color: Colors.white,
                              ),
                              onPressed: () {
                                // TODO: Implement image picker
                              },
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // User Info Cards
                  _buildInfoCard('Account Information', [
                    CustomTextField(
                      controller: _usernameController,
                      label: 'Username',
                      prefixIcon: Icons.person_outline,
                      enabled: _isEditing,
                      validator:
                          _isEditing
                              ? (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter a username';
                                }
                                return null;
                              }
                              : null,
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      controller: _emailController,
                      label: 'Email',
                      prefixIcon: Icons.email_outlined,
                      enabled: _isEditing,
                      keyboardType: TextInputType.emailAddress,
                      validator:
                          _isEditing
                              ? (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your email';
                                }
                                if (!RegExp(
                                  r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                                ).hasMatch(value)) {
                                  return 'Please enter a valid email';
                                }
                                return null;
                              }
                              : null,
                    ),
                  ]),
                  const SizedBox(height: 24),

                  _buildInfoCard('Personal Information', [
                    CustomTextField(
                      controller: _firstNameController,
                      label: 'First Name',
                      prefixIcon: Icons.badge_outlined,
                      enabled: _isEditing,
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      controller: _lastNameController,
                      label: 'Last Name',
                      prefixIcon: Icons.badge_outlined,
                      enabled: _isEditing,
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      controller: _bioController,
                      label: 'Bio',
                      prefixIcon: Icons.info_outline,
                      enabled: _isEditing,
                      maxLines: 3,
                      maxLength: 150,
                    ),
                  ]),
                  const SizedBox(height: 24),

                  // Account Status
                  _buildStatusCard(user),
                  const SizedBox(height: 32),

                  // Logout Button
                  CustomButton(
                    text: 'Logout',
                    onPressed: () async {
                      await ref.read(authControllerProvider.notifier).logout();
                      context.go('/login');
                    },
                    backgroundColor: Colors.red,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoCard(String title, List<Widget> children) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildStatusCard(User user) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Account Status',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildStatusItem(
              'Email Verified',
              user.emailVerified,
              Icons.email_outlined,
            ),
            const SizedBox(height: 8),
            _buildStatusItem(
              'Phone Verified',
              user.phoneVerified,
              Icons.phone_outlined,
            ),
            const SizedBox(height: 8),
            _buildStatusItem('Online', user.online, Icons.circle),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusItem(String label, bool status, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: status ? Colors.green : Colors.grey, size: 20),
        const SizedBox(width: 12),
        Text(label),
        const Spacer(),
        Icon(
          status ? Icons.check_circle : Icons.cancel,
          color: status ? Colors.green : Colors.red,
          size: 20,
        ),
      ],
    );
  }
}
