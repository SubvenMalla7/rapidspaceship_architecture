/// PhotoAI Pro - Home Page
/// Main page for the PhotoAI Pro app
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rapidship_architecture/core/app_config.dart';
import '../../../../features/photo_ai/photo_ai_provider.dart';
import '../../../../features/shared_widgets/loading_widget.dart';


class PhotoAIHomePage extends ConsumerWidget {
  const PhotoAIHomePage({super.key});
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final photoAIState = ref.watch(photoAIProvider);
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
                        Icons.photo_camera,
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
              
              // Image Processing Section
              if (photoAIState.originalImage != null) ...[
                Card(
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Image Processing',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        
                        // Action Buttons
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _buildActionButton(
                              context,
                              'Enhance',
                              Icons.auto_fix_high,
                              () => ref.read(photoAIProvider.notifier).enhanceImage(),
                              photoAIState.isLoading,
                            ),
                            _buildActionButton(
                              context,
                              'Remove BG',
                              Icons.auto_fix_high,
                              () => ref.read(photoAIProvider.notifier).removeBackground(),
                              photoAIState.isLoading,
                            ),
                            _buildActionButton(
                              context,
                              'Upscale',
                              Icons.zoom_in,
                              () => ref.read(photoAIProvider.notifier).upscaleImage(),
                              photoAIState.isLoading,
                            ),
                            _buildActionButton(
                              context,
                              'Variations',
                              Icons.auto_awesome,
                              () => ref.read(photoAIProvider.notifier).generateVariations(),
                              photoAIState.isLoading,
                            ),
                          ],
                        ),
                        
                        // Style Selection
                        if (photoAIState.availableStyles.isNotEmpty) ...[
                          const SizedBox(height: 16),
                          Text(
                            'Apply Style:',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            children: photoAIState.availableStyles.map((style) {
                              return ElevatedButton(
                                onPressed: photoAIState.isLoading
                                    ? null
                                    : () => ref.read(photoAIProvider.notifier).applyStyle(style),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Color(appInfo.primaryColor).withOpacity(0.1),
                                  foregroundColor: Color(appInfo.primaryColor),
                                ),
                                child: Text(style.replaceAll('_', ' ').toUpperCase()),
                              );
                            }).toList(),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
              
              // Loading State
              if (photoAIState.isLoading)
                const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: LoadingWidget(
                    message: 'Processing your image...',
                  ),
                ),
              
              
                
              
              // Empty State
              if (photoAIState.originalImage == null && !photoAIState.isLoading)
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.photo_library,
                          size: 64,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No Image Selected',
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Tap the camera button to select an image',
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showImagePicker(context, ref),
        backgroundColor: Color(appInfo.primaryColor),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.photo_camera),
        label: const Text('Select Image'),
      ),
    );
  }
  
  Widget _buildActionButton(
    BuildContext context,
    String label,
    IconData icon,
    VoidCallback onPressed,
    bool isLoading,
  ) {
    return ElevatedButton.icon(
      onPressed: isLoading ? null : onPressed,
      icon: Icon(icon),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: Color(AppConfig.getAppInfo().primaryColor),
        foregroundColor: Colors.white,
      ),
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
}
