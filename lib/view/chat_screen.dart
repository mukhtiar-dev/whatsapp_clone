// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:audioplayers/audioplayers.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:whatsapp/controllers/audio_controller.dart';
import 'package:whatsapp/controllers/image_controller.dart';
import 'package:whatsapp/controllers/message_controller.dart';
import 'package:whatsapp/controllers/pdf_controller.dart';
import 'package:whatsapp/controllers/video_controller.dart';
import 'package:whatsapp/models/staticdata.dart';
import 'package:whatsapp/routes/app_routes.dart';
import 'package:whatsapp/view/pdf_screen.dart';

class ChatScreen extends StatefulWidget {
  final String? username;
  final String? chatroomId;

  const ChatScreen({
    Key? key,
    required this.username,
    required this.chatroomId,
  }) : super(key: key);

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  final VideoController _videoController = Get.put(VideoController());
  final PdfController _pdfController = Get.put(PdfController());
  final MessageControoler _messageControoler = Get.put(MessageControoler());
  final ImageControoler _imageControoler = Get.put(ImageControoler());
  final MyAudioController audioController = Get.put(MyAudioController());
  final MyAudioController controller = Get.find<MyAudioController>();

  void bottomSheet() {
    showModalBottomSheet(
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      context: context,
      builder: (BuildContext context) {
        return SizedBox(
          height: MediaQuery.of(context).size.height * 0.15,
          child: GridView.count(
            crossAxisCount: 4,
            crossAxisSpacing: 10,
            children: [
              _buildGridItem(
                icon: Icons.image,
                lable: "Gallery",
                iconColor: Colors.blue,
                ontap: () async {
                  final imgUrl = await _imageControoler
                      .pickAndUploadImg(ImageSource.gallery);
                  if (imgUrl != null) {
                    sendMessages(imgUrl, "img");
                  }
                  Get.back();
                },
              ),
              _buildGridItem(
                icon: Icons.photo_camera_outlined,
                lable: "Camera",
                iconColor: Colors.blue,
                ontap: () async {
                  final imgUrl = await _imageControoler
                      .pickAndUploadImg(ImageSource.camera);
                  if (imgUrl != null) {
                    sendMessages(imgUrl, "img");
                  }
                  Get.back();
                },
              ),
              _buildGridItem(
                icon: Icons.picture_as_pdf,
                lable: "Pdf",
                iconColor: Colors.blue,
                ontap: () async {
                  final pdfUrl = await _pdfController.pickAndSendPdf();
                  if (pdfUrl != null) {
                    sendMessages(pdfUrl, "pdf");
                  }
                  Get.back();
                },
              ),
              _buildGridItem(
                icon: Icons.movie,
                lable: "video",
                iconColor: Colors.blue,
                ontap: () async {
                  final videoUrl = await _videoController
                      .pickAndSendVideo(ImageSource.gallery);
                  if (videoUrl != null) {
                    sendMessages(videoUrl, "video");
                  }
                  Get.back();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildGridItem(
      {required IconData icon,
      required String lable,
      required Color iconColor,
      required VoidCallback ontap}) {
    return Column(
      children: [
        const SizedBox(
          height: 10,
        ),
        InkWell(
          onTap: ontap,
          child: Icon(
            icon,
            color: iconColor,
            size: 30,
          ),
        ),
        Text(
          lable,
          style: const TextStyle(fontSize: 12),
        )
      ],
    );
  }

  void sendMessages(
    String msg,
    String type,
  ) async {
    Map<String, dynamic> messages = {
      "sendBy": StaticData.model!.name,
      "recievBy": widget.username,
      "message": msg,
      "type": type,
      "time": DateTime.now(),
    };
    await FirebaseFirestore.instance
        .collection("mukhtiarchatRoom")
        .doc(widget.chatroomId)
        .collection("chats")
        .add(messages);
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;

    return SafeArea(
      child: Scaffold(
          appBar: AppBar(
            toolbarHeight: 50,
            elevation: 1,
            title: Text(
              widget.username!,
            ),
            actions: [
              IconButton(
                onPressed: () {},
                icon: const Tooltip(
                    message: "Call", child: Icon(Icons.call_outlined)),
                splashRadius: 20,
              ),
              IconButton(
                onPressed: () {},
                icon: const Tooltip(
                    message: "More options",
                    child: Icon(Icons.more_vert_outlined)),
                splashRadius: 20,
              )
            ],
          ),
          body: Stack(
            children: [
              Positioned.fill(
                  child: Image.asset(
                "images/cykle.png",
              )),
              Column(
                children: [
                  Expanded(
                    child: StreamBuilder<QuerySnapshot>(
                      stream: FirebaseFirestore.instance
                          .collection("mukhtiarchatRoom")
                          .doc(widget.chatroomId)
                          .collection("chats")
                          .orderBy("time", descending: false)
                          .snapshots(),
                      builder: (BuildContext context,
                          AsyncSnapshot<QuerySnapshot> snapshot) {
                        if (snapshot.data != null) {
                          return ListView.builder(
                            itemCount: snapshot.data!.docs.length,
                            itemBuilder: (context, index) {
                              Map<String, dynamic> map =
                                  snapshot.data!.docs[index].data()
                                      as Map<String, dynamic>;
                              return onsendMessages(
                                  MediaQuery.of(context).size, map, index);
                            },
                          );
                        } else {
                          return const Center(child: Text("say hi👋"));
                        }
                      },
                    ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                    child: Row(
                      crossAxisAlignment:
                          CrossAxisAlignment.end, // ✅ bottom align
                      children: [
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors
                                  .white, // ✅ background color dena zaroori
                              borderRadius: BorderRadius.circular(30),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.shade300,
                                  offset: const Offset(0, 2),
                                  blurRadius: 3,
                                ),
                              ],
                            ),
                            child: CupertinoTextField(
                              controller: _messageControoler.msgController,

                              // ✅ Enter press par message bhejna
                              onSubmitted: (value) async {
                                final textUrl =
                                    await _messageControoler.sendText();
                                if (textUrl != null) {
                                  sendMessages(textUrl, "text");
                                }
                              },

                              placeholder: "input_msg".tr,

                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 10,
                              ),

                              minLines: 1,
                              maxLines: 5, 
                              expands: false,
                              enableInteractiveSelection: true,

                              suffix: GestureDetector(
                                onTap: () {
                                  bottomSheet();
                                },
                                child: const Padding(
                                  padding: EdgeInsets.only(right: 8.0),
                                  child: Icon(
                                    Icons.link,
                                    color: CupertinoColors.activeBlue,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 8),

                        // ✅ Send / Mic Button
                        Obx(() {
                          return SizedBox(
                            height: 45,
                            width: 45,
                            child: GestureDetector(
                              onTap: _messageControoler.isMessageEmpty.value
                                  ? null
                                  : () async {
                                      final textUrl =
                                          await _messageControoler.sendText();
                                      if (textUrl != null) {
                                        sendMessages(textUrl, "text");
                                      }
                                    },
                              onLongPress:
                                  _messageControoler.isMessageEmpty.value
                                      ? () async {
                                          MyAudioController.to.startRecording();
                                          MyAudioController.to.start =
                                              DateTime.now();
                                        }
                                      : null,
                              onLongPressEnd: _messageControoler
                                      .isMessageEmpty.value
                                  ? (details) async {
                                      await MyAudioController.to.stopRecording(
                                        StaticData.model!.name!,
                                        widget.chatroomId!,
                                      );
                                      MyAudioController.to
                                          .changeRecordingStatus(false);
                                    }
                                  : null,
                              child: CircleAvatar(
                                backgroundColor: Colors.green,
                                child: Icon(
                                  _messageControoler.isMessageEmpty.value
                                      ? Icons.mic
                                      : Icons.send,
                                  color: Colors.white,
                                  size: 22,
                                ),
                              ),
                            ),
                          );
                        })
                      ],
                    ),
                  )
                ],
              ),
            ],
          )),
    );
  }

  Widget onsendMessages(Size size, Map<String, dynamic> map, int index) {
    bool isSender = map["sendBy"] == StaticData.model!.name;

    return Container(
      alignment: isSender ? Alignment.centerRight : Alignment.centerLeft,
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
          constraints: BoxConstraints(
            maxWidth: size.width * 0.7,
          ),
          decoration: BoxDecoration(
            color: isSender ? Colors.blue[100] : Colors.green[100],
            borderRadius: isSender
                ? const BorderRadius.only(
                    bottomLeft: Radius.circular(10),
                    topLeft: Radius.circular(10),
                    bottomRight: Radius.circular(10))
                : const BorderRadius.only(
                    bottomLeft: Radius.circular(10),
                    bottomRight: Radius.circular(10),
                    topRight: Radius.circular(10)),
          ),
          child: map['type'] == "img"
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(
                    map["message"],
                    height: size.height * 0.3,
                    width: size.width * 0.5,
                    fit: BoxFit.cover,
                  ),
                )
              : map["type"] == "pdf"
                  ? InkWell(
                      onTap: () {
                        Get.to(() => PdfViewerScreen(pdfUrl: map["message"]));
                      },
                      child: Row(
                        children: const [
                          Icon(Icons.picture_as_pdf, color: Colors.red),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              "Tap to open PDF",
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.blue,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  : map["type"] == "video"
                      ? GestureDetector(
                          onTap: () {
                            Get.toNamed(AppRoutes.videoPlay,
                                arguments: {"videoUrl": map["message"]});
                          },
                          child: Container(
                            height: size.height * 0.3,
                            width: size.width * 0.5,
                            color: Colors.black12,
                            child: const Icon(Icons.play_circle_fill, size: 50),
                          ),
                        )
                      : map["type"] == "audio"
                          ? Obx(() {
                              // bool isPlaying = controller.isRecordPlaying.value;
                              // int current = controller.currentId.value;

                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    height: size.height * 0.05,
                                    child: Row(
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            controller.onPressedPlayButton(
                                                index, map['message']);
                                          },
                                          onSecondaryTap: () {
                                            // controller.isRecordPlaying.value =
                                            //     false;
                                            _audioPlayer.stop();
                                          },
                                          child: (controller
                                                      .isRecordPlaying.value &&
                                                  controller.currentId.value ==
                                                      index)
                                              ? Icon(
                                                  Icons.pause,
                                                  color: isSender
                                                      ? Colors.white
                                                      : Colors.red,
                                                )
                                              : Icon(
                                                  Icons.play_arrow,
                                                  color: isSender
                                                      ? Colors.white
                                                      : Colors.red,
                                                ),
                                        ),
                                        Expanded(
                                          child: SizedBox(
                                            width: size.width * 0.3,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 10),
                                              child: LinearProgressIndicator(
                                                key: ValueKey(map['sendBy']),
                                                minHeight: 5,
                                                backgroundColor: Colors.grey,
                                                valueColor:
                                                    AlwaysStoppedAnimation<
                                                        Color>(
                                                  (isSender)
                                                      ? (controller
                                                                  .isRecordPlaying
                                                                  .value &&
                                                              controller
                                                                      .currentId
                                                                      .value ==
                                                                  index)
                                                          ? Colors
                                                              .white // Change to white when playing
                                                          : Colors
                                                              .red // Change to red when sent
                                                      : Colors
                                                          .white, // Keep white for received messages
                                                ),
                                                value: (controller
                                                            .isRecordPlaying
                                                            .value &&
                                                        controller.currentId
                                                                .value ==
                                                            index)
                                                    ? controller
                                                        .completedPercentage
                                                        .value
                                                    : controller.totalDuration
                                                        .toDouble(),
                                              ),
                                            ),
                                          ),
                                        ),
                                        Text(
                                          (controller.isRecordPlaying.value &&
                                                  controller.currentId.value ==
                                                      index)
                                              ? controller
                                                  .getRemainingTime() // Show countdown
                                              : "${map['duration']} s", // Show default duration if not playing
                                          style: TextStyle(
                                              fontSize: 12,
                                              color: isSender
                                                  ? Colors.white
                                                  : Colors.red),
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              );
                            })
                          : Text(
                              map["message"],
                              style: const TextStyle(
                                  fontSize: 16, color: Colors.black),
                            )),
    );
  }
}
