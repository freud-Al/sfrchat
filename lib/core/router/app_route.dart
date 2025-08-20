import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sfrchat/presentation/screens/settings/profile_screen.dart.dart';
import '../../presentation/screens/main/main_screen.dart';
import '../../presentation/screens/auth/login_screen.dart';
import '../../presentation/screens/auth/register_screen.dart';
import '../../presentation/screens/chats/chat_detail_screen.dart';
import '../../presentation/screens/groups/group_detail_screen.dart';
import '../../presentation/screens/contacts/contact_detail_screen.dart';
import '../../presentation/screens/settings/profile_screen.dart';
import 'route_names.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: RouteNames.main,
    routes: [
      // Auth Routes
      GoRoute(
        path: RouteNames.login,
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: RouteNames.register,
        name: 'register',
        builder: (context, state) => const RegisterScreen(),
      ),
      
      // Main Route
      GoRoute(
        path: RouteNames.main,
        name: 'main',
        builder: (context, state) => const MainScreen(),
        routes: [
          // Chat Routes
          GoRoute(
            path: 'chat/:chatId',
            name: 'chatDetail',
            builder: (context, state) {
              final chatId = state.pathParameters['chatId']!;
              return ChatDetailScreen(chatId: chatId);
            },
          ),
          
          // Group Routes
          GoRoute(
            path: 'group/:groupId',
            name: 'groupDetail',
            builder: (context, state) {
              final groupId = state.pathParameters['groupId']!;
              return GroupDetailScreen(groupId: groupId);
            },
          ),
          
          // Contact Routes
          GoRoute(
            path: 'contact/:contactId',
            name: 'contactDetail',
            builder: (context, state) {
              final contactId = state.pathParameters['contactId']!;
              return ContactDetailScreen(contactId: contactId);
            },
          ),
          
          // Settings Routes
          GoRoute(
            path: 'profile',
            name: 'profile',
            builder: (context, state) => const ProfileScreen(),
          ),
        ],
      ),
    ],
  );
}