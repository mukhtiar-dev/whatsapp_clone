import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';
import 'package:whatsapp/models/staticdata.dart';

class MyAudioController extends GetxController {
  static MyAudioController get to => Get.find();

  RxBool isRecording = false.obs;
  DateTime start = DateTime.now();
  DateTime end = DateTime.now();
  String total = "";

  late final AudioPlayerService _audioPlayerService;
  RxBool isRecordPlaying = false.obs;
  RxInt currentId = 999999.obs;
  var completedPercentage = 0.0.obs;
  RxInt currentDuration = 0.obs;
  RxInt totalDuration = 0.obs;
  RxInt remainingDuration = 0.obs;

  @override
  void onInit() {
    _audioPlayerService = AudioPlayerAdapter();

    _audioPlayerService.getAudioPlayer.onDurationChanged.listen((duration) {
      totalDuration.value = duration.inSeconds;
      remainingDuration.value = duration.inSeconds;
      update();
    });

    _audioPlayerService.getAudioPlayer.onPositionChanged.listen((duration) {
      currentDuration.value = duration.inSeconds;
      remainingDuration.value = totalDuration.value - currentDuration.value;
      completedPercentage.value = totalDuration.value == 0
          ? 0.0
          : currentDuration.value / totalDuration.value;

      update();
    });

    _audioPlayerService.getAudioPlayer.onPlayerComplete.listen((event) async {
      await _audioPlayerService.getAudioPlayer.seek(Duration.zero);
      isRecordPlaying.value = false;
      currentDuration.value = 0;
      remainingDuration.value = totalDuration.value;
      completedPercentage.value = 0.0;
      update();
    });

    super.onInit();
  }

  void changeRecordingStatus(bool v) {
    isRecording.value = v;
    update();
  }

  final Record _audioRecorder = Record();
  String? _recordedFilePath;
  Future<bool> checkPermissions() async {
    PermissionStatus micStatus = await Permission.microphone.request();

    if (micStatus.isGranted) {
      return true;
    } else {
      return false;
    }
  }

  Future<void> startRecording() async {
    bool hasPermission = await checkPermissions();
    if (!hasPermission) {
      print("Permission denied");
      return;
    }

    Directory tempDir = await getTemporaryDirectory();
    String filePath =
        '${tempDir.path}/audio_${DateTime.now().millisecondsSinceEpoch}.m4a';

    await _audioRecorder.start(
      path: filePath,
      encoder: AudioEncoder.aacLc,
      bitRate: 128000,
    );

    isRecording.value = true;
    _recordedFilePath = filePath;
    print(_recordedFilePath);
    update();
  }

  Future<void> stopRecording(String name, String chatID) async {
    String? path = await _audioRecorder.stop();

    end = DateTime.now();
    calcDuration();

    if (path != null) {
      File audioFile = File(path);
      final String fileName =
          "UserAudios/${DateTime.now().microsecondsSinceEpoch}.m4a";
      final reference = FirebaseStorage.instance.ref().child(fileName);

      await reference.putFile(audioFile);

      String downloadUrl = await reference.getDownloadURL();
      print("Audio uploaded successfully: $downloadUrl");

      onSendMessage(downloadUrl, "audio", total, name, chatID);
    }
  }

  void calcDuration() {
    var a = end.difference(start).inSeconds;
    total = "$a";
    print(total);
    update();
  }

  void onSendMessage(String msg, String type, String audioDuration, String name,
      String? chtId) async {
    Map<String, dynamic> messages = {
      "sendBy": StaticData.model!.name,
      "recievBy": name,
      "message": msg,
      "time": FieldValue.serverTimestamp(),
      "type": type,
      "duration": audioDuration
    };

    await FirebaseFirestore.instance
        .collection("mukhtiarchatRoom")
        .doc(chtId)
        .collection("chats")
        .add(messages);
  }

  Future<void> _pauseRecord() async {
    isRecordPlaying.value = false;
    update();
    await _audioPlayerService.pause();
  }

  String getRemainingTime() {
    return "${remainingDuration.value} s";
  }

  void onPressedPlayButton(int id, String content) async {
    currentId.value = id;
    if (isRecordPlaying.value) {
      await _pauseRecord();
    } else {
      isRecordPlaying.value = true;
      update();
      await _audioPlayerService.play(content);
    }
  }
}

abstract class AudioPlayerService {
  void dispose();
  Future<void> play(String url);
  Future<void> resume();
  Future<void> pause();
  Future<void> release();

  AudioPlayer get getAudioPlayer;
}

class AudioPlayerAdapter implements AudioPlayerService {
  late AudioPlayer _audioPlayer;

  @override
  AudioPlayer get getAudioPlayer => _audioPlayer;

  AudioPlayerAdapter() {
    _audioPlayer = AudioPlayer();
  }

  @override
  void dispose() async {
    await _audioPlayer.dispose();
  }

  @override
  Future<void> pause() async {
    await _audioPlayer.pause();
  }

  @override
  Future<void> play(String url) async {
    await _audioPlayer.play(UrlSource(url));
  }

  @override
  Future<void> release() async {
    await _audioPlayer.release();
  }

  @override
  Future<void> resume() async {
    await _audioPlayer.resume();
  }
}