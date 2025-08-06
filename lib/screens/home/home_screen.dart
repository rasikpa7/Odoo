import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../models/timer.dart';
import '../../models/project.dart';
import '../../providers/timer_provider.dart';
import '../../providers/data_provider.dart';
import '../../theme/design_system.dart';
import '../../widgets/index.dart';
import '../settings/settings_screen.dart';

enum ScreenType { timesheets, projects }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedTabIndex = 1; // Start with "Odoo" selected
  String _selectedSortOption = 'Recent';
  ScreenType _currentScreenType = ScreenType.timesheets;
  int _currentBottomNavIndex = 0; // 0: Timesheets, 1: Projects, 2: Settings

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this, initialIndex: 1);
    _tabController.addListener(() {
      setState(() {
        _selectedTabIndex = _tabController.index;
      });
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _onBottomNavTap(int index) {
    setState(() {
      _currentBottomNavIndex = index;
      switch (index) {
        case 0:
          _currentScreenType = ScreenType.timesheets;
          break;
        case 1:
          _currentScreenType = ScreenType.projects;
          break;
        case 2:
          // Settings will be handled by showing settings screen
          break;
      }
    });
  }

  Widget _buildHeader(bool isProjectsScreen) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: DesignSystem.spacing16,
        vertical: DesignSystem.spacing12,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              isProjectsScreen ? 'Projects' : 'Timesheets',
              style: DesignSystem.headlineLarge.copyWith(
                color: DesignSystem.textPrimary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          if (!isProjectsScreen) ...[
            // Sort button
            Container(
              width: 40,
              height: 40,
              padding: const EdgeInsets.only(top: 5),
              decoration: BoxDecoration(
                color: DesignSystem.surfaceLight.withOpacity(0.3),
                borderRadius: BorderRadius.circular(DesignSystem.radius8),
              ),
              child: IconButton(
                icon: Column(
                  children: [
                    Icon(
                      Icons.arrow_upward_rounded,
                      color: DesignSystem.textPrimary,
                      size: 15,
                    ),
                     Icon(
                      Icons.arrow_downward_rounded,
                      color: DesignSystem.textPrimary,
                      size: 15,
                    ),
                  ],
                ),
                onPressed: _showSortBottomSheet,
                padding: EdgeInsets.zero,
              ),
            ),
            const SizedBox(width: DesignSystem.spacing8),
          ],
          // Add button
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: DesignSystem.surfaceLight.withOpacity(0.3),
              borderRadius: BorderRadius.circular(DesignSystem.radius8),
            ),
            child: IconButton(
              icon: Icon(
                Icons.add,
                color: DesignSystem.textPrimary,
                size: 20,
              ),
              onPressed: () {
                if (isProjectsScreen) {
                  context.go('/create-project');
                } else {
                  context.go('/create');
                }
              },
              padding: EdgeInsets.zero,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabNavigation() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: DesignSystem.spacing16),
      child: Row(
        children: [
          for (int i = 0; i < 3; i++)
            Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedTabIndex = i;
                  });
                  _tabController.animateTo(i);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: DesignSystem.spacing12),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: _selectedTabIndex == i
                            ? DesignSystem.textPrimary
                            : Colors.transparent,
                        width: 2,
                      ),
                    ),
                  ),
                  child: Text(
                    _getTabTitle(i),
                    style: DesignSystem.bodyLarge.copyWith(
                      fontWeight: FontWeight.w600,
                      color: _selectedTabIndex == i
                          ? DesignSystem.textPrimary
                          : DesignSystem.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  void _showSortBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: DesignSystem.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(DesignSystem.spacing24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Sort by',
              style: DesignSystem.headlineMedium.copyWith(
                color: DesignSystem.textPrimary,
              ),
            ),
            const SizedBox(height: DesignSystem.spacing24),
            _buildSortOption('Recent', true),
            const SizedBox(height: DesignSystem.spacing16),
            _buildSortOption('Oldest', false),
            const SizedBox(height: DesignSystem.spacing24),
          ],
        ),
      ),
    );
  }

  Widget _buildSortOption(String option, bool isSelected) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedSortOption = option;
        });
        Navigator.pop(context);
      },
      child: Row(
        children: [
          Icon(
            isSelected ? Icons.check : null,
            color: DesignSystem.textSecondary,
            size: 20,
          ),
          const SizedBox(width: DesignSystem.spacing12),
          Text(
            option,
            style: DesignSystem.bodyLarge.copyWith(
              color: DesignSystem.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // If settings is selected, show settings screen
    if (_currentBottomNavIndex == 2) {
      return SettingsScreen(
        currentBottomNavIndex: _currentBottomNavIndex,
        onBottomNavTap: _onBottomNavTap,
      );
    }

    final isProjectsScreen = _currentScreenType == ScreenType.projects;
    
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: DesignSystem.backgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(isProjectsScreen),
              _buildTabNavigation(),
              Expanded(
                child: isProjectsScreen
                    ? _buildProjectsContent()
                    : _buildTimesheetsContent(),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigation(
        currentIndex: _currentBottomNavIndex,
        onTap: _onBottomNavTap,
      ),
    );
  }

  Widget _buildProjectsContent() {
    return Consumer<DataProvider>(
      builder: (context, dataProvider, child) {
        final projects = dataProvider.projects;
        
        return TabBarView(
          controller: _tabController,
          children: [
            for (int index = 0; index < 3; index++)
              Consumer<DataProvider>(
                builder: (context, dataProvider, child) {
                  final filteredProjects = _getFilteredProjects(projects, index);
                  
                  if (filteredProjects.isEmpty) {
                    return EmptyState(
                      tabIndex: index,
                      isProjectsScreen: true,
                    );
                  }

                  return Column(
                    children: [
                      // Project count
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: DesignSystem.spacing16,
                          vertical: DesignSystem.spacing8,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                'You have ${filteredProjects.length} Projects',
                                style: DesignSystem.bodyMedium.copyWith(
                                  color: DesignSystem.textSecondary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      // Project list
                      Expanded(
                        child: ListView.builder(
                          padding: const EdgeInsets.symmetric(
                            horizontal: DesignSystem.spacing16,
                            vertical: DesignSystem.spacing8,
                          ),
                          itemCount: filteredProjects.length,
                          itemBuilder: (context, index) {
                            final project = filteredProjects[index];
                            return ProjectCard(project: project);
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
          ],
        );
      },
    );
  }

  Widget _buildTimesheetsContent() {
    return Consumer<TimerProvider>(
      builder: (context, timerProvider, child) {
        final timers = timerProvider.timers;
        
        return TabBarView(
          controller: _tabController,
          children: [
            for (int index = 0; index < 3; index++)
              Consumer<DataProvider>(
                builder: (context, dataProvider, child) {
                  final filteredTimers = _getFilteredTimers(timers, dataProvider, index);
                  
                  if (filteredTimers.isEmpty) {
                    return EmptyState(
                      tabIndex: index,
                      isProjectsScreen: false,
                    );
                  }

                  return Column(
                    children: [
                      // Timer count
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: DesignSystem.spacing16,
                          vertical: DesignSystem.spacing8,
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                'You have ${filteredTimers.length} Timers',
                                style: DesignSystem.bodyMedium.copyWith(
                                  color: DesignSystem.textSecondary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      // Timer list
                      Expanded(
                        child: ListView.builder(
                          padding: const EdgeInsets.symmetric(
                            horizontal: DesignSystem.spacing16,
                            vertical: DesignSystem.spacing8,
                          ),
                          itemCount: filteredTimers.length,
                          itemBuilder: (context, index) {
                            final timer = filteredTimers[index];
                            return GestureDetector(
                              onTap: () => context.go('/task/${timer.taskId}'),
                              child: TimerCard(timer: timer),
                            );
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
          ],
        );
      },
    );
  }

  List<Project> _getFilteredProjects(List<Project> projects, int tabIndex) {
    switch (tabIndex) {
      case 0: // Favorites
        return projects.where((project) => project.isFavorite).toList();
      case 1: // Odoo
        return projects.where((project) => project.type == 'odoo').toList();
      case 2: // Local
        return projects.where((project) => project.type == 'local').toList();
      default:
        return projects;
    }
  }

  List<Timer> _getFilteredTimers(List<Timer> timers, DataProvider dataProvider, int tabIndex) {
    switch (tabIndex) {
      case 0: // Favorites
        return timers.where((timer) => timer.isFavorite).toList();
      case 1: // Odoo
        return timers.where((timer) {
          final project = dataProvider.getProjectById(timer.projectId);
          return project?.type == 'odoo';
        }).toList();
      case 2: // Local
        return timers.where((timer) {
          final project = dataProvider.getProjectById(timer.projectId);
          return project?.type == 'local';
        }).toList();
      default:
        return timers;
    }
  }

  String _getTabTitle(int index) {
    switch (index) {
      case 0:
        return 'Favorites';
      case 1:
        return 'Odoo';
      case 2:
        return 'Local';
      default:
        return '';
    }
  }
} 