import 'dart:developer' as developer;

import 'package:assignment_task/models/reel_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

class ReelsController extends GetxController {
  static const String _logName = 'ReelsController';
  static const String _collection = 'reels';
  static const int _preloadAhead = 3;

  final RxList<ReelModel> reels = <ReelModel>[].obs;
  final RxMap<int, VideoPlayerController> videoControllers =
      <int, VideoPlayerController>{}.obs;
  final RxInt currentIndex = 0.obs;
  final RxBool isLoading = true.obs;
  final RxString errorMessage = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchVideos();
  }

  Future<void> fetchVideos() async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final snapshot =
          await FirebaseFirestore.instance.collection(_collection).get();

      developer.log(
        'Fetched ${snapshot.docs.length} reels from Firestore',
        name: _logName,
      );

      reels.value =
          snapshot.docs.map((e) => ReelModel.fromJson(e.data())).toList();

      if (reels.isNotEmpty) {
        await initializeVideo(0);
        await preloadVideos(0);
        await videoControllers[0]?.play();
      }
    } catch (e, stack) {
      developer.log(
        'fetchVideos failed',
        name: _logName,
        error: e,
        stackTrace: stack,
      );
      errorMessage.value = e.toString();
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> initializeVideo(int index) async {
    if (videoControllers.containsKey(index)) return;

    final file =
        await DefaultCacheManager().getSingleFile(reels[index].videoUrl);

    final controller = VideoPlayerController.file(file);
    await controller.initialize();
    controller.setLooping(true);

    videoControllers[index] = controller;
  }

  Future<void> preloadVideos(int index) async {
    final end = (index + _preloadAhead).clamp(0, reels.length - 1);
    for (int i = index + 1; i <= end; i++) {
      await initializeVideo(i);
    }
  }

  Future<void> onPageChanged(int index) async {
    currentIndex.value = index;

    for (final controller in videoControllers.values) {
      await controller.pause();
    }

    if (!videoControllers.containsKey(index)) {
      await initializeVideo(index);
    }

    await videoControllers[index]?.play();
    await preloadVideos(index);
  }

  @override
  void onClose() {
    for (final controller in videoControllers.values) {
      controller.dispose();
    }
    super.onClose();
  }
}
