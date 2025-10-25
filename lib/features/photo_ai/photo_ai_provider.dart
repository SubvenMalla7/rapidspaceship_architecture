/// Photo AI provider for state management
library;

import 'dart:io';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'photo_ai_service.dart';

/// Photo AI state
class PhotoAIState {
  final bool isLoading;
  final String? error;
  final File? originalImage;
  final File? processedImage;
  final Map<String, dynamic> metadata;
  final List<String> availableStyles;
  
  const PhotoAIState({
    this.isLoading = false,
    this.error,
    this.originalImage,
    this.processedImage,
    this.metadata = const {},
    this.availableStyles = const [
      'vintage',
      'modern',
      'artistic',
      'black_white',
      'sepia',
    ],
  });
  
  PhotoAIState copyWith({
    bool? isLoading,
    String? error,
    File? originalImage,
    File? processedImage,
    Map<String, dynamic>? metadata,
    List<String>? availableStyles,
  }) {
    return PhotoAIState(
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      originalImage: originalImage ?? this.originalImage,
      processedImage: processedImage ?? this.processedImage,
      metadata: metadata ?? this.metadata,
      availableStyles: availableStyles ?? this.availableStyles,
    );
  }
}

/// Photo AI provider
final photoAIProvider = StateNotifierProvider<PhotoAINotifier, PhotoAIState>((ref) {
  return PhotoAINotifier();
});

/// Photo AI notifier
class PhotoAINotifier extends StateNotifier<PhotoAIState> {
  final PhotoAIService _photoAIService = TensorFlowPhotoAIService();
  
  PhotoAINotifier() : super(const PhotoAIState());
  
  Future<void> loadImage(File image) async {
    state = state.copyWith(
      originalImage: image,
      processedImage: null,
      error: null,
    );
  }
  
  Future<void> enhanceImage() async {
    if (state.originalImage == null) return;
    
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final result = await _photoAIService.enhanceImage(state.originalImage!);
      
      if (result.error != null) {
        state = state.copyWith(
          isLoading: false,
          error: result.error,
        );
      } else {
        state = state.copyWith(
          isLoading: false,
          processedImage: result.processedImage,
          metadata: result.metadata,
        );
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to enhance image: $e',
      );
    }
  }
  
  Future<void> removeBackground() async {
    if (state.originalImage == null) return;
    
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final result = await _photoAIService.removeBackground(state.originalImage!);
      
      if (result.error != null) {
        state = state.copyWith(
          isLoading: false,
          error: result.error,
        );
      } else {
        state = state.copyWith(
          isLoading: false,
          processedImage: result.processedImage,
          metadata: result.metadata,
        );
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to remove background: $e',
      );
    }
  }
  
  Future<void> applyStyle(String style) async {
    if (state.originalImage == null) return;
    
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final result = await _photoAIService.applyStyle(state.originalImage!, style);
      
      if (result.error != null) {
        state = state.copyWith(
          isLoading: false,
          error: result.error,
        );
      } else {
        state = state.copyWith(
          isLoading: false,
          processedImage: result.processedImage,
          metadata: result.metadata,
        );
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to apply style: $e',
      );
    }
  }
  
  Future<void> upscaleImage() async {
    if (state.originalImage == null) return;
    
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final result = await _photoAIService.upscaleImage(state.originalImage!);
      
      if (result.error != null) {
        state = state.copyWith(
          isLoading: false,
          error: result.error,
        );
      } else {
        state = state.copyWith(
          isLoading: false,
          processedImage: result.processedImage,
          metadata: result.metadata,
        );
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to upscale image: $e',
      );
    }
  }
  
  Future<void> generateVariations() async {
    if (state.originalImage == null) return;
    
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      final result = await _photoAIService.generateVariations(state.originalImage!);
      
      if (result.error != null) {
        state = state.copyWith(
          isLoading: false,
          error: result.error,
        );
      } else {
        state = state.copyWith(
          isLoading: false,
          processedImage: result.processedImage,
          metadata: result.metadata,
        );
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to generate variations: $e',
      );
    }
  }
  
  void clearResults() {
    state = state.copyWith(
      processedImage: null,
      metadata: {},
      error: null,
    );
  }
}
