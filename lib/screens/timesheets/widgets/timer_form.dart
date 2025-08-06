import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../models/timer.dart';
import '../../../models/task.dart';
import '../../../providers/timer_provider.dart';
import '../../../providers/data_provider.dart';
import '../../../theme/design_system.dart';

class TimerForm extends StatefulWidget {
  const TimerForm({super.key});

  @override
  State<TimerForm> createState() => _TimerFormState();
}

class _TimerFormState extends State<TimerForm> {
  final _formKey = GlobalKey<FormState>();
  final _descriptionController = TextEditingController();
  String? _selectedProjectId;
  String? _selectedTaskId;
  bool _isFavorite = false;

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  void _createTimer() {
    if (_formKey.currentState!.validate() && 
        _selectedProjectId != null && 
        _selectedTaskId != null) {
      
      final timer = Timer.create(
        description: _descriptionController.text.trim(),
        projectId: _selectedProjectId!,
        taskId: _selectedTaskId!,
        isFavorite: _isFavorite,
      );

      context.read<TimerProvider>().addTimer(timer);
      context.go('/');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
    
          // Project Dropdown
          Consumer<DataProvider>(
            builder: (context, dataProvider, child) {
              final projects = dataProvider.projects;
              
              return Container(
                margin: const EdgeInsets.only(bottom: DesignSystem.spacing16),
                child: Theme(
                  data: Theme.of(context).copyWith(
                    canvasColor: DesignSystem.surface,
                  ),
                  child: DropdownButtonHideUnderline(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: DesignSystem.spacing12,
                        vertical: DesignSystem.spacing8,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.white.withOpacity(0.18),
                        ),
                        borderRadius: BorderRadius.circular(DesignSystem.radius8),
                        color: DesignSystem.surfaceLight.withOpacity(0.1),
                      ),
                      child: DropdownButton<String>(
                        value: _selectedProjectId,
                        style: DesignSystem.bodyLarge.copyWith(
                          color: DesignSystem.textPrimary,
                        ),
                        dropdownColor: DesignSystem.surface,
                        hint: Text(
                          'Select Project',
                          style: DesignSystem.bodyLarge.copyWith(
                            color: DesignSystem.textSecondary,
                          ),
                        ),
                        items: projects.map<DropdownMenuItem<String>>((project) {
                          return DropdownMenuItem<String>(
                            value: project.id,
                            child: Text(
                              project.name,
                              style: DesignSystem.bodyLarge.copyWith(
                                color: DesignSystem.textPrimary,
                              ),
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedProjectId = value;
                            _selectedTaskId = null; // Reset task selection
                          });
                        },
                        icon: Icon(
                          Icons.keyboard_arrow_down,
                          color: DesignSystem.textPrimary,
                          size: 24,
                        ),
                        isExpanded: true,
                        menuMaxHeight: 300,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),

          // Task Dropdown
          Consumer<DataProvider>(
            builder: (context, dataProvider, child) {
              final tasks = _selectedProjectId != null 
                  ? dataProvider.getTasksByProjectId(_selectedProjectId!)
                  : <Task>[];

              return Container(
                margin: const EdgeInsets.only(bottom: DesignSystem.spacing16),
                child: Theme(
                  data: Theme.of(context).copyWith(
                    canvasColor: DesignSystem.surface,
                  ),
                  child: DropdownButtonHideUnderline(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: DesignSystem.spacing12,
                        vertical: DesignSystem.spacing8,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.white.withOpacity(0.18),
                        ),
                        borderRadius: BorderRadius.circular(DesignSystem.radius8),
                        color: DesignSystem.surfaceLight.withOpacity(0.1),
                      ),
                      child: DropdownButton<String>(
                        value: _selectedTaskId,
                        style: DesignSystem.bodyLarge.copyWith(
                          color: DesignSystem.textPrimary,
                        ),
                        dropdownColor: DesignSystem.surface,
                        hint: Text(
                          'Select Task',
                          style: DesignSystem.bodyLarge.copyWith(
                            color: DesignSystem.textSecondary,
                          ),
                        ),
                        items: tasks.map<DropdownMenuItem<String>>((task) {
                          return DropdownMenuItem<String>(
                            value: task.id,
                            child: Text(
                              task.name,
                              style: DesignSystem.bodyLarge.copyWith(
                                color: DesignSystem.textPrimary,
                              ),
                            ),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedTaskId = value;
                          });
                        },
                        icon: Icon(
                          Icons.keyboard_arrow_down,
                          color: DesignSystem.textPrimary,
                          size: 24,
                        ),
                        isExpanded: true,
                        menuMaxHeight: 300,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          // Description TextField
                Container(
            margin: const EdgeInsets.only(bottom: DesignSystem.spacing16),
            child: TextFormField(
              controller: _descriptionController,
              style: DesignSystem.bodyLarge.copyWith(
                color: DesignSystem.textPrimary,
              ),
              decoration: InputDecoration(
                labelText: 'Description',
                labelStyle: DesignSystem.bodyLarge.copyWith(
                  color: DesignSystem.textPrimary,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(DesignSystem.radius8),
                  borderSide: BorderSide(
                    color: Colors.white.withOpacity(0.18),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(DesignSystem.radius8),
                  borderSide: BorderSide(
                    color: Colors.white.withOpacity(0.18),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(DesignSystem.radius8),
                  borderSide: BorderSide(
                    color: DesignSystem.primary,
                  ),
                ),
                filled: true,
                fillColor: DesignSystem.surfaceLight.withOpacity(0.1),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a description';
                }
                if (value.trim().length < 3) {
                  return 'Description must be at least 3 characters';
                }
                return null;
              },
            ),
          ),

          // Favorite Toggle
          Container(
            margin: const EdgeInsets.only(bottom: DesignSystem.spacing24),
            child: Row(
              children: [
                Checkbox(
                  value: _isFavorite,
                  onChanged: (value) {
                    setState(() {
                      _isFavorite = value ?? false;
                    });
                  },
                  activeColor: DesignSystem.primary,
                  checkColor: DesignSystem.textPrimary,
                ),
                const SizedBox(width: DesignSystem.spacing8),
                Text(
                  'Make Favorite',
                  style: DesignSystem.bodyLarge.copyWith(
                    color: DesignSystem.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 270),

          // Create Button
          // SizedBox(

             GestureDetector(
              onTap: _createTimer,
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
                    'Create Timer',
                    style: DesignSystem.bodyLarge.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                         ),
             ),
        ],
      ),
    );
  }
} 