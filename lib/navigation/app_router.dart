import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../screens/projects/create_project_screen.dart';
import '../screens/projects/project_details_screen.dart';
import '../screens/splash/splash_screen.dart';
import '../screens/timesheets/create_timer_screen.dart';
import '../screens/timesheets/task_details_screen.dart';
import '../screens/home/home_screen.dart';


class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/create',
        name: 'create_timer',
        builder: (context, state) => const CreateTimerScreen(),
      ),
      GoRoute(
        path: '/task/:taskId',
        name: 'task_details',
        builder: (context, state) {
          final taskId = state.pathParameters['taskId']!;
          return TaskDetailsScreen(taskId: taskId);
        },
      ),
      GoRoute(
        path: '/project/:projectId',
        name: 'project_details',
        builder: (context, state) {
          final projectId = state.pathParameters['projectId']!;
          return ProjectDetailsScreen(projectId: projectId);
        },
      ),
      GoRoute(
        path: '/create-project',
        name: 'create_project',
        builder: (context, state) => const CreateProjectScreen(),
      ),
  
    ],
  );
} 