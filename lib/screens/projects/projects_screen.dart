import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../models/project.dart';
import '../../providers/data_provider.dart';
import '../../theme/design_system.dart';
import 'widgets/index.dart';

class ProjectsScreen extends StatefulWidget {
  const ProjectsScreen({super.key});

  @override
  State<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends State<ProjectsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedTabIndex = 1; // Start with "Odoo" tab selected

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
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

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 400;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: DesignSystem.backgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(isSmallScreen),
              TabNavigation(
                selectedTabIndex: _selectedTabIndex,
                onTabChanged: _onTabChanged,
                isSmallScreen: isSmallScreen,
              ),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildFavoritesTab(isSmallScreen),
                    _buildOdooTab(isSmallScreen),
                    _buildLocalTab(isSmallScreen),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(bool isSmallScreen) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isSmallScreen ? DesignSystem.spacing12 : DesignSystem.spacing16,
        vertical: DesignSystem.spacing12,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Projects',
              style: DesignSystem.headlineLarge.copyWith(
                color: DesignSystem.textPrimary,
                fontWeight: FontWeight.bold,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: DesignSystem.primary.withOpacity(0.3),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: Icon(
                Icons.add,
                color: DesignSystem.textPrimary,
              ),
              onPressed: () => context.go('/create-project'),
              constraints: const BoxConstraints(
                minWidth: 48,
                minHeight: 48,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _onTabChanged(int index) {
    setState(() {
      _selectedTabIndex = index;
    });
    _tabController.animateTo(index);
  }

  Widget _buildFavoritesTab(bool isSmallScreen) {
    return Consumer<DataProvider>(
      builder: (context, dataProvider, child) {
        final favoriteProjects = dataProvider.projects.where((p) => p.isFavorite).toList();
        
        if (favoriteProjects.isEmpty) {
          return EmptyState(
            icon: Icons.star,
            title: 'No favorite projects yet',
            subtitle: 'You can mark a project as favorite either on the timer creation page or within an existing project.',
            isSmallScreen: isSmallScreen,
          );
        }
        
        return _buildProjectList(favoriteProjects, isSmallScreen);
      },
    );
  }

  Widget _buildOdooTab(bool isSmallScreen) {
    return Consumer<DataProvider>(
      builder: (context, dataProvider, child) {
        final odooProjects = dataProvider.projects.where((p) => p.type == 'odoo').toList();
        return _buildProjectList(odooProjects, isSmallScreen);
      },
    );
  }

  Widget _buildLocalTab(bool isSmallScreen) {
    return Consumer<DataProvider>(
      builder: (context, dataProvider, child) {
        final localProjects = dataProvider.projects.where((p) => p.type == 'local').toList();
        
        if (localProjects.isEmpty) {
          return EmptyState(
            icon: Icons.schedule,
            title: 'You don\'t have any local timesheets in this project',
            subtitle: 'Create a timer to begin tracking time',
            isSmallScreen: isSmallScreen,
            showGetStartedButton: true,
          );
        }
        
        return _buildProjectList(localProjects, isSmallScreen);
      },
    );
  }

  Widget _buildProjectList(List<Project> projects, bool isSmallScreen) {
    return ListView.builder(
      padding: EdgeInsets.all(isSmallScreen ? DesignSystem.spacing12 : DesignSystem.spacing16),
      itemCount: projects.length,
      itemBuilder: (context, index) {
        final project = projects[index];
        return ProjectCard(
          project: project,
          isSmallScreen: isSmallScreen,
        );
      },
    );
  }
} 