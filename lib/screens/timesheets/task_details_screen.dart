import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../models/timer.dart';
import '../../providers/data_provider.dart';
import '../../providers/timer_provider.dart';
import '../../theme/design_system.dart';
import 'widgets/task_header.dart';

class TaskDetailsScreen extends StatefulWidget {
  final String taskId;

  const TaskDetailsScreen({super.key, required this.taskId});

  @override
  State<TaskDetailsScreen> createState() => _TaskDetailsScreenState();
}

class _TaskDetailsScreenState extends State<TaskDetailsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedTabIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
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

  void _showEditBottomSheet() {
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
          children: [
            _buildBottomSheetOption(
              icon: Icons.delete_outline,
              title: 'Delete',
              onTap: () {
                Navigator.pop(context);
                _deleteTask();
              },
            ),
            const SizedBox(height: DesignSystem.spacing16),
            _buildBottomSheetOption(
              icon: Icons.star_outline,
              title: 'Favorite',
              onTap: () {
                Navigator.pop(context);
                _toggleFavorite();
              },
            ),
            const SizedBox(height: DesignSystem.spacing24),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomSheetOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Icon(
            icon,
            color: DesignSystem.textPrimary,
            size: 24,
          ),
          const SizedBox(width: DesignSystem.spacing16),
          Text(
            title,
            style: DesignSystem.bodyLarge.copyWith(
              color: DesignSystem.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  void _deleteTask() {
    context.read<DataProvider>().deleteTask(widget.taskId);
    context.go('/');
  }

  void _toggleFavorite() {
    // Toggle favorite status
    final task = context.read<DataProvider>().getTaskById(widget.taskId);
    if (task != null) {
      final updatedTask = task.copyWith(
        // Add favorite field to Task model if needed
      );
      context.read<DataProvider>().updateTask(updatedTask);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: DesignSystem.backgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              TaskHeader(
                taskId: widget.taskId,
                onEditTap: _showEditBottomSheet,
              ),
              
              // Tab Navigation
              Container(
                padding: const EdgeInsets.symmetric(horizontal: DesignSystem.spacing16),
                child: Row(
                  children: [
                    for (int i = 0; i < 2; i++)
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
                              i == 0 ? 'Timesheets' : 'Details',
                              style: DesignSystem.bodyMedium.copyWith(
                                fontWeight: FontWeight.w500,
                                color: _selectedTabIndex == i 
                                    ? DesignSystem.textPrimary
                                    : DesignSystem.textPrimary,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              
              // Tab Content
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildTimesheetsTab(),
                    _buildDetailsTab(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTimesheetsTab() {
    return Consumer2<DataProvider, TimerProvider>(
      builder: (context, dataProvider, timerProvider, child) {
        final task = dataProvider.getTaskById(widget.taskId);
        final project = task != null ? dataProvider.getProjectById(task.projectId) : null;
        
        // Get timers from TimerProvider instead of DataProvider
        final allTimers = timerProvider.timers;
        final taskTimers = allTimers.where((timer) => timer.taskId == widget.taskId).toList();
        final runningTimer = taskTimers.where((timer) => timer.status == TimerStatus.running).firstOrNull;
        final pausedTimer = taskTimers.where((timer) => timer.status == TimerStatus.paused).firstOrNull;
        final completedTimers = taskTimers.where((timer) => timer.status == TimerStatus.completed).toList();
        final hasCompletedRecords = completedTimers.isNotEmpty;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(DesignSystem.spacing16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Current Timer Section - Show running timer, paused timer, or dummy
              if (runningTimer != null) 
                _buildCurrentTimerCard(runningTimer, timerProvider)
              else if (pausedTimer != null) 
                _buildCurrentTimerCard(pausedTimer, timerProvider)
              else if (taskTimers.isNotEmpty) 
                _buildCurrentTimerCard(taskTimers.first, timerProvider)
              else 
                _buildDummyCurrentTimerCard(),
              
              const SizedBox(height: DesignSystem.spacing24),
              
              // Completed Records Section
              if (hasCompletedRecords) ...[
                Text(
                  'Completed Records',
                  style: DesignSystem.headlineMedium.copyWith(
                    color: DesignSystem.textPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: DesignSystem.spacing16),
                ...completedTimers.map((timer) => _buildCompletedTimerCard(timer)).toList(),
              ],
              
              // Empty State - only show if no timers at all
              if (taskTimers.isEmpty) _buildEmptyState(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCurrentTimerCard(Timer timer, TimerProvider timerProvider) {
    final totalTime = timer.totalTime + timer.currentSessionTime;
    final isRunning = timer.status == TimerStatus.running;
    final isPaused = timer.status == TimerStatus.paused;
    
    return Container(
      padding: const EdgeInsets.all(DesignSystem.spacing16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08), // Dark blue background
        borderRadius: BorderRadius.circular(DesignSystem.radius12),
        border: Border.all(
          color: Colors.white.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Date and Start Time
          Row(
            children: [
              Text(
                _getDayOfWeek(timer.startedAt ?? DateTime.now()),
                style: DesignSystem.bodyMedium.copyWith(
                  color: DesignSystem.textPrimary,
                  fontSize: 12,
                ),
              ),
              const SizedBox(width: DesignSystem.spacing8),
             
            ],
          ),
          SizedBox(height: DesignSystem.spacing4),

           Text(
                _formatDate(timer.startedAt ?? DateTime.now()),
                style: DesignSystem.bodyLarge.copyWith(
                  color: DesignSystem.textPrimary,
                  fontWeight: FontWeight.w600,

                ),
              ),
          const SizedBox(height: DesignSystem.spacing4),
          Text(
            'Start Time ${_formatTime(timer.startedAt ?? DateTime.now())}',
            style: DesignSystem.bodyMedium.copyWith(
                  color: DesignSystem.textPrimary,
                  fontSize: 12,
                ),
          ),
          const SizedBox(height: DesignSystem.spacing8),
          
          // Timer Display and Controls
          Row(
            children: [
              Expanded(
                child: Text(
                  _formatDuration(totalTime),
                  style: DesignSystem.displayLarge.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Row(
                children: [
                  // Stop Button - Dark blue circle with white square
                  GestureDetector(
                    onTap: () {
                      timerProvider.stopTimer(timer.id);
                      // The timer will automatically be moved to completed list
                      // and the current timer card will be hidden due to state change
                    },
                    child: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E3A8A),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                      child: Icon(
                        Icons.stop,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ),
                  const SizedBox(width: DesignSystem.spacing12),
                  // Pause/Play Button - White circle with dark blue icon
                  GestureDetector(
                    onTap: () {
                      if (isRunning) {
                        timerProvider.pauseTimer(timer.id);
                      } else if (isPaused) {
                        timerProvider.startTimer(timer.id);
                      } else {
                        timerProvider.startTimer(timer.id);
                      }
                    },
                    child: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                      child: Icon(
                        isRunning ? Icons.pause : Icons.play_arrow,
                        color: const Color(0xFF1E3A8A),
                        size: 24,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: DesignSystem.spacing16),
          
          // Separator line
          Container(
            height: 1,
            color: Colors.white.withOpacity(0.2),
          ),
          const SizedBox(height: DesignSystem.spacing16),
          
          // Description
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Description',
                          style: DesignSystem.bodyMedium.copyWith(
                            color: DesignSystem.textPrimary,
                          ),
                        ),

                        Icon(
                          Icons.edit,
                          color: DesignSystem.textPrimary,
                          size: 16,
                        ),
                      ],
                    ),
                    const SizedBox(height: DesignSystem.spacing4),
                    Text(
                      timer.description.isNotEmpty 
                          ? timer.description 
                          : 'Click play to start tracking time for this task',
                      style: DesignSystem.bodyMedium.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: DesignSystem.spacing4),
                    Text(
                      'Read More',
                      style: DesignSystem.bodyMedium.copyWith(
                        color: DesignSystem.textPrimary,
                        fontSize: 12,

                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDummyCurrentTimerCard() {
    return Container(
      padding: const EdgeInsets.all(DesignSystem.spacing16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E3A8A), // Dark blue background
        borderRadius: BorderRadius.circular(DesignSystem.radius12),
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Date and Start Time
          Row(
            children: [
              Text(
                'Monday',
                style: DesignSystem.bodyMedium.copyWith(
                  color: DesignSystem.textPrimary,
                ),
              ),
              const SizedBox(width: DesignSystem.spacing8),
              Text(
                '17.07.2023',
                style: DesignSystem.bodyMedium.copyWith(
                  color: DesignSystem.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: DesignSystem.spacing4),
          Text(
            'Start Time 10:00',
            style: DesignSystem.bodyMedium.copyWith(
              color: DesignSystem.textPrimary,
            ),
          ),
          const SizedBox(height: DesignSystem.spacing16),
          
          // Timer Display and Controls
          Row(
            children: [
              Expanded(
                child: Text(
                  '00:00:00',
                  style: DesignSystem.displayLarge.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Row(
                children: [
                  // Stop Button - Dark blue circle with white square
                  GestureDetector(
                    onTap: () {
                      // Stop button is disabled for dummy timer
                    },
                    child: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E3A8A),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                      child: Icon(
                        Icons.stop,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ),
                  const SizedBox(width: DesignSystem.spacing12),
                  // Pause/Play Button - White circle with dark blue icon
                  GestureDetector(
                    onTap: () {
                      // Create a new timer for this task
                      final task = context.read<DataProvider>().getTaskById(widget.taskId);
                      final newTimer = Timer(
                        id: DateTime.now().millisecondsSinceEpoch.toString(),
                        taskId: widget.taskId,
                        projectId: task?.projectId ?? '',
                        description: '',
                        createdAt: DateTime.now(),
                        startedAt: DateTime.now(),
                        status: TimerStatus.running,
                      );
                      context.read<TimerProvider>().addTimer(newTimer);
                    },
                    child: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                      child: Icon(
                        Icons.play_arrow,
                        color: const Color(0xFF1E3A8A),
                        size: 24,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: DesignSystem.spacing16),
          
          // Separator line
          Container(
            height: 1,
            color: Colors.white.withOpacity(0.2),
          ),
          const SizedBox(height: DesignSystem.spacing16),
          
          // Description
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Description',
                          style: DesignSystem.bodyMedium.copyWith(
                            color: DesignSystem.textPrimary,
                          ),
                        ),
                        const SizedBox(width: DesignSystem.spacing8),
                        Icon(
                          Icons.edit,
                          color: DesignSystem.textPrimary,
                          size: 16,
                        ),
                      ],
                    ),
                    const SizedBox(height: DesignSystem.spacing4),
                    Text(
                      'No active timer. Click play to start tracking time for this task.',
                      style: DesignSystem.bodyMedium.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: DesignSystem.spacing4),
                    Text(
                      'Read More',
                      style: DesignSystem.bodyMedium.copyWith(
                        color: DesignSystem.primary,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCompletedTimerCard(Timer timer) {
    return _buildExpandableCompletedTimerCard(timer);
  }

  Widget _buildExpandableCompletedTimerCard(Timer timer) {
    return StatefulBuilder(
      builder: (context, setState) {
        bool isExpanded = false;
        
        return Container(
          margin: const EdgeInsets.only(bottom: DesignSystem.spacing12),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.08),
            borderRadius: BorderRadius.circular(DesignSystem.radius12),
            border: Border.all(
              color: Colors.white.withOpacity(0.2),
              width: 1,
            ),
          ),
          child: Column(
            children: [
              // Main Timer Info
              GestureDetector(
                onTap: () {
                  setState(() {
                    isExpanded = !isExpanded;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(DesignSystem.spacing16),
                  child: Row(
                    children: [
                      // Completion Icon
                      Container(
                        width: 25,
                        height: 25,
                        decoration: BoxDecoration(
                          color: DesignSystem.textPrimary,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(
                          Icons.check,
                          color: DesignSystem.primary,
                          size: 15,
                        ),
                      ),
                      const SizedBox(width: DesignSystem.spacing12),
                      
                      // Timer Details
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  _getDayOfWeek(timer.completedAt ?? DateTime.now()),
                                  style: DesignSystem.bodyMedium.copyWith(
                                    color: DesignSystem.textPrimary,
                                    fontSize: 12,
                                  ),
                                ),
                               
                              ],
                            ),
                            const SizedBox(height: DesignSystem.spacing4),

                                Text(
                                  _formatDate(timer.completedAt ?? DateTime.now()),
                                  style: DesignSystem.bodyMedium.copyWith(
                                    color: DesignSystem.textPrimary,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(width: DesignSystem.spacing8),
                            Text(
                              'Start Time ${_formatTime(timer.startedAt ?? DateTime.now())}',
                              style: DesignSystem.bodyMedium.copyWith(
                                color: DesignSystem.textPrimary,
                              ),
                            ),
                            if (timer.description.isNotEmpty) ...[
                              const SizedBox(height: DesignSystem.spacing8),
                          
                              const SizedBox(height: DesignSystem.spacing8),
                              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      timer.description,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: DesignSystem.bodyMedium.copyWith(
                                        color: DesignSystem.textPrimary,
                                      ),
                                    ),
                                  ),
                                  // Icon(
                                  //   Icons.edit,
                                  //   color: DesignSystem.textPrimary,
                                  //   size: 16,
                                  // ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),
                      
                      // Duration
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: DesignSystem.spacing12,
                          vertical: DesignSystem.spacing8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(DesignSystem.radius32),
                        ),
                        child: Text(
                          _formatDuration(timer.totalTime),
                          style: DesignSystem.bodyMedium.copyWith(
                            color: DesignSystem.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      
                  
                    ],
                  ),
                ),
              ),
              
              // Expanded Content
              if (isExpanded) ...[
                Container(
                  height: 1,
                  color: Colors.white.withOpacity(0.2),
                ),
                Container(
                  padding: const EdgeInsets.all(DesignSystem.spacing16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Details',
                        style: DesignSystem.bodyMedium.copyWith(
                          color: DesignSystem.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: DesignSystem.spacing12),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                                                 Text(
                                   'Completed at',
                                   style: DesignSystem.bodyMedium.copyWith(
                                     color: DesignSystem.textPrimary,
                                     fontSize: 12,
                                   ),
                                 ),
                                const SizedBox(height: DesignSystem.spacing4),
                                Text(
                                  _formatDateTime(timer.completedAt ?? DateTime.now()),
                                  style: DesignSystem.bodyMedium.copyWith(
                                    color: DesignSystem.textPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                                                 Text(
                                   'Total time',
                                   style: DesignSystem.bodyMedium.copyWith(
                                     color: DesignSystem.textPrimary,
                                     fontSize: 12,
                                   ),
                                 ),
                                const SizedBox(height: DesignSystem.spacing4),
                                Text(
                                  _formatDuration(timer.totalTime),
                                  style: DesignSystem.bodyMedium.copyWith(
                                    color: DesignSystem.textPrimary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      if (timer.description.isNotEmpty) ...[
                        const SizedBox(height: DesignSystem.spacing16),
                        Text(
                          'Description',
                          style: DesignSystem.bodyMedium.copyWith(
                            color: DesignSystem.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: DesignSystem.spacing8),
                        Text(
                          timer.description,
                          style: DesignSystem.bodyMedium.copyWith(
                            color: DesignSystem.textPrimary,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  Widget _buildDummyCompletedTimerCard() {
    return Container(
      margin: const EdgeInsets.only(bottom: DesignSystem.spacing12),
      padding: const EdgeInsets.all(DesignSystem.spacing16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(DesignSystem.radius12),
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          // Completion Icon
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: DesignSystem.primary,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              Icons.check,
              color: DesignSystem.textPrimary,
              size: 20,
            ),
          ),
          const SizedBox(width: DesignSystem.spacing12),
          
          // Timer Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Sunday',
                      style: DesignSystem.bodyMedium.copyWith(
                        color: DesignSystem.textPrimary,
                      ),
                    ),
                    const SizedBox(width: DesignSystem.spacing8),
                    Text(
                      '16.06.2023',
                      style: DesignSystem.bodyMedium.copyWith(
                        color: DesignSystem.textPrimary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: DesignSystem.spacing4),
                Text(
                  'Start Time 10:00',
                  style: DesignSystem.bodyMedium.copyWith(
                    color: DesignSystem.textPrimary,
                  ),
                ),
                const SizedBox(height: DesignSystem.spacing8),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'As a user, I would like to be able to buy a subscription, this would allow me to get a discount on the products and on the second stage of diagnosis',
                        style: DesignSystem.bodyMedium.copyWith(
                          color: DesignSystem.textPrimary,
                        ),
                      ),
                    ),
                    Icon(
                      Icons.edit,
                      color: DesignSystem.textPrimary,
                      size: 16,
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          // Duration
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: DesignSystem.spacing12,
              vertical: DesignSystem.spacing8,
            ),
            decoration: BoxDecoration(
              color: DesignSystem.primary.withOpacity(0.2),
              borderRadius: BorderRadius.circular(DesignSystem.radius8),
            ),
            child: Text(
              '08:00',
              style: DesignSystem.bodyMedium.copyWith(
                color: DesignSystem.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(DesignSystem.spacing32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.08),
                borderRadius: BorderRadius.circular(DesignSystem.radius16),
              ),
              child: Icon(
                Icons.timer_outlined,
                size: 48,
                color: DesignSystem.textPrimary,
              ),
            ),
            const SizedBox(height: DesignSystem.spacing24),
            Text(
              'No timers yet',
              style: DesignSystem.headlineMedium.copyWith(
                color: DesignSystem.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: DesignSystem.spacing12),
            Text(
              'Start tracking time for this task',
              style: DesignSystem.bodyLarge.copyWith(
                color: DesignSystem.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: DesignSystem.spacing32),
            GestureDetector(
              onTap: () => context.go('/create?taskId=${widget.taskId}'),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: DesignSystem.spacing16,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.10),
                  borderRadius: BorderRadius.circular(DesignSystem.radius12),
                ),
                child: Center(
                  child: Text(
                    'Start Timer',
                    style: DesignSystem.bodyLarge.copyWith(
                      fontWeight: FontWeight.w600,
                      color: DesignSystem.textPrimary,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailsTab() {
    return Consumer<DataProvider>(
      builder: (context, dataProvider, child) {
        final task = dataProvider.getTaskById(widget.taskId);
        final project = task != null ? dataProvider.getProjectById(task.projectId) : null;

        if (task == null || project == null) {
          return const Center(
            child: Text('Task not found'),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(DesignSystem.spacing16),
          child: Column(
            children: [
              // Project Details Card
              Container(
                padding: const EdgeInsets.all(DesignSystem.spacing16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(DesignSystem.radius12),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.2),
                    width: 1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Yellow line indicator
                    Row(
                      children: [
                       
                        const SizedBox(width: DesignSystem.spacing12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Project',
                                style: DesignSystem.bodyMedium.copyWith(
                                  color: DesignSystem.textPrimary,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: DesignSystem.spacing4),
                              Row(
                                children: [
                                    Container(
                          width: 2,
                          height: 14,
                          decoration: BoxDecoration(
                            color: DesignSystem.projectYellowLight,
                            borderRadius: BorderRadius.circular(DesignSystem.radius12),
                          ),
                        ),
                        const SizedBox(width: DesignSystem.spacing8),
                                  Text(
                                    project.name,
                                    style: DesignSystem.bodyLarge.copyWith(
                                      color: DesignSystem.textPrimary,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: DesignSystem.spacing12),
                              Text(
                                'Deadline',
                                style: DesignSystem.bodyMedium.copyWith(
                                  color: DesignSystem.textPrimary,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: DesignSystem.spacing4),
                              Text(
                                task.deadline != null 
                                    ? _formatDate(task.deadline!)
                                    : 'No deadline set',
                                style: DesignSystem.headlineMedium.copyWith(
                                  color: DesignSystem.textPrimary,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: DesignSystem.spacing12),
                              Text(
                                'Assigned to',
                                style: DesignSystem.bodyMedium.copyWith(
                                  color: DesignSystem.textPrimary,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: DesignSystem.spacing4),
                              Text(
                                task.assignedTo ?? 'Unassigned',
                                style: DesignSystem.headlineMedium.copyWith(
                                  color: DesignSystem.textPrimary,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              

           
              const SizedBox(height: DesignSystem.spacing16),
              
              // Description Card
              Container(
                padding: const EdgeInsets.all(DesignSystem.spacing16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(DesignSystem.radius12),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.2),
                    width: 1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Description',
                      style: DesignSystem.bodyMedium.copyWith(
                        color: DesignSystem.textPrimary,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: DesignSystem.spacing8),
                    Text(
                      (task.description?.isNotEmpty == true) 
                          ? task.description! 
                          : 'As a user, I would like to be able to buy a subscription, this would allow me to get a discount on the products and on the second stage of diagnosis',
                      style: DesignSystem.bodyLarge.copyWith(
                        color: DesignSystem.textPrimary,

                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes % 60;
    final seconds = duration.inSeconds % 60;
    
    if (hours > 0) {
      return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
    } else {
      return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
    }
  }

  String _getDayOfWeek(DateTime date) {
    const days = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    return days[date.weekday - 1];
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}.${date.month.toString().padLeft(2, '0')}.${date.year}';
  }

  String _formatTime(DateTime date) {
    return '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }

  String _formatDateTime(DateTime date) {
    return '${_formatDate(date)} ${_formatTime(date)}';
  }
} 