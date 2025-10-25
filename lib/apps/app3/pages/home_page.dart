/// AI Creator Suite - Home Page
/// Main page for the AI Creator Suite app (includes both photo and video AI)
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../features/photo_ai/photo_ai_provider.dart';
import '../../../../features/video_ai/video_ai_provider.dart';
import '../../../../features/shared_widgets/loading_widget.dart';
import '../../../../features/shared_widgets/error_widget.dart' as shared;
import 'package:rapidship_architecture/core/app_config.dart';

class AICreatorHomePage extends ConsumerWidget {
  const AICreatorHomePage({super.key});
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final photoAIState = ref.watch(photoAIProvider);
    final videoAIState = ref.watch(videoAIProvider);
    final appInfo = AppConfig.getAppInfo();
    
    return Scaffold(
      appBar: AppBar(
        title: Text(appInfo.name),
        backgroundColor: Color(appInfo.primaryColor),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(appInfo.primaryColor).withOpacity(0.1),
              Colors.white,
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Welcome Section
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Icon(
                        Icons.auto_awesome,
                        size: 48,
                        color: Color(appInfo.primaryColor),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Welcome to ${appInfo.name}',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        appInfo.description,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.grey[600],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Feature Selection
              Row(
                children: [
                  Expanded(
                    child: _buildFeatureCard(
                      context,
                      'Photo AI',
                      Icons.photo_camera,
                      'Enhance, edit, and transform your photos',
                      () => _showPhotoAISection(context, ref),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildFeatureCard(
                      context,
                      'Video AI',
                      Icons.videocam,
                      'Process, stabilize, and enhance videos',
                      () => _showVideoAISection(context, ref),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 24),
              
              // Quick Actions
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Quick Actions',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _buildQuickActionButton(
                            context,
                            'Take Photo',
                            Icons.camera_alt,
                            () => _showImagePicker(context, ref),
                          ),
                          _buildQuickActionButton(
                            context,
                            'Record Video',
                            Icons.videocam,
                            () => _showVideoPicker(context, ref),
                          ),
                          _buildQuickActionButton(
                            context,
                            'Gallery',
                            Icons.photo_library,
                            () => _showGallery(context),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              
              // Loading States
              if (photoAIState.isLoading || videoAIState.isLoading)
                const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: LoadingWidget(
                    message: 'Processing your content...',
                  ),
                ),
              
              // Error States
              if (photoAIState.error != null)
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: shared.ErrorWidget(
                    message: photoAIState.error!,
                    onRetry: () => ref.read(photoAIProvider.notifier).clearResults(),
                  ),
                ),
              
              if (videoAIState.error != null)
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: shared.ErrorWidget(
                    message: videoAIState.error!,
                    onRetry: () => ref.read(videoAIProvider.notifier).clearResults(),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildFeatureCard(
    BuildContext context,
    String title,
    IconData icon,
    String description,
    VoidCallback onTap,
  ) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Icon(
                icon,
                size: 32,
                color: Color(AppConfig.getAppInfo().primaryColor),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildQuickActionButton(
    BuildContext context,
    String label,
    IconData icon,
    VoidCallback onPressed,
  ) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(AppConfig.getAppInfo().primaryColor),
        foregroundColor: Colors.white,
      ),
    );
  }
  
  void _showPhotoAISection(BuildContext context, WidgetRef ref) {
    // Navigate to photo AI section
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Photo AI section - to be implemented')),
    );
  }
  
  void _showVideoAISection(BuildContext context, WidgetRef ref) {
    // Navigate to video AI section
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Video AI section - to be implemented')),
    );
  }
  
  void _showImagePicker(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Take Photo'),
              onTap: () {
                Navigator.pop(context);
                // Implement camera functionality
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Choose from Gallery'),
              onTap: () {
                Navigator.pop(context);
                // Implement gallery picker
              },
            ),
          ],
        ),
      ),
    );
  }
  
  void _showVideoPicker(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.videocam),
              title: const Text('Record Video'),
              onTap: () {
                Navigator.pop(context);
                // Implement camera recording
              },
            ),
            ListTile(
              leading: const Icon(Icons.video_library),
              title: const Text('Choose from Gallery'),
              onTap: () {
                Navigator.pop(context);
                // Implement gallery picker
              },
            ),
          ],
        ),
      ),
    );
  }
  
  void _showGallery(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Gallery - to be implemented')),
    );
  }
}
