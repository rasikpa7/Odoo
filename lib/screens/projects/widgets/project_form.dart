import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../models/project.dart';
import '../../../providers/data_provider.dart';
import '../../../theme/design_system.dart';

class ProjectForm extends StatefulWidget {
  const ProjectForm({super.key});

  @override
  State<ProjectForm> createState() => _ProjectFormState();
}

class _ProjectFormState extends State<ProjectForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  String? _selectedColor;
  bool _isFavorite = false;

  final List<Map<String, String>> _colors = [
    {'name': 'White', 'hex': '#FFFFFF'},
    {'name': 'Green', 'hex': '#4CAF50'},
    {'name': 'Red', 'hex': '#F44336'},
    {'name': 'Yellow', 'hex': '#FFEB3B'},
    {'name': 'Orange', 'hex': '#FF9800'},
    {'name': 'Light Blue', 'hex': '#03A9F4'},
    {'name': 'Medium Blue', 'hex': '#2196F3'},
    {'name': 'Dark Blue', 'hex': '#1976D2'},
    {'name': 'Purple', 'hex': '#9C27B0'},
    {'name': 'Dark Purple', 'hex': '#673AB7'},
    {'name': 'Fuchsia', 'hex': '#E91E63'},
    {'name': 'Salmon Pink', 'hex': '#FF6B6B'},
  ];

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _createProject() {
    if (_formKey.currentState!.validate()) {
      print('ProjectForm: Creating project with name: ${_nameController.text.trim()}');
      print('ProjectForm: Selected color: $_selectedColor');
      print('ProjectForm: Is favorite: $_isFavorite');
      
      // Use default color if none selected
      final colorToUse = _selectedColor ?? '#2196F3'; // Default to Medium Blue
      
      final project = Project.create(
        name: _nameController.text.trim(),
        type: 'local',
        color: colorToUse,
        isFavorite: _isFavorite,
      );

      print('ProjectForm: Created project with ID: ${project.id}');
      print('ProjectForm: Project details - Name: ${project.name}, Color: ${project.color}, Type: ${project.type}');
      
      context.read<DataProvider>().addProject(project);
      
      print('ProjectForm: Project added to DataProvider');
      print('ProjectForm: Total projects now: ${context.read<DataProvider>().projects.length}');
      
      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Project "${project.name}" created successfully!'),
          backgroundColor: DesignSystem.surface,
          duration: const Duration(seconds: 2),
        ),
      );
      
      context.go('/');
    } else {
      print('ProjectForm: Form validation failed');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please fill in all required fields'),
          backgroundColor: DesignSystem.warning,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Project Name Field
          TextFormField(
            controller: _nameController,
            decoration: InputDecoration(
              labelText: 'Project Name',
              labelStyle: DesignSystem.bodyLarge.copyWith(
                color: DesignSystem.textSecondary,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(DesignSystem.radius8),
                borderSide: BorderSide(
                  color: DesignSystem.surfaceLight.withOpacity(0.3),
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(DesignSystem.radius8),
                borderSide: BorderSide(
                  color: DesignSystem.surfaceLight.withOpacity(0.3),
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
            style: DesignSystem.bodyLarge.copyWith(
              color: DesignSystem.textPrimary,
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Project name is required';
              }
              if (value.trim().length < 3) {
                return 'Project name must be at least 3 characters';
              }
              return null;
            },
          ),
          
          const SizedBox(height: DesignSystem.spacing24),
          
          // Color Selection
          Text(
            'Color',
            style: DesignSystem.bodyLarge.copyWith(
              color: DesignSystem.textPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: DesignSystem.spacing12),
          Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: DesignSystem.surfaceLight.withOpacity(0.3),
              ),
              borderRadius: BorderRadius.circular(DesignSystem.radius8),
            ),
            child: DropdownButtonFormField<String>(
              value: _selectedColor,
              decoration: InputDecoration(
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: DesignSystem.spacing16,
                  vertical: DesignSystem.spacing12,
                ),
                filled: true,
                fillColor: DesignSystem.surfaceLight.withOpacity(0.1),
              ),
              hint: Text(
                'Select a color',
                style: DesignSystem.bodyLarge.copyWith(
                  color: DesignSystem.textSecondary,
                ),
              ),
              items: _colors.map<DropdownMenuItem<String>>((color) {
                return DropdownMenuItem<String>(
                  value: color['hex'],
                  child: Row(
                    children: [
                      Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color: Color(int.parse(color['hex']!.replaceAll('#', '0xFF'))),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: DesignSystem.spacing12),
                      Text(
                        color['name']!,
                        style: DesignSystem.bodyLarge.copyWith(
                          color: DesignSystem.textPrimary,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedColor = value;
                });
              },
            ),
          ),
          
          const SizedBox(height: DesignSystem.spacing24),
          
          // Make Favorite Toggle
          Row(
            children: [
              Checkbox(
                value: _isFavorite,
                onChanged: (value) {
                  setState(() {
                    _isFavorite = value ?? false;
                  });
                },
                activeColor: DesignSystem.primary,
              ),
              Expanded(
                child: Text(
                  'Make Favorite',
                  style: DesignSystem.bodyLarge.copyWith(
                    color: DesignSystem.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          
          const SizedBox(height: DesignSystem.spacing32),
          
          // Create Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _createProject,
              style: ElevatedButton.styleFrom(
                backgroundColor: DesignSystem.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: DesignSystem.spacing16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(DesignSystem.radius12),
                ),
              ),
              child: Text(
                'Create Project',
                style: DesignSystem.bodyLarge.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
} 