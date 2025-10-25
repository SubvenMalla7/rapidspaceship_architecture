/// VideoAI Studio - Home Page
/// Main page for the VideoAI Studio app
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../features/video_ai/video_ai_provider.dart';
import '../../../../features/shared_widgets/loading_widget.dart';
import '../../../../features/shared_widgets/error_widget.dart' as shared;
import 'package:rapidship_architecture/core/app_config.dart';

class VideoAIHomePage extends ConsumerWidget {
  const VideoAIHomePage({super.key});
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
                        Icons.videocam,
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
              
              // Video Processing Section
              if (videoAIState.originalVideo != null) ...[
                Card(
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Video Processing',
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
                              () => ref.read(videoAIProvider.notifier).enhanceVideo(),
                              videoAIState.isLoading,
                            ),
                            _buildActionButton(
                              context,
                              'Stabilize',
                              Icons.video_stable,
                              () => ref.read(videoAIProvider.notifier).stabilizeVideo(),
                              videoAIState.isLoading,
                            ),
                            _buildActionButton(
                              context,
                              'Compress',
                              Icons.compress,
                              () => ref.read(videoAIProvider.notifier).compressVideo(80),
                              videoAIState.isLoading,
                            ),
                            _buildActionButton(
                              context,
                              'Thumbnail',
                              Icons.image,
                              () => ref.read(videoAIProvider.notifier).generateThumbnail(),
                              videoAIState.isLoading,
                            ),
                          ],
                        ),
                        
                        // Filter Selection
                        if (videoAIState.availableFilters.isNotEmpty) ...[
                          const SizedBox(height: 16),
                          Text(
                            'Apply Filter:',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            children: videoAIState.availableFilters.map((filter) {
                              return ElevatedButton(
                                onPressed: videoAIState.isLoading
                                    ? null
                                    : () => ref.read(videoAIProvider.notifier).applyFilter(filter),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Color(appInfo.primaryColor).withOpacity(0.1),
                                  foregroundColor: Color(appInfo.primaryColor),
                                ),
                                child: Text(filter.replaceAll('_', ' ').toUpperCase()),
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
              if (videoAIState.isLoading)
                const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: LoadingWidget(
                    message: 'Processing your video...',
                  ),
                ),
              
              // Error State
              if (videoAIState.error != null)
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: shared.ErrorWidget(
                    message: videoAIState.error!,
                    onRetry: () => ref.read(videoAIProvider.notifier).clearResults(),
                  ),
                ),
              
              // Empty State
              if (videoAIState.originalVideo == null && !videoAIState.isLoading)
                Expanded(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.video_library,
                          size: 64,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No Video Selected',
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Tap the camera button to select a video',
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
        onPressed: () => _showVideoPicker(context, ref),
        backgroundColor: Color(appInfo.primaryColor),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.videocam),
        label: const Text('Select Video'),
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
}
