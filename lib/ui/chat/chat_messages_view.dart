part of 'chat_lib.dart';

class ChatMessageView extends StatelessWidget {
  final Message _message;
  final int index;

  const ChatMessageView(
    this._message, {
    required this.index,
    super.key,
  });

  void handleTagTap({
    required String userId,
    required BuildContext context,
  }) {
    print('-===========>> userId ${userId}');
    if (userId.isNotEmpty) {
      Navigator.of(context).pushNamed(OtherProfileViewStep2.routeName,
          arguments: OtherDataArguments(userId: userId));
    }
  }

  @override
  Widget build(BuildContext context) {
    try {
      //inspect(_message);
      var read;
      if (_message.convType == ConvType.user.index + 1) {
        print("i am in the  chat function");
        read = context.read<ChatProvider>();
      } else if (_message.convType == ConvType.business.index + 1) {
        print("i am in the businessssssssssssssssssss chat function");
        read = context.read<BusinessChatProvider>();
      } else {
        print("i am in the grouppppppppppppppppppppppppppppppp chat function");
        read = context.read<GroupChatProvider>();
      }

      bool isReceived = _message.convType == ConvType.user.index + 1
          ? Singletons.I.pref.userData!.id != _message.senderId
          : Singletons.I.pref.userData!.id != _message.senderId;

      // Main message widget -----------------------------------------

      Widget chatMessageContentView = const SizedBox.shrink();
      if (_message.msgType == MessageType.text.index + 1 &&
          _message.convType == ConvType.group.index + 1) {
        /// Simple Group Text

        if (_message.replyMessage != null) {
          chatMessageContentView =
              getReplyMessage(context: context, isReceived: isReceived);
        } else {
          chatMessageContentView =
              getGrpTextMessageView(context: context, isReceived: isReceived);
        }
      } else if (_message.msgType == MessageType.text.index + 1) {
        /// Simple Text

        if (_message.replyMessage != null) {
          chatMessageContentView =
              getReplyMessage(context: context, isReceived: isReceived);
        } else {
          chatMessageContentView = isReceived &&
                  _message.deletedStatus == DeleteStatus.deleteForEveryOne.index
              ? commonDeletedText(context, isReceived)
              : !isReceived &&
                      (_message.deletedStatus ==
                              DeleteStatus.deleteForEveryOne.index ||
                          _message.deletedStatus ==
                              DeleteStatus.deleteForMe.index)
                  ? commonDeletedText(context, isReceived)
                  : _message.deletedStatus == DeleteStatus.none.index
                      ? Container(
                          margin: const EdgeInsets.only(right: 11),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadiusDirectional.only(
                              topStart: const Radius.circular(12),
                              topEnd: const Radius.circular(12),
                              bottomStart: isReceived
                                  ? Radius.zero
                                  : const Radius.circular(12),
                              bottomEnd: isReceived
                                  ? const Radius.circular(12)
                                  : Radius.zero,
                            ),
                            color: isReceived
                                ? context.colorScheme.onTertiary
                                : AppColor.beige,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (_message.isForwarded ?? false) ...[
                                commonForwardText(context, isReceived),
                              ],
                              if (_message.isEdited == true) ...[
                                commonEditedText(context, isReceived),
                              ],
                              FutureBuilder(
                                future: checkOnlyEmoji(_message.message ?? ""),
                                builder: (context, snapshot) {
                                  // Log.debug("CheckImageSnapShot: ${snapshot.data}");
                                  return snapshot.data == true
                                      ? Text(
                                          _message.message.toString(),
                                          style: isReceived
                                              ? Theme.of(context)
                                                  .textTheme
                                                  .headlineLarge
                                                  ?.copyWith(
                                                    color: context
                                                        .colorScheme.onPrimary,
                                                    fontSize: getEmojiSize(
                                                        _message.message ?? ""),
                                                  )
                                              : Theme.of(context)
                                                  .textTheme
                                                  .headlineLarge
                                                  ?.copyWith(
                                                    color: AppColor.primary,
                                                    fontSize: getEmojiSize(
                                                        _message.message ?? ""),
                                                  ),
                                        )
                                      : Linkify(
                                          onOpen: (link) {
                                            // openLink(link);
                                            if (link is TagElement) {
                                              handleTagTap(
                                                  userId: link.userId,
                                                  context: context);
                                            } else {
                                              openLink(link);
                                            }
                                          },
                                          text: _message.message ?? "",
                                          options: const LinkifyOptions(
                                              humanize: false),
                                          textScaleFactor: 1,
                                          linkStyle: TextStyle(
                                            color: isReceived
                                                ? Colors.orange
                                                : Colors.orange,
                                            fontSize: 14,
                                            textBaseline:
                                                TextBaseline.alphabetic,
                                            decoration: TextDecoration.none,
                                          ),
                                          linkifiers: _message.convType ==
                                                  ConvType.business.index + 1
                                              ? [
                                                  TagLinkifier(
                                                      userList: context
                                                          .read<
                                                              BusinessChatProvider>()
                                                          .allAdminAndMemberData,
                                                      onTagTap: (userId) {
                                                        handleTagTap(
                                                            userId: userId,
                                                            context: context);
                                                      }),
                                                ]
                                              : [
                                                  TagLinkifier(
                                                      userList: context
                                                          .read<ChatProvider>()
                                                          .allAdminAndMemberData,
                                                      onTagTap: (userId) {
                                                        handleTagTap(
                                                            userId: userId,
                                                            context: context);
                                                      }),
                                                ],
                                          style: TextStyle(
                                              color: isReceived
                                                  ? context
                                                      .colorScheme.onPrimary
                                                  : AppColor.primary,
                                              fontSize: 14),
                                        );
                                },
                              ),
                            ],
                          ),
                        )
                      : commonDeletedText(context, isReceived);
        }
      } else if (_message.msgType == MessageType.groupAction.index + 1) {
        /// Add or remove from group
        AddRemoveMemberData addRemoveMemberData =
            AddRemoveMemberData.fromJson(jsonDecode(_message.message ?? ""));
        chatMessageContentView = Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(
            getAddRemoveUserName(addRemoveMemberData).toString(),
            style: Theme.of(context)
                .textTheme
                .headlineLarge
                ?.copyWith(color: AppColor.enable),
            textAlign: TextAlign.center,
          ),
        );
      } else if (_message.msgType == MessageType.assignEmployee.index + 1) {
        /// Assign Employee

        chatMessageContentView = Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(
            /*_message.businessUserId == Singletons.I.pref.userData?.id ? "you added employee sean to this conversation" : */
            _message.message.toString(),
            style: Theme.of(context)
                .textTheme
                .headlineLarge
                ?.copyWith(color: AppColor.enable),
            textAlign: TextAlign.center,
          ),
        );
      } else if (_message.msgType == MessageType.location.index + 1) {
        ///Location Message
        if (_message.replyMessage != null) {
          chatMessageContentView =
              getReplyMessage(context: context, isReceived: isReceived);
        } else {
          chatMessageContentView =
              getLocationMessageView(context: context, isReceived: isReceived);
        }
      } else if (_message.msgType == MessageType.image.index + 1) {
        ///Image Message

        if (_message.replyMessage != null) {
          chatMessageContentView =
              getReplyMessage(context: context, isReceived: isReceived);
        } else {
          chatMessageContentView =
              getImageMessageView(context: context, isReceived: isReceived);
        }
      } else if (_message.msgType == MessageType.contact.index + 1) {
        ///Contact Message
        if (_message.replyMessage != null) {
          chatMessageContentView =
              getReplyMessage(context: context, isReceived: isReceived);
        } else {
          chatMessageContentView =
              getContactMessageView(context: context, isReceived: isReceived);
        }
      } else if (_message.msgType == MessageType.reply.index + 1) {
        ///Reply Message

        ReplyMessageData replyMessageData =
            ReplyMessageData.fromJson(jsonDecode(_message.message ?? ""));
        var message = Message.fromJson(replyMessageData.replyMessage);
        chatMessageContentView = commonBackgroundContainer(
          context,
          message: _message,
          onPress: () async {
            if (read.isLongPress) {
              read.onMessageTap(message: _message);
            } else {}
          },
          isReceived: isReceived,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ReplyMessageWidget(
                message: message,
                onCancelReply: null,
                isReceived: isReceived,
              ),
              Container(
                padding: const EdgeInsets.all(4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      replyMessageData.message.toString(),
                      style: Theme.of(context)
                          .textTheme
                          .headlineLarge
                          ?.copyWith(color: AppColor.black),
                    ),
                  ],
                ),
              )
            ],
          ),
        );
      } else if (_message.msgType == MessageType.audio.index + 1) {
        ///Audio Message

        if (_message.replyMessage != null) {
          chatMessageContentView =
              getReplyMessage(context: context, isReceived: isReceived);
        } else {
          chatMessageContentView =
              getAudioMessageView(context: context, isReceived: isReceived);
        }
      } else if (_message.msgType == MessageType.voice.index + 1) {
        ///Voice Message

        if (_message.replyMessage != null) {
          chatMessageContentView =
              getReplyMessage(context: context, isReceived: isReceived);
        } else {
          chatMessageContentView =
              getVoiceMessageView(context: context, isReceived: isReceived);
        }
      } else if (_message.msgType == MessageType.video.index + 1) {
        ///Video Message --------------------------------------------------
        if (_message.replyMessage != null) {
          chatMessageContentView = const SizedBox();
          getReplyMessage(context: context, isReceived: isReceived);
        } else {
          chatMessageContentView =
              getVideoMessageView(context: context, isReceived: isReceived);
        }
      } else if (_message.msgType == MessageType.document.index + 1) {
        ///Document Message
        if (_message.replyMessage != null) {
          chatMessageContentView =
              getReplyMessage(context: context, isReceived: isReceived);
        } else {
          chatMessageContentView =
              getDocumentMessageView(context: context, isReceived: isReceived);
        }
      }
      // main -------------------------------------------------------------------
      return GestureDetector(
        onLongPress: () {
          // Log.debug("InLongPress");
          if (!read.isLongPress &&
              _message.msgType != MessageType.groupAction.index + 1 &&
              _message.msgType != MessageType.assignEmployee.index + 1) {
            //showReactionOption(isReceived, _message);
            read.onLongPress(message: _message);
            Vibration.vibrate(
              duration: 50,
            );
          }
        },
        child: Container(
          color: _message.isSelected == 1
              ? context.colorScheme.primary.withOpacity(0.2)
              : Colors.transparent,
          padding: const EdgeInsets.symmetric(horizontal: 0),
          child: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Align(
              alignment: _message.msgType ==
                          MessageType.groupAction.index + 1 ||
                      _message.msgType == MessageType.assignEmployee.index + 1
                  ? AlignmentDirectional.center
                  : isReceived
                      ? AlignmentDirectional.centerStart
                      : AlignmentDirectional.centerEnd,
              child: InkWell(
                onTap: () {
                  if (read.isLongPress) {
                    read.onMessageTap(message: _message);
                  }
                },
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  //mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    if (isReceived &&
                        _message.msgType != MessageType.groupAction.index + 1 &&
                        _message.msgType !=
                            MessageType.assignEmployee.index + 1) ...[
                      (_message.deletedStatus == DeleteStatus.none.index)
                          ? commonPopupMenu(context, read,
                              message: _message, isReceived: isReceived)
                          : const Gap(24),
                      const Gap(4),
                    ],
                    Container(
                      constraints: BoxConstraints(
                          maxWidth: context.width *
                              (_message.msgType == MessageType.voice.index + 1
                                  ? 0.9
                                  : 0.75)),
                      child: Stack(
                        children: [
                          Column(
                            crossAxisAlignment: _message.msgType ==
                                        MessageType.groupAction.index + 1 &&
                                    _message.msgType ==
                                        MessageType.assignEmployee.index + 1
                                ? CrossAxisAlignment.center
                                : isReceived
                                    ? CrossAxisAlignment.start
                                    : CrossAxisAlignment.end,
                            children: [
                              if ((_message.userName ?? "").isNotEmpty &&
                                  isReceived &&
                                  _message.convType !=
                                      ConvType.user.index + 1 && _message.msgType !=
                                      MessageType.groupAction.index + 1) ...[
                                Text(_message.userName.toString(),
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineSmall
                                        ?.copyWith(color: AppColor.blue)),
                                const Gap(4.0),
                              ],
                              // chatMessageContentView-------------------------------------------------
                              Row(
                                mainAxisAlignment: (_message.msgType ==
                                            MessageType.groupAction.index + 1 ||
                                        _message.msgType ==
                                            MessageType.assignEmployee.index +
                                                1)
                                    ? MainAxisAlignment.center
                                    : isReceived
                                        ? MainAxisAlignment.start
                                        : MainAxisAlignment.end,
                                children: [
                                  if (!isReceived &&
                                      _message.deletedStatus !=
                                          DeleteStatus
                                              .deleteForEveryOne.index &&
                                      _message.msgType !=
                                          MessageType.groupAction.index + 1 &&
                                      _message.msgType !=
                                          MessageType.assignEmployee.index +
                                              1) ...[
                                    InkWell(
                                      onTap: () {
                                        if (_message.readStatus ==
                                                ReadStatus.pending.index ||
                                            _message.readStatus ==
                                                ReadStatus.downloading.index) {
                                          Fluttertoast.showToast(
                                            msg: 'In progress...',
                                            toastLength: Toast.LENGTH_SHORT,
                                            gravity: ToastGravity.BOTTOM,
                                            timeInSecForIosWeb: 1,
                                            backgroundColor:
                                                context.theme.primaryColorDark,
                                            textColor: Colors.white,
                                            fontSize: 16.0,
                                          );
                                        } else {
                                          showReactionOption(isReceived,
                                              _message, read, context);
                                        }
                                      },
                                      child: commonImojiIcon(isReceived),
                                    ),
                                  ],
                                  Flexible(child: chatMessageContentView),
                                  if (isReceived &&
                                      _message.deletedStatus !=
                                          DeleteStatus
                                              .deleteForEveryOne.index &&
                                      _message.msgType !=
                                          MessageType.groupAction.index + 1 &&
                                      _message.msgType !=
                                          MessageType.assignEmployee.index +
                                              1) ...[
                                    InkWell(
                                      onTap: () {
                                        if (_message.readStatus ==
                                                ReadStatus.pending.index ||
                                            _message.readStatus ==
                                                ReadStatus.downloading.index) {
                                          Fluttertoast.showToast(
                                            msg: 'In progress...',
                                            toastLength: Toast.LENGTH_SHORT,
                                            gravity: ToastGravity.BOTTOM,
                                            timeInSecForIosWeb: 1,
                                            backgroundColor:
                                                context.theme.primaryColorDark,
                                            textColor: Colors.white,
                                            fontSize: 16.0,
                                          );
                                        } else {
                                          showReactionOption(isReceived,
                                              _message, read, context);
                                        }
                                      },
                                      child: commonImojiIcon(isReceived),
                                    ),
                                  ],
                                ],
                              ),
                              // chatMessageContentView----------------------------------------------upper valla

                              if ((_message.reaction ?? []).isNotEmpty &&
                                  _message.deletedStatus !=
                                      DeleteStatus.deleteForEveryOne.index) ...[
                                const Gap(22.0),
                              ] else ...[
                                const Gap(4.0),
                              ],
                              IntrinsicHeight(
                                child: _message.msgType !=
                                            MessageType.groupAction.index + 1 &&
                                        _message.msgType !=
                                            MessageType.assignEmployee.index + 1
                                    ? Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        mainAxisAlignment: isReceived
                                            ? MainAxisAlignment.start
                                            : MainAxisAlignment.end,
                                        children: [
                                          if ((_message.geoTag?.name ?? "")
                                                  .isNotEmpty &&
                                              _message.deletedStatus ==
                                                  DeleteStatus.none.index) ...[
                                            InkWell(
                                              onTap: () {
                                                DateTime y = DateTime.parse(
                                                        _message.createdDate
                                                            .toString())
                                                    .toLocal();
                                                var date =
                                                    DateFormat('dd/MM/yyyy');
                                                var formatted = date.format(y);
                                                var formattedDate = formatted;

                                                DateTime t = DateTime.parse(
                                                        _message.createdDate
                                                            .toString())
                                                    .toLocal();
                                                var time =
                                                    DateFormat('hh:mm a');
                                                var formattedTimeFormat =
                                                    time.format(t);
                                                var formattedTime =
                                                    formattedTimeFormat;

                                                MyActivity myActivity =
                                                    MyActivity(
                                                  id: _message.senderId,
                                                  formattedDate: formattedDate,
                                                  formattedTime: formattedTime,
                                                  locations: ActivityLocation(
                                                    type: "",
                                                    address:
                                                        _message.geoTag?.name ??
                                                            _message.geoTag
                                                                ?.address,
                                                    location:
                                                        Location(coordinates: [
                                                      _message
                                                              .geoTag
                                                              ?.location
                                                              ?.coordinates
                                                              .first ??
                                                          0,
                                                      _message
                                                              .geoTag
                                                              ?.location
                                                              ?.coordinates
                                                              .last ??
                                                          0
                                                    ]),
                                                  ),
                                                );

                                                if (_message.senderId ==
                                                    Singletons
                                                        .I.pref.userData?.id) {
                                                  Navigator.of(context)
                                                      .pushNamed(
                                                    MyLocationMapView.routeName,
                                                    arguments:
                                                        LocationMapArgument(
                                                      myData: [myActivity],
                                                      type: 'onDate',
                                                      name: _message.senderId ==
                                                              Singletons.I.pref
                                                                  .userData?.id
                                                          ? null
                                                          : _message.userName,
                                                      userImage:
                                                          _message.userPhoto ??
                                                              "",
                                                      userId: _message.senderId,
                                                    ),
                                                  );
                                                } else if (_message.convType ==
                                                    ConvType.user.index + 1) {
                                                  read.openLocationView(
                                                      message: _message,
                                                      myActivity: myActivity);
                                                } else {
                                                  read.getUserProfile(
                                                      message: _message,
                                                      myActivity: myActivity);
                                                }
                                              },
                                              child: Row(
                                                children: [
                                                  AppImage.asset(
                                                    AppImages.locationBlack,
                                                    color: AppColor.primaryDark
                                                        .withOpacity(0.6),
                                                    fit: BoxFit.cover,
                                                    height: 10,
                                                    width: 10,
                                                  ),
                                                  const Gap(2),
                                                  Text(
                                                      _message.geoTag!.name
                                                          .toString(),
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .headlineLarge
                                                          ?.copyWith(
                                                              color: AppColor
                                                                  .primaryDark
                                                                  .withOpacity(
                                                                      0.6),
                                                              fontSize: 10)),
                                                ],
                                              ),
                                            ),
                                            const Gap(2),
                                            VerticalDivider(
                                              width: 1.0,
                                              thickness: 1.0,
                                              color: AppColor.primaryDark
                                                  .withOpacity(0.6),
                                            ),
                                          ],
                                          if (_message.createdDate != null) ...[
                                            const Gap(2),
                                            Text(
                                                _message.createdDate!
                                                    .toLocalString("hh:mm a"),
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .headlineLarge
                                                    ?.copyWith(
                                                        color: AppColor
                                                            .primaryDark
                                                            .withOpacity(0.6),
                                                        fontSize: 10))
                                          ],
                                          const Gap(1),
                                          if (!isReceived &&
                                              _message.convType != 3 &&
                                              _message.deletedStatus !=
                                                  DeleteStatus.deleteForEveryOne
                                                      .index) ...[
                                            AppImage.asset(
                                              getReadMessageImage(
                                                  readStatus:
                                                      _message.readStatus ?? 0),
                                              fit: BoxFit.cover,
                                              height: 10,
                                              width: 10,
                                            ),
                                          ] else if (!isReceived &&
                                              _message.convType == 3 &&
                                              _message.deletedStatus !=
                                                  DeleteStatus.deleteForEveryOne
                                                      .index) ...[
                                            if (_message.readStatus ==
                                                ReadStatus.pending.index) ...[
                                              AppImage.asset(
                                                getReadMessageImage(
                                                    readStatus:
                                                        _message.readStatus ??
                                                            0),
                                                fit: BoxFit.cover,
                                                height: 10,
                                                width: 10,
                                              ),
                                            ],
                                          ],
                                        ],
                                      )
                                    : const SizedBox.shrink(),
                              ),
                              //const Gap(8.0),
                            ],
                          ),

                          /// Reaction View
                          if ((_message.reaction ?? []).isNotEmpty &&
                              _message.deletedStatus !=
                                  DeleteStatus.deleteForEveryOne.index) ...[
                            Positioned(
                              left: isReceived ? 5 : null,
                              right: isReceived ? null : 5,
                              bottom: 14,
                              child: InkWell(
                                onTap: () {
                                  read.viewAllChatReaction(_message);
                                },
                                child: Container(
                                  alignment: Alignment.topCenter,
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 2, horizontal: 6),
                                  height: 30,
                                  decoration: BoxDecoration(
                                      color: AppColor.lightPurple,
                                      border: Border.all(
                                          color: AppColor.chatBackGround,
                                          width: 2),
                                      borderRadius: BorderRadius.circular(20)),
                                  child: ListView.separated(
                                    shrinkWrap: true,
                                    scrollDirection: Axis.horizontal,
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      var reactionData =
                                          _message.reaction![index];
                                      return Row(
                                        children: [
                                          Text(
                                            reactionData.reactionEmoji
                                                .toString(),
                                            style: const TextStyle(
                                                fontSize: 16, height: 1.3),
                                          ),
                                          if (index ==
                                                  (_message.reaction ?? [])
                                                          .length -
                                                      1 &&
                                              (_message.reaction ?? []).length >
                                                  1) ...[
                                            const Gap(6),
                                            Text(
                                              ((_message.reaction ?? []).length)
                                                  .toString()
                                                  .toString(),
                                              style: const TextStyle(
                                                  fontSize: 14,
                                                  height: 1.3,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                            const Gap(2),
                                          ],
                                        ],
                                      );
                                    },
                                    separatorBuilder: (context, index) =>
                                        const Gap(4),
                                    // itemCount: read.getGroupByReact(_message).length,
                                    itemCount: (_message.reaction ?? []).length,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    if (!isReceived &&
                        _message.msgType != MessageType.groupAction.index + 1 &&
                        _message.msgType !=
                            MessageType.assignEmployee.index + 1) ...[
                      const Gap(4),
                      (_message.deletedStatus == DeleteStatus.none.index)
                          ? commonPopupMenu(context, read,
                              message: _message, isReceived: isReceived)
                          : const Gap(24),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    } catch (e) {
      debugPrint(
          '===========>>>>>EORROR OCCURED FROM : CHAT MESSAGES VIEW : $e');
      return Container(
        alignment: Alignment.center,
        child: Text(
          'Error Occured!!',
          style: TextStyle(color: context.colorScheme.primary),
        ),
      );
    }
  }

  Future<void> showReactionOption(
      bool isReceived, Message message, var read, BuildContext context) async {
    if (Provider.of<BusinessChatProvider?>(context, listen: false) == null ||
        context.read<BusinessChatProvider>().inboxDetails.active == true) {
      var renderObject = context.findRenderObject();
      if (renderObject is! RenderBox) return;
      var position = renderObject.localToGlobal(Offset.zero);
      var reaction = await showGeneralDialog(
        context: context,
        pageBuilder: (BuildContext context, Animation<double> animation,
            Animation<double> secondaryAnimation) {
          return Stack(
            fit: StackFit.expand,
            children: [
              PositionedDirectional(
                bottom: context.height - position.dy - 4,
                start: isReceived ? 40 : null,
                end: isReceived ? null : 24,
                child: const MessageReactionView(),
              ),
            ],
          );
        },
        barrierDismissible: true,
        barrierLabel: 'reaction_dialog',
        barrierColor: Colors.black.withAlpha(20),
      );
      //  Log.debug("GetReaction: $reaction");

      if (reaction != null) {
        if (reaction == 1) {
          // Open Emoji Keyboard
          read.openEmojiKeyboard(_message);
        } else {
          read.sendReactMessage(reaction, _message);
        }
      }
    } else {}
  }

  Widget getReplyMessage(
      {required BuildContext context, required bool isReceived}) {
    var read;

    if (_message.convType == ConvType.user.index + 1) {
      read = context.read<ChatProvider>();
    } else if (_message.convType == ConvType.business.index + 1) {
      read = context.read<BusinessChatProvider>();
    } else {
      read = context.read<GroupChatProvider>();
    }

    // Log.debug("GetReplyMessageData: ${_message.replyMessage?.toJson()}");

    Widget replyMessageView = commonBackgroundContainer(
      context,
      message: _message,
      onPress: () async {
        if (read.isLongPress) {
          read.onMessageTap(message: _message);
        } else {}
      },
      isReceived: isReceived,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () {
              if (!read.isLongPress) {
                read.onReplyMessageTap(message: _message);
                //Log.debug("OnReplyMessageTap");
              }
            },
            child: Container(
              margin: _message.msgType == MessageType.voice.index + 1
                  ? const EdgeInsets.all(12)
                  : EdgeInsets.zero,
              child: ReplyNewMessageWidget(
                message: _message.replyMessage!,
                onCancelReply: null,
                isReceived: isReceived,
              ),
            ),
          ),
          if (_message.msgType == MessageType.text.index + 1 &&
              _message.convType == ConvType.group.index + 1) ...[
            getGrpTextMessageView(
                context: context, isReceived: isReceived, isFromReply: true)
          ] else if (_message.msgType == MessageType.text.index + 1) ...[
            Container(
              padding: const EdgeInsets.all(4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  linkifyWidget(
                      context, _message.message ?? '', isReceived, read),
                ],
              ),
            )
          ] else if (_message.msgType == MessageType.image.index + 1) ...[
            getImageMessageView(context: context, isReceived: isReceived),
          ] else if (_message.msgType == MessageType.location.index + 1) ...[
            getLocationMessageView(context: context, isReceived: isReceived),
          ] else if (_message.msgType == MessageType.contact.index + 1) ...[
            getContactMessageView(context: context, isReceived: isReceived),
          ] else if (_message.msgType == MessageType.audio.index + 1) ...[
            getAudioMessageView(context: context, isReceived: isReceived),
          ] else if (_message.msgType == MessageType.voice.index + 1) ...[
            getVoiceMessageView(context: context, isReceived: isReceived),
          ] else if (_message.msgType == MessageType.video.index + 1) ...[
            getVideoMessageView(context: context, isReceived: isReceived),
          ] else if (_message.msgType == MessageType.document.index + 1) ...[
            getDocumentMessageView(context: context, isReceived: isReceived),
          ],
        ],
      ),
    );

    return replyMessageView;
  }

  Widget getImageMessageView(
      {required BuildContext context, required bool isReceived}) {
    var read;
    if (_message.convType == ConvType.user.index + 1) {
      read = context.read<ChatProvider>();
    } else if (_message.convType == ConvType.business.index + 1) {
      read = context.read<BusinessChatProvider>();
    } else {
      read = context.read<GroupChatProvider>();
    }

    // ImageData imageData;
    // if (_message.convType == ConvType.group.index + 1) {
    //   // Log.debug("GetMessageDataBefore: ${_message.message}");
    //   GroupTextMessageData groupTextMessageData =
    //       GroupTextMessageData.fromJson(jsonDecode(_message.message ?? ""));
    //   // Log.debug("GetMessageData: ${groupTextMessageData.message}");
    //   imageData =
    //       ImageData.fromJson(jsonDecode(groupTextMessageData.message ?? ""));
    // } else {
    //   imageData = ImageData.fromJson(jsonDecode(_message.message ?? ""));
    // }

    List<ImageData> imageList = [];
    try {
      if (_message.convType == ConvType.group.index + 1) {
        GroupTextMessageData groupTextMessageData =
            GroupTextMessageData.fromJson(jsonDecode(_message.message ?? ""));
        imageList = (jsonDecode(groupTextMessageData.message ?? "") is List
                ? jsonDecode(groupTextMessageData.message ?? "") as List
                : [jsonDecode(groupTextMessageData.message ?? "")])
            .map((data) => ImageData.fromJson(data))
            .toList();
      } else {
        print('==========>>>>> _message ::: ${_message.message}');
        imageList = (jsonDecode(_message.message ?? "") is List
                ? jsonDecode(_message.message ?? "") as List
                : [jsonDecode(_message.message ?? "")])
            .map((data) => ImageData.fromJson(data))
            .toList();
      }
    } catch (e) {
      debugPrint(
          '===========>>>>>ERROR OCCURED FROM : IMAGE MESSAGE VIEW : $e');
      return commonBackgroundContainer(context,
          child: const SizedBox.shrink(),
          isReceived: isReceived,
          message: _message);
    }

    // Log.debug("GetImageData: ${imageData.toJson()}");

    var imageMsgView = commonBackgroundContainer(
      context,
      message: _message,
      onPress: () async {
        if (imageList.isNotEmpty) {
          if (read.isLongPress) {
            read.onMessageTap(message: _message);
          } else {
            // if (await checkFileExistsOrNot(_message)) {
            //   // read.openFile(imageData.imageLocalPath);
            //   openFile(imageData.imageLocalPath);
            // }
            showDialog(
              context: context,
              builder: (BuildContext dtx) {
                return Dialog(
                  child: SizedBox(
                    width: double.infinity,
                    height: context.height * 0.65, // Adjust height as needed
                    child: FutureBuilder(
                        future: checkFileExistsOrNot(_message),
                        builder: (context, snapshot) {
                          return Stack(
                            alignment: Alignment.center,
                            children: [
                              CarouselSlider(
                                options: CarouselOptions(
                                  height: context.height * 0.6,
                                  enlargeCenterPage: true,
                                  enableInfiniteScroll: false,
                                  initialPage: 0,
                                  autoPlay: false,
                                ),
                                items: imageList.map((url) {
                                  return Builder(
                                    builder: (BuildContext context) {
                                      return InkWell(
                                        onTap: () async {
                                          if (await checkFileExistsOrNot(
                                              _message)) {
                                            // read.openFile(imageData.imageLocalPath);
                                            print(
                                                'url : ${url.imageLocalPath} :: srver : ${url.imageServerPath}');
                                            openFile(url.imageLocalPath);
                                          }
                                        },
                                        child: Container(
                                          width:
                                              MediaQuery.of(context).size.width,
                                          alignment: Alignment.center,
                                          margin: const EdgeInsets.symmetric(
                                              horizontal: 5.0),
                                          decoration: const BoxDecoration(
                                            color: Colors.white,
                                          ),
                                          child: (snapshot.data == true)
                                              ? Stack(children: [
                                                  ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            20),
                                                    child: const AppImage.asset(
                                                      AppImages
                                                          .galleryPlaceholder,
                                                      fit: BoxFit.cover,
                                                      radius: 12,
                                                      placeHolder: AppImages
                                                          .galleryPlaceholder,
                                                    ),
                                                  ),
                                                  ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            20),
                                                    child: Image.file(
                                                      File(url.imageLocalPath),
                                                      fit: BoxFit.cover,
                                                    ),
                                                  )
                                                ])
                                              : ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(20),
                                                  child: AppImage.squareNetwork(
                                                    "${Singletons.I.environment.config.chatAttachmentUrl}images/${url.imageServerPath}",
                                                    size: context.width * 2 / 2,
                                                    fit: BoxFit.cover,
                                                    radius: 12,
                                                    placeHolder: AppImages
                                                        .galleryPlaceholder,
                                                  ),
                                                ),
                                        ),
                                      );
                                    },
                                  );
                                }).toList(),
                              ),
                              Align(
                                alignment: Alignment.topRight,
                                child: IconButton(
                                    onPressed: () {
                                      Navigator.pop(dtx);
                                    },
                                    icon: const Icon(Icons.close,
                                        color: AppColor.grey)),
                              )
                            ],
                          );
                        }),
                  ),
                );
              },
            );
          }
        }
      },
      isReceived: isReceived,
      child: imageList.isEmpty
          ? const SizedBox.shrink()
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                FutureBuilder(
                    future: checkFileExistsOrNot(_message),
                    builder: (context, snapshot) {
                      return Stack(
                        children: [
                          SizedBox(
                            height: imageList.length == 1
                                ? context.width * 2 / 4
                                : context.width * 2 / 8,
                            width: context.width * 2 / 4,
                            child: Row(
                              children: [
                                Flexible(
                                  child: Stack(
                                    children: [
                                      if (snapshot.data == true) ...[
                                        ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(20),
                                          child: AppImage.asset(
                                            AppImages.galleryPlaceholder,
                                            height: context.width * 2 / 4,
                                            width: context.width * 2 / 4,
                                            fit: BoxFit.cover,
                                            radius: 12,
                                            placeHolder:
                                                AppImages.galleryPlaceholder,
                                          ),
                                        ),
                                        ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(20),
                                          child: Image.file(
                                            File(
                                                imageList.first.imageLocalPath),
                                            fit: BoxFit.cover,
                                            height: context.width * 2 / 4,
                                            width: context.width * 2 / 4,
                                          ),
                                        )
                                      ] else ...[
                                        ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(20),
                                          child: AppImage.squareNetwork(
                                            "${Singletons.I.environment.config.chatAttachmentUrl}images/${imageList.first.imageServerPath}",
                                            size: context.width * 2 / 4,
                                            fit: BoxFit.cover,
                                            radius: 12,
                                            placeHolder:
                                                AppImages.galleryPlaceholder,
                                          ).blurred(blur: 8, colorOpacity: 0),
                                        ),
                                      ],
                                      // if (snapshot.data == false &&
                                      //     _message.readStatus !=
                                      //         ReadStatus.downloading.index) ...[
                                      //   Positioned(
                                      //     right: 70,
                                      //     left: 70,
                                      //     top: 70,
                                      //     bottom: 70,
                                      //     child: InkWell(
                                      //       onTap: () {
                                      //         // var currentDate =
                                      //         //     "IMG ${DateTime.now().toString()}";
                                      //         // read.downloadAttachment(
                                      //         //     serverPath:
                                      //         //         "${Singletons.I.environment.config.chatAttachmentUrl}images/${imageList.first.imageServerPath}",
                                      //         //     fileName:
                                      //         //         "${currentDate.replaceAll(" ", "_").replaceAll(RegExp('[^A-Za-z0-9_]'), "")}.jpg",
                                      //         //     message: _message);
                                      //         List<String> serverPaths = [];
                                      //         List<String> fileNames = [];
                                      //         for (int i = 0;
                                      //             i < imageList.length;
                                      //             i++) {
                                      //           serverPaths.add(
                                      //               "${Singletons.I.environment.config.chatAttachmentUrl}images/${imageList[i].imageServerPath}");
                                      //           var currentDate =
                                      //               "IMG ${DateTime.now().toString()}";
                                      //           fileNames.add(
                                      //               "${currentDate.replaceAll(" ", "_").replaceAll(RegExp('[^A-Za-z0-9_]'), "")}.jpg");
                                      //         }
                                      //         read.downloadAttachment(
                                      //           serverPaths: serverPaths,
                                      //           fileNames: fileNames,
                                      //           message: _message,
                                      //         );
                                      //       },
                                      //       child: Container(
                                      //         padding: const EdgeInsets.all(8),
                                      //         decoration: BoxDecoration(
                                      //             color:
                                      //                 Colors.black.withOpacity(0.3),
                                      //             shape: BoxShape.circle),
                                      //         height: 8,
                                      //         width: 8,
                                      //         child: const AppImage.asset(
                                      //           AppImages.download,
                                      //           color: AppColor.white,
                                      //           height: 30,
                                      //           width: 30,
                                      //         ),
                                      //       ),
                                      //     ),
                                      //   ),
                                      // ],
                                      // if (_message.readStatus ==
                                      //     ReadStatus.downloading.index) ...[
                                      //   Positioned(
                                      //     child: commonCircleProgress(context),
                                      //     right: 75,
                                      //     left: 75,
                                      //     top: 75,
                                      //     bottom: 75,
                                      //   ),
                                      // ],
                                    ],
                                  ),
                                ),
                                if (imageList.length > 1) const Gap(8),
                                if (imageList.length > 1)
                                  Flexible(
                                    child: Stack(
                                      children: [
                                        Stack(
                                          children: [
                                            if (snapshot.data == true) ...[
                                              ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                                child: AppImage.asset(
                                                  AppImages.galleryPlaceholder,
                                                  height: context.width * 2 / 4,
                                                  width: context.width * 2 / 4,
                                                  fit: BoxFit.cover,
                                                  radius: 12,
                                                  placeHolder: AppImages
                                                      .galleryPlaceholder,
                                                ),
                                              ),
                                              ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                                child: Image.file(
                                                  File(imageList[1]
                                                      .imageLocalPath),
                                                  fit: BoxFit.cover,
                                                  height: context.width * 2 / 4,
                                                  width: context.width * 2 / 4,
                                                ),
                                              )
                                            ] else ...[
                                              ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                                child: AppImage.squareNetwork(
                                                  "${Singletons.I.environment.config.chatAttachmentUrl}images/${imageList[1].imageServerPath}",
                                                  size: context.width * 2 / 4,
                                                  fit: BoxFit.cover,
                                                  radius: 12,
                                                  placeHolder: AppImages
                                                      .galleryPlaceholder,
                                                ).blurred(
                                                    blur: 8, colorOpacity: 0),
                                              ),
                                            ],
                                          ],
                                        ),
                                        if (imageList.length > 2)
                                          Container(
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                                color: Colors.black45),
                                            height: context.width * 2 / 4,
                                            width: context.width * 2 / 4,
                                            alignment: Alignment.center,
                                            child: Text(
                                              '+${imageList.length - 1}',
                                              style: const TextStyle(
                                                  fontSize: 20,
                                                  fontWeight: FontWeight.bold,
                                                  color: AppColor.white),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          // // if (!isReceived) ...[
                          //   if (_message.readStatus == ReadStatus.fail.index) ...[
                          //     Positioned(
                          //         bottom: 6,
                          //         right: 6,
                          //         child: InkWell(
                          //           onTap: () {
                          //             read.onSelectImage(
                          //                 imageList
                          //                     .map((e) => e.imageLocalPath)
                          //                     .toList(),
                          //                 messageData: _message);
                          //           },
                          //           child: commonFailAttachment(context),
                          //         )),
                          //   ] else if (_message.readStatus ==
                          //       ReadStatus.pending.index) ...[
                          //     Positioned(
                          //       bottom: 6,
                          //       right: 6,
                          //       child: commonCircleProgress(context),
                          //     ),
                          //   ]
                          // else  if (snapshot.data == false &&
                          //       _message.readStatus !=
                          //           ReadStatus.downloading.index) ...[
                          //     Positioned(
                          //       right: 70,
                          //       left: 70,
                          //       top: 70,
                          //       bottom: 70,
                          //       child: InkWell(
                          //         onTap: () {
                          //           // var currentDate =
                          //           //     "IMG ${DateTime.now().toString()}";
                          //           // read.downloadAttachment(
                          //           //     serverPath:
                          //           //         "${Singletons.I.environment.config.chatAttachmentUrl}images/${imageList.first.imageServerPath}",
                          //           //     fileName:
                          //           //         "${currentDate.replaceAll(" ", "_").replaceAll(RegExp('[^A-Za-z0-9_]'), "")}.jpg",
                          //           //     message: _message);
                          //           List<String> serverPaths = [];
                          //           List<String> fileNames = [];
                          //           for (int i = 0; i < imageList.length; i++) {
                          //             serverPaths.add(
                          //                 "${Singletons.I.environment.config.chatAttachmentUrl}images/${imageList[i].imageServerPath}");
                          //             var currentDate =
                          //                 "IMG ${DateTime.now().toString()}";
                          //             fileNames.add(
                          //                 "${currentDate.replaceAll(" ", "_").replaceAll(RegExp('[^A-Za-z0-9_]'), "")}.jpg");
                          //           }
                          //           read.downloadAttachment(
                          //             serverPaths: serverPaths,
                          //             fileNames: fileNames,
                          //             message: _message,
                          //           );
                          //         },
                          //         child: Container(
                          //           padding: const EdgeInsets.all(8),
                          //           decoration: BoxDecoration(
                          //               color: Colors.black.withOpacity(0.3),
                          //               shape: BoxShape.circle),
                          //           height: 8,
                          //           width: 8,
                          //           child: const AppImage.asset(
                          //             AppImages.download,
                          //             color: AppColor.white,
                          //             height: 30,
                          //             width: 30,
                          //           ),
                          //         ),
                          //       ),
                          //     ),
                          //   ]
                          // else  if (_message.readStatus ==
                          //       ReadStatus.downloading.index) ...[
                          //     Positioned(
                          //       child: commonCircleProgress(context),
                          //       right: 75,
                          //       left: 75,
                          //       top: 75,
                          //       bottom: 75,
                          //     ),
                          //   ],
                          // // ],
                          if (_message.readStatus == ReadStatus.fail.index) ...[
                            Positioned(
                              bottom: 6,
                              right: 6,
                              child: InkWell(
                                onTap: () {
                                  final chat = imageList.isNotEmpty
                                      ? imageList.first.chat
                                      : '';
                                  read.onSelectImage(
                                      imageList
                                          .map((e) => e.imageLocalPath)
                                          .toList(),
                                      messageData: _message,
                                      chat: chat);
                                },
                                child: commonFailAttachment(context),
                              ),
                            ),
                          ] else if (snapshot.data == false &&
                              _message.readStatus !=
                                  ReadStatus.downloading.index) ...[
                            Positioned(
                              bottom: 6,
                              right: 6,
                              child: InkWell(
                                onTap: () {
                                  List<String> serverPaths = [];
                                  List<String> fileNames = [];
                                  for (int i = 0; i < imageList.length; i++) {
                                    serverPaths.add(
                                        "${Singletons.I.environment.config.chatAttachmentUrl}images/${imageList[i].imageServerPath}");
                                    var currentDate =
                                        "IMG ${DateTime.now().toString()}";
                                    fileNames.add(
                                        "${currentDate.replaceAll(" ", "_").replaceAll(RegExp('[^A-Za-z0-9_]'), "")}.jpg");
                                  }
                                  read.downloadAttachment(
                                    serverPaths: serverPaths,
                                    fileNames: fileNames,
                                    message: _message,
                                  );
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                      color: Colors.black.withOpacity(0.3),
                                      shape: BoxShape.circle),
                                  height: 30,
                                  width: 30,
                                  child: const AppImage.asset(
                                    AppImages.download,
                                    color: AppColor.white,
                                    height: 30,
                                    width: 30,
                                  ),
                                ),
                              ),
                            ),
                          ] else if (_message.readStatus ==
                                  ReadStatus.pending.index ||
                              _message.readStatus ==
                                  ReadStatus.downloading.index) ...[
                            Positioned(
                              bottom: 6,
                              right: 6,
                              child: Stack(
                                children: [
                                  commonCircleProgress(
                                      context), // Display circular progress
                                  // const Positioned.fill( // Positioned to fill the entire Stack
                                  //   child: Center( // Center the text widget
                                  //     child: Text("99+",
                                  //       style: TextStyle(fontSize: 12),
                                  //     ),
                                  //   ),
                                  // ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      );
                    }),
                if (imageList.isNotEmpty &&
                    imageList.first.chat != null &&
                    imageList.first.chat!.isNotEmpty)
                  Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 8,
                      ),
                      child: linkifyWidget(context, imageList.first.chat ?? '',
                          isReceived, read))
              ],
            ),
    );

    return imageMsgView;
  }

  Widget getLocationMessageView(
      {required BuildContext context, required bool isReceived}) {
    var read;

    if (_message.convType == ConvType.user.index + 1) {
      read = context.read<ChatProvider>();
    } else if (_message.convType == ConvType.business.index + 1) {
      read = context.read<BusinessChatProvider>();
    } else {
      read = context.read<GroupChatProvider>();
    }

    /*GeoTag locationData;
    if (_message.convType == ConvType.group.index + 1) {
      Log.debug("GetMessageDataBefore: ${_message.message}");
      GroupTextMessageData groupTextMessageData =
      GroupTextMessageData.fromJson(jsonDecode(_message.message ?? ""));
      Log.debug("GetMessageData: ${groupTextMessageData.message}");
      locationData =
          GeoTag.fromJson(jsonDecode(groupTextMessageData.message ?? ""));
    } else {
      locationData = GeoTag.fromJson(jsonDecode(_message.message ?? ""));
    }

    // GeoTag locationData = GeoTag.fromJson(jsonDecode(_message.message ?? ""));
    chatMessageContentView =
        commonBackgroundContainer(context, message: _message, onPress: () {
          if (read.isLongPress) {
            read.onMessageTap(message: _message);
          } else {
            Navigator.of(context).pushNamed(
              MapRouteView.routeName,
              arguments: MapRouteArgument(
                source: LatLng(Singletons.I.pref.currentLocation?.latitude ?? 0,
                    Singletons.I.pref.currentLocation?.longitude ?? 0),
                destination: LatLng(locationData.coordinates.last,
                    locationData.coordinates.first),
              ),
            );
          }
        },
            isReceived: isReceived,
            child: SizedBox(
              width: 200,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8.0),
                    child: Image.network(
                      'https://maps.googleapis.com/maps/api/staticmap?center=${locationData.coordinates.last},${locationData.coordinates.first}&&markers=color:red%7C${locationData.coordinates.last},${locationData.coordinates.first}&zoom=16&key=${AppConstants.googleApiKey}&size=200x200',
                    ),
                  ),
                  const Gap(8),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          locationData.name ?? locationData.address ?? "",
                          style: Theme.of(context).textTheme.headlineLarge,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ));*/

    GeoTag locationData;
    try {
      if (_message.convType == ConvType.group.index + 1) {
        Log.debug("GetMessageDataBefore: ${_message.message}");
        GroupTextMessageData groupTextMessageData =
            GroupTextMessageData.fromJson(jsonDecode(_message.message ?? ""));
        Log.debug("GetMessageData: ${groupTextMessageData.message}");
        locationData =
            GeoTag.fromJson(jsonDecode(groupTextMessageData.message ?? ""));
      } else {
        locationData = GeoTag.fromJson(jsonDecode(_message.message ?? ""));
      }
    } catch (e) {
      debugPrint('Error occurred in GeoTag: $e');
      return commonBackgroundContainer(context,
          child: const SizedBox.shrink(),
          isReceived: isReceived,
          message: _message);
    }

    // GeoTag locationData = GeoTag.fromJson(jsonDecode(_message.message ?? ""));
    var locationMsgView =
        commonBackgroundContainer(context, message: _message, onPress: () {
      if (read.isLongPress) {
        read.onMessageTap(message: _message);
      } else {
        Navigator.of(context).pushNamed(
          MapRouteView.routeName,
          arguments: MapRouteArgument(
            source: LatLng(Singletons.I.pref.currentLocation?.latitude ?? 0,
                Singletons.I.pref.currentLocation?.longitude ?? 0),
            destination: LatLng(
                locationData.coordinates.last, locationData.coordinates.first),
          ),
        );
      }
    },
            isReceived: isReceived,
            child: SizedBox(
              width: 200,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8.0),
                    child: Image.network(
                      'https://maps.googleapis.com/maps/api/staticmap?center=${locationData.coordinates.last},${locationData.coordinates.first}&&markers=color:red%7C${locationData.coordinates.last},${locationData.coordinates.first}&zoom=16&key=${AppConstants.googleApiKey}&size=200x200',
                    ),
                  ),
                  const Gap(8),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          locationData.name ?? locationData.address.toString(),
                          style: Theme.of(context).textTheme.headlineLarge,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ));

    return locationMsgView;
  }

  Widget getGrpTextMessageView(
      {required BuildContext context,
      required bool isReceived,
      bool isFromReply = false}) {
    /*Log.debug("GetGroupMessageData: ${_message.message}");
    GroupTextMessageData groupTextMessageData = GroupTextMessageData.fromJson(jsonDecode(_message.message ?? ""));
    Log.debug("GetSimpleTextDataFromChat: ${groupTextMessageData.toJson()}");
    var grpTextMsgView = isReceived && _message.deletedStatus == DeleteStatus.deleteForEveryOne.index
        ? commonDeletedText(context, isReceived)
        : !isReceived && (_message.deletedStatus == DeleteStatus.deleteForEveryOne.index || _message.deletedStatus == DeleteStatus.deleteForMe.index)
            ? commonDeletedText(context, isReceived)
            : Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadiusDirectional.only(
                    topStart: const Radius.circular(12),
                    topEnd: const Radius.circular(12),
                    bottomStart: isReceived ? Radius.zero : const Radius.circular(12),
                    bottomEnd: isReceived ? const Radius.circular(12) : Radius.zero,
                  ),
                  color: isReceived ? context.colorScheme.onTertiary : AppColor.beige,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (_message.isForwarded ?? false) ...[
                      commonForwardText(context, isReceived),
                    ],
                    if (_message.isEdited == 1) ...[
                      commonEditedText(context, isReceived),
                    ],
                    FutureBuilder(
                      future: checkOnlyEmoji(groupTextMessageData.message ?? ""),
                      builder: (context, snapshot) {
                        // Log.debug("CheckImageSnapShot: ${snapshot.data}");
                        return snapshot.data == true
                            ? Text(
                                groupTextMessageData.message ?? "",
                                style: isReceived
                                    ? Theme.of(context).textTheme.headlineLarge?.copyWith(
                                          color: context.colorScheme.onPrimary,
                                          fontSize: getEmojiSize(groupTextMessageData.message ?? ""),
                                        )
                                    : Theme.of(context).textTheme.headlineLarge?.copyWith(
                                          color: AppColor.primary,
                                          fontSize: getEmojiSize(groupTextMessageData.message ?? ""),
                                        ),
                              )
                            : Text.rich(
                                TextSpan(
                                  children: getTextWithEmoji(groupTextMessageData.message ?? "", context, isReceived),
                                ),
                              );
                      },
                    ),
                  ],
                ),
              );*/
    // if()
    GroupTextMessageData groupTextMessageData =
        GroupTextMessageData.fromJson(jsonDecode(_message.message ?? ""));
    var grpTextMsgView = isReceived &&
            _message.deletedStatus == DeleteStatus.deleteForEveryOne.index
        ? commonDeletedText(context, isReceived)
        : !isReceived &&
                (_message.deletedStatus ==
                        DeleteStatus.deleteForEveryOne.index ||
                    _message.deletedStatus == DeleteStatus.deleteForMe.index)
            ? commonDeletedText(context, isReceived)
            : _message.deletedStatus == DeleteStatus.none.index
                ? Container(
                    padding: isFromReply
                        ? const EdgeInsets.symmetric(vertical: 2, horizontal: 4)
                        : const EdgeInsets.all(12),
                    decoration: isFromReply
                        ? null
                        : BoxDecoration(
                            borderRadius: BorderRadiusDirectional.only(
                              topStart: const Radius.circular(12),
                              topEnd: const Radius.circular(12),
                              bottomStart: isReceived
                                  ? Radius.zero
                                  : const Radius.circular(12),
                              bottomEnd: isReceived
                                  ? const Radius.circular(12)
                                  : Radius.zero,
                            ),
                            color: isReceived
                                ? context.colorScheme.onTertiary
                                : AppColor.beige,
                          ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if ((_message.isForwarded ?? false) &&
                            !isFromReply) ...[
                          commonForwardText(context, isReceived),
                        ],
                        if (_message.isEdited == true && !isFromReply) ...[
                          commonEditedText(context, isReceived),
                        ],
                        FutureBuilder(
                          future: checkOnlyEmoji(
                              groupTextMessageData.message ?? ""),
                          builder: (context, snapshot) {
                            // Log.debug("CheckImageSnapShot: ${snapshot.data}");
                            return snapshot.data == true
                                    ? Text(
                                        groupTextMessageData.message.toString(),
                                        style: isReceived
                                            ? Theme.of(context)
                                                .textTheme
                                                .headlineLarge
                                                ?.copyWith(
                                                  color: context
                                                      .colorScheme.onPrimary,
                                                  fontSize: getEmojiSize(
                                                      groupTextMessageData
                                                              .message ??
                                                          ""),
                                                )
                                            : Theme.of(context)
                                                .textTheme
                                                .headlineLarge
                                                ?.copyWith(
                                                  color: AppColor.primary,
                                                  fontSize: getEmojiSize(
                                                      groupTextMessageData
                                                              .message ??
                                                          ""),
                                                ),
                                      )
                                    : /*isContainsEmoji(_message.message ?? "") ? Text.rich(
                              TextSpan(
                                children: getTextWithEmoji(_message.message ?? "", context, isReceived),
                              ),
                            ) :*/
                                    Linkify(
                                        onOpen: (link) {
                                          if (link is TagElement) {
                                            handleTagTap(
                                                userId: link.userId,
                                                context: context);
                                          } else {
                                            // Handle other links if needed
                                            openLink(link);
                                          }
                                        },
                                        text:
                                            groupTextMessageData.message ?? "",
                                        options: const LinkifyOptions(
                                            humanize: false),
                                        textScaleFactor: 1,
                                        linkStyle: TextStyle(
                                          color: isReceived
                                              ? Colors.orange
                                              : Colors.orange,
                                          fontSize: 14,
                                          textBaseline: TextBaseline.alphabetic,
                                          decoration: TextDecoration.none,
                                        ),
                                        linkifiers: [
                                          TagLinkifier(
                                              userList: context
                                                  .read<GroupChatProvider>()
                                                  .allAdminAndMemberData,
                                              onTagTap: (userId) {
                                                handleTagTap(
                                                    userId: userId,
                                                    context: context);
                                              }),
                                        ],
                                        style: isReceived
                                            ? Theme.of(context)
                                                .textTheme
                                                .headlineLarge
                                                ?.copyWith(
                                                  color: isFromReply
                                                      ? context.colorScheme
                                                          .onSecondary
                                                      : context.colorScheme
                                                          .onPrimary,
                                                )
                                            : Theme.of(context)
                                                .textTheme
                                                .headlineLarge
                                                ?.copyWith(
                                                  color: isFromReply
                                                      ? context.colorScheme
                                                          .onSecondary
                                                      : AppColor.primary,
                                                ),
                                      )

                                //start
                                /*snapshot.data == true
                                ? Text(
                                    groupTextMessageData.message ?? "",
                                    style: isReceived
                                        ? Theme.of(context).textTheme.headlineLarge?.copyWith(
                                              color: context.colorScheme.onPrimary,
                                              fontSize: getEmojiSize(groupTextMessageData.message ?? ""),
                                            )
                                        : Theme.of(context).textTheme.headlineLarge?.copyWith(
                                              color: AppColor.primary,
                                              fontSize: getEmojiSize(groupTextMessageData.message ?? ""),
                                            ),
                                  )
                                : Text.rich(
                                    TextSpan(
                                      children: getTextWithEmoji(groupTextMessageData.message ?? "", context, isReceived,
                                          isReply: isFromReply),
                                      style: isReceived
                                          ? Theme.of(context).textTheme.headlineLarge?.copyWith(
                                                color:
                                                    isFromReply ? context.colorScheme.onSecondary : context.colorScheme.onPrimary,
                                              )
                                          : Theme.of(context)
                                              .textTheme
                                              .headlineLarge
                                              ?.copyWith(color: isFromReply ? context.colorScheme.onSecondary : AppColor.primary),
                                    ),
                                  )*/

                                //end
                                /*Text(
                                groupTextMessageData.message ?? "",
                                style: isReceived
                                    ? Theme.of(context).textTheme.headlineLarge?.copyWith(
                                          color: isFromReply ? context.colorScheme.onSecondary : context.colorScheme.onPrimary,
                                        )
                                    : Theme.of(context)
                                        .textTheme
                                        .headlineLarge
                                        ?.copyWith(color: isFromReply ? context.colorScheme.onSecondary : AppColor.primary),
                              )*/
                                ;
                          },
                        ),
                      ],
                    ),
                  )
                : commonDeletedText(context, isReceived);
    return grpTextMsgView;
  }

  Widget getContactMessageView(
      {required BuildContext context, required bool isReceived}) {
    var read;

    if (_message.convType == ConvType.user.index + 1) {
      read = context.read<ChatProvider>();
    } else if (_message.convType == ConvType.business.index + 1) {
      read = context.read<BusinessChatProvider>();
    } else {
      read = context.read<GroupChatProvider>();
    }

    /*SyncContactDataResponse contactDataResponse;
    if (_message.convType == ConvType.group.index + 1) {
      Log.debug("GetMessageDataBefore: ${_message.message}");
      GroupTextMessageData groupTextMessageData =
      GroupTextMessageData.fromJson(jsonDecode(_message.message ?? ""));
      Log.debug("GetMessageData: ${groupTextMessageData.message}");
      contactDataResponse = SyncContactDataResponse.fromJson(
          jsonDecode(groupTextMessageData.message ?? ""));
    } else {
      contactDataResponse = SyncContactDataResponse.fromJson(
          jsonDecode(_message.message ?? ""));
    }

    // SyncContactDataResponse contactDataResponse = SyncContactDataResponse.fromJson(jsonDecode(_message.message ?? ""));

    chatMessageContentView = commonBackgroundContainer(
      context,
      message: _message,
      onPress: () async {
        if (read.isLongPress) {
          read.onMessageTap(message: _message);
        }
      },
      isReceived: isReceived,
      child: FutureBuilder(
          future: isNumberExist(
              context: context, mobile: contactDataResponse.mobile),
          builder: (context, snapshot) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                          color: context.colorScheme.background,
                          borderRadius: BorderRadius.circular(8)),
                      child: AppImage.squareAsset(
                        AppImages.myContacts,
                        fit: BoxFit.cover,
                        color: context.colorScheme.onSurfaceVariant,
                        size: 22,
                      ),
                    ),
                    const Gap(8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            contactDataResponse.name,
                            style: Theme.of(context).textTheme.headlineLarge,
                          ),
                          const Gap(4),
                          Text(
                            contactDataResponse.mobile,
                            style: Theme.of(context).textTheme.headlineLarge,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const Gap(12),
                if (snapshot.data == true) ...[
                  Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            read.addContactDialog(contactDataResponse);
                          },
                          child: Container(
                            decoration: BoxDecoration(
                                color: context.colorScheme.primary,
                                borderRadius: BorderRadius.circular(35)),
                            padding: const EdgeInsets.symmetric(
                                vertical: 8, horizontal: 8),
                            child: Text(
                              "add contact",
                              textAlign: TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineLarge
                                  ?.copyWith(
                                  color: context.colorScheme.background),
                            ),
                          ),
                        ),
                      ),
                      const Gap(8),
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            callOnNumber(contactDataResponse.mobile);
                          },
                          child: Container(
                            decoration: BoxDecoration(
                                color: context.colorScheme.primary,
                                borderRadius: BorderRadius.circular(35)),
                            padding: const EdgeInsets.symmetric(
                                vertical: 8, horizontal: 8),
                            child: Text(
                              "call",
                              textAlign: TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineLarge
                                  ?.copyWith(
                                  color: context.colorScheme.background),
                            ),
                          ),
                        ),
                      )
                    ],
                  )
                ] else ...[
                  InkWell(
                    onTap: () {
                      callOnNumber(contactDataResponse.mobile);
                    },
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: context.colorScheme.primary,
                          borderRadius: BorderRadius.circular(35)),
                      padding: const EdgeInsets.symmetric(
                          vertical: 8, horizontal: 8),
                      child: Text(
                        "call",
                        textAlign: TextAlign.center,
                        style: Theme.of(context)
                            .textTheme
                            .headlineLarge
                            ?.copyWith(color: context.colorScheme.background),
                      ),
                    ),
                  )
                ],
              ],
            );
          }),
    );*/

    SyncContactDataResponse contactDataResponse;
    try {
      if (_message.convType == ConvType.group.index + 1) {
        // Log.debug("GetMessageDataBefore: ${_message.message}");
        GroupTextMessageData groupTextMessageData =
            GroupTextMessageData.fromJson(jsonDecode(_message.message ?? ""));
        // Log.debug("GetMessageData: ${groupTextMessageData.message}");
        contactDataResponse = SyncContactDataResponse.fromJson(
            jsonDecode(groupTextMessageData.message ?? ""));
      } else {
        contactDataResponse = SyncContactDataResponse.fromJson(
            jsonDecode(_message.message ?? ""));
      }
    } catch (e) {
      debugPrint("Error Occured in contactDataResponse : $e");
      return commonBackgroundContainer(context,
          child: const SizedBox.shrink(),
          isReceived: isReceived,
          message: _message);
    }

    var contactMsgView = commonBackgroundContainer(
      context,
      message: _message,
      onPress: () async {
        if (read.isLongPress) {
          read.onMessageTap(message: _message);
        }
      },
      isReceived: isReceived,
      child: FutureBuilder(
          future: isNumberExist(
              context: context, mobile: contactDataResponse.mobile),
          builder: (context, snapshot) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                          color: context.colorScheme.background,
                          borderRadius: BorderRadius.circular(8)),
                      child: AppImage.squareAsset(
                        AppImages.myContacts,
                        fit: BoxFit.cover,
                        color: context.colorScheme.onSurfaceVariant,
                        size: 22,
                      ),
                    ),
                    const Gap(8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            contactDataResponse.name.toString(),
                            style: Theme.of(context).textTheme.headlineLarge,
                          ),
                          const Gap(4),
                          Text(
                            contactDataResponse.mobile.toString(),
                            style: Theme.of(context).textTheme.headlineLarge,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const Gap(12),
                if (snapshot.data == true) ...[
                  Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            read.addContactDialog(contactDataResponse);
                          },
                          child: Container(
                            decoration: BoxDecoration(
                                color: context.colorScheme.primary,
                                borderRadius: BorderRadius.circular(35)),
                            padding: const EdgeInsets.symmetric(
                                vertical: 8, horizontal: 8),
                            child: Text(
                              "add contact",
                              textAlign: TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineLarge
                                  ?.copyWith(
                                      color: context.colorScheme.background),
                            ),
                          ),
                        ),
                      ),
                      const Gap(8),
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            callOnNumber(contactDataResponse.mobile);
                          },
                          child: Container(
                            decoration: BoxDecoration(
                                color: context.colorScheme.primary,
                                borderRadius: BorderRadius.circular(35)),
                            padding: const EdgeInsets.symmetric(
                                vertical: 8, horizontal: 8),
                            child: Text(
                              "call",
                              textAlign: TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineLarge
                                  ?.copyWith(
                                      color: context.colorScheme.background),
                            ),
                          ),
                        ),
                      )
                    ],
                  )
                ] else ...[
                  InkWell(
                    onTap: () {
                      callOnNumber(contactDataResponse.mobile);
                    },
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: context.colorScheme.primary,
                          borderRadius: BorderRadius.circular(35)),
                      padding: const EdgeInsets.symmetric(
                          vertical: 8, horizontal: 8),
                      child: Text(
                        "call",
                        textAlign: TextAlign.center,
                        style: Theme.of(context)
                            .textTheme
                            .headlineLarge
                            ?.copyWith(color: context.colorScheme.background),
                      ),
                    ),
                  )
                ],
              ],
            );
          }),
    );

    return contactMsgView;
  }

  Widget getAudioMessageView(
      {required BuildContext context, required bool isReceived}) {
    var read;

    if (_message.convType == ConvType.user.index + 1) {
      read = context.read<ChatProvider>();
    } else if (_message.convType == ConvType.business.index + 1) {
      read = context.read<BusinessChatProvider>();
    } else {
      read = context.read<GroupChatProvider>();
    }

    // AudioData audioData;
    // if (_message.convType == ConvType.group.index + 1) {
    //   //   Log.debug("GetMessageDataBefore: ${_message.message}");
    //   GroupTextMessageData groupTextMessageData =
    //       GroupTextMessageData.fromJson(jsonDecode(_message.message ?? ""));
    //   // Log.debug("GetMessageData: ${groupTextMessageData.message}");
    //   audioData =
    //       AudioData.fromJson(jsonDecode(groupTextMessageData.message ?? ""));
    // } else {
    //   audioData = AudioData.fromJson(jsonDecode(_message.message ?? ""));
    // }
    // AudioData audioData = AudioData.fromJson(jsonDecode(_message.message ?? ""));
    // Log.debug("GetAudioData: ${audioData.toJson()}");

    List<AudioData> audioList = [];
    try {
      if (_message.convType == ConvType.group.index + 1) {
        GroupTextMessageData groupTextMessageData =
            GroupTextMessageData.fromJson(jsonDecode(_message.message ?? ""));
        audioList = (jsonDecode(groupTextMessageData.message ?? "") is List
                ? jsonDecode(groupTextMessageData.message ?? "") as List
                : [jsonDecode(groupTextMessageData.message ?? "")])
            .map((data) => AudioData.fromJson(data))
            .toList();
      } else {
        audioList = (jsonDecode(_message.message ?? "") is List
                ? jsonDecode(_message.message ?? "") as List
                : [jsonDecode(_message.message ?? "")])
            .map((data) => AudioData.fromJson(data))
            .toList();
      }
    } catch (e) {
      debugPrint("Error Occured in audioData : $e");
      return commonBackgroundContainer(context,
          child: const SizedBox.shrink(),
          isReceived: isReceived,
          message: _message);
    }

    var audioMsgView = commonBackgroundContainer(
      context,
      message: _message,
      onPress: () async {
        if (audioList.isNotEmpty) {
          if (read.isLongPress) {
            read.onMessageTap(message: _message);
          }
          // else {
          // if (await checkFileExistsOrNot(_message)) {
          //   openFile(audioData.audioLocalPath);
          // }
          // }
        }
      },
      isReceived: isReceived,
      child: audioList.isEmpty
          ? const SizedBox.shrink()
          : Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FutureBuilder(
                  future: checkFileExistsOrNot(_message),
                  builder: (context, snapshot) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Column(
                            mainAxisSize: MainAxisSize.min,
                            children: audioList
                                .map((audioData) => Padding(
                                      padding: const EdgeInsets.all(8),
                                      child: InkWell(
                                        onTap: () async {
                                          if (await checkFileExistsOrNot(
                                              _message)) {
                                            openFile(audioData.audioLocalPath);
                                          }
                                        },
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Container(
                                              padding: const EdgeInsets.all(6),
                                              decoration: BoxDecoration(
                                                  color: context
                                                      .colorScheme.background,
                                                  borderRadius:
                                                      BorderRadius.circular(8)),
                                              child: const AppImage.squareAsset(
                                                AppImages.audioIcon,
                                                fit: BoxFit.cover,
                                                size: 22,
                                              ),
                                            ),
                                            const Gap(8),
                                            Expanded(
                                              child: Text(
                                                audioData.audioName.toString(),
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .headlineLarge,
                                              ),
                                            ),
                                            const Gap(8),

                                            // if (_message.readStatus ==
                                            //     ReadStatus.fail.index) ...[
                                            //   InkWell(
                                            //     onTap: () {
                                            //       read.pickAudio(
                                            //           messageData: _message,
                                            //           selectedAudioPath:
                                            //               audioData.audioLocalPath);
                                            //     },
                                            //     child: commonFailAttachment(context),
                                            //   ),
                                            // ] else if (snapshot.data == false &&
                                            //     _message.readStatus !=
                                            //         ReadStatus.downloading.index) ...[
                                            //   InkWell(
                                            //     onTap: () {
                                            //             List<String> serverPaths = [];
                                            //       List<String> fileNames = [];
                                            //       for (int i = 0;
                                            //           i < audioList.length;
                                            //           i++) {
                                            //         serverPaths.add(
                                            //             "${Singletons.I.environment.config.chatAttachmentUrl}audio/${audioList[i].audioServerPath}");

                                            //         fileNames.add(audioList[i].audioName);
                                            //       }
                                            //       print('======>>>>${serverPaths}');
                                            //       print('======>>>>${fileNames}');
                                            //       read.downloadAttachment(
                                            //         serverPaths: serverPaths,
                                            //         fileNames: fileNames,
                                            //         message: _message,
                                            //       );
                                            //       // read.downloadAttachment(
                                            //       //     serverPath:
                                            //       //         "${Singletons.I.environment.config.chatAttachmentUrl}audio/${audioData.audioServerPath}",
                                            //       //     fileName: audioData.audioName,
                                            //       //     message: _message);
                                            //     },
                                            //     child: Container(
                                            //       padding: const EdgeInsets.all(8),
                                            //       decoration: BoxDecoration(
                                            //           color:
                                            //               Colors.black.withOpacity(0.3),
                                            //           shape: BoxShape.circle),
                                            //       height: 30,
                                            //       width: 30,
                                            //       child: const AppImage.asset(
                                            //         AppImages.download,
                                            //         color: AppColor.white,
                                            //         height: 30,
                                            //         width: 30,
                                            //       ),
                                            //     ),
                                            //   ),
                                            // ] else if (_message.readStatus ==
                                            //         ReadStatus.pending.index ||
                                            //     _message.readStatus ==
                                            //         ReadStatus.downloading.index) ...[
                                            //   commonCircleProgress(context)
                                            // ],
                                          ],
                                        ),
                                      ),
                                    ))
                                .toList()),
                        if (_message.readStatus == ReadStatus.fail.index) ...[
                          InkWell(
                            onTap: () {
                              // read.pickAudio(
                              //     messageData: _message,
                              //     selectedAudioPath: audioList.map((e) => e.audioLocalPath).toList());
                              final chat = audioList.isNotEmpty
                                  ? audioList.first.chat
                                  : '';
                              read.sendAudioMessage(
                                  messageData: _message,
                                  selectedAudioPaths: audioList
                                      .map((e) => e.audioLocalPath)
                                      .toList());
                            },
                            child: commonFailAttachment(context),
                          ),
                        ] else if (snapshot.data == false &&
                            _message.readStatus !=
                                ReadStatus.downloading.index) ...[
                          InkWell(
                            onTap: () {
                              List<String> serverPaths = [];
                              List<String> fileNames = [];
                              for (int i = 0; i < audioList.length; i++) {
                                serverPaths.add(
                                    "${Singletons.I.environment.config.chatAttachmentUrl}audio/${audioList[i].audioServerPath}");

                                fileNames.add(audioList[i].audioName);
                              }
                              read.downloadAttachment(
                                serverPaths: serverPaths,
                                fileNames: fileNames,
                                message: _message,
                              );
                              // read.downloadAttachment(
                              //     serverPath:
                              //         "${Singletons.I.environment.config.chatAttachmentUrl}audio/${audioData.audioServerPath}",
                              //     fileName: audioData.audioName,
                              //     message: _message);
                            },
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                  color: Colors.black.withOpacity(0.3),
                                  shape: BoxShape.circle),
                              height: 30,
                              width: 30,
                              child: const AppImage.asset(
                                AppImages.download,
                                color: AppColor.white,
                                height: 30,
                                width: 30,
                              ),
                            ),
                          ),
                        ] else if (_message.readStatus ==
                                ReadStatus.pending.index ||
                            _message.readStatus ==
                                ReadStatus.downloading.index) ...[
                          commonCircleProgress(context)
                        ],
                      ],
                    );
                  },
                ),
                if (audioList.isNotEmpty &&
                    audioList.first.chat != null &&
                    audioList.first.chat!.isNotEmpty)
                  Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 8,
                      ),
                      child: linkifyWidget(context, audioList.first.chat ?? '',
                          isReceived, read))
              ],
            ),
    );

    return audioMsgView;
  }

  Widget getVoiceMessageView(
      {required BuildContext context, required bool isReceived}) {
    var read;

    if (_message.convType == ConvType.user.index + 1) {
      read = context.read<ChatProvider>();
    } else if (_message.convType == ConvType.business.index + 1) {
      read = context.read<BusinessChatProvider>();
    } else {
      read = context.read<GroupChatProvider>();
    }

    /*AudioData audioData;
    if (_message.convType == ConvType.group.index + 1) {
      Log.debug("GetMessageDataBefore: ${_message.message}");
      GroupTextMessageData groupTextMessageData =
      GroupTextMessageData.fromJson(jsonDecode(_message.message ?? ""));
      Log.debug("GetMessageData: ${groupTextMessageData.message}");
      audioData =
          AudioData.fromJson(jsonDecode(groupTextMessageData.message ?? ""));
    } else {
      audioData = AudioData.fromJson(jsonDecode(_message.message ?? ""));
    }
    // AudioData audioData = AudioData.fromJson(jsonDecode(_message.message ?? ""));
    // Log.debug("GetAudioData: ${audioData.toJson()}");

    chatMessageContentView = commonBackgroundContainer(
      context,
      message: _message,
      onPress: () async {
        if (read.isLongPress) {
          read.onMessageTap(message: _message);
        } else {
          if (await checkFileExistsOrNot(_message)) {}
        }
      },
      isReceived: isReceived,
      child: FutureBuilder(
        future: checkFileExistsOrNot(_message),
        builder: (context, snapshot) {
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomAudioPlayer(
                filePath: audioData.audioLocalPath,
                serverFilePath: audioData.audioServerPath ?? "",
                voiceDuration: parseDuration(audioData.duration ?? "0"),
              ),
              // const Gap(8),
              // if (!isReceived) ...[
              if (_message.readStatus == ReadStatus.fail.index) ...[
                Container(
                  margin: const EdgeInsets.only(right: 8),
                  child: InkWell(
                    onTap: () {
                      read.pickAudio(
                          messageData: _message,
                          selectedAudioPath: audioData.audioLocalPath);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                          color: context.colorScheme.primary,
                          borderRadius: BorderRadius.circular(35)),
                      padding: const EdgeInsets.symmetric(
                          vertical: 5, horizontal: 10),
                      child: Text(
                        S.of(context).tbnRetry,
                        style: Theme.of(context)
                            .textTheme
                            .headlineLarge
                            ?.copyWith(color: context.colorScheme.background),
                      ),
                    ),
                  ),
                ),
              ]
              else if (_message.readStatus == ReadStatus.pending.index ||
                  _message.readStatus == ReadStatus.downloading.index) ...[
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    height: 24,
                    width: 24,
                    child: CircularProgressIndicator(
                      color: context.colorScheme.primary,
                      strokeWidth: 2,
                    ),
                  ),
                )
              ],
              // ],
            ],
          );
        },
      ),
    );*/

    // AudioData audioData;
    // if (_message.convType == ConvType.group.index + 1) {
    //   //  Log.debug("GetMessageDataBefore: ${_message.message}");
    //   GroupTextMessageData groupTextMessageData =
    //       GroupTextMessageData.fromJson(jsonDecode(_message.message ?? ""));
    //   //   Log.debug("GetMessageData: ${groupTextMessageData.message}");
    //   audioData =
    //       AudioData.fromJson(jsonDecode(groupTextMessageData.message ?? ""));
    //   debugPrint(
    //       'audioData---yyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyyy----------->>> ${audioData}');
    // } else {
    //   audioData = AudioData.fromJson(jsonDecode(_message.message ?? ""));
    //   debugPrint('duration ${audioData.duration}');
    //   debugPrint('audioLocalPath---------->>> ${audioData.audioLocalPath}');
    //   debugPrint('audioServ------->>> ${audioData.audioServerPath}');
    //   debugPrint('audioName-------------->>> ${audioData.audioName}');
    // }

    List<AudioData> audioList = [];
    final AudioData? audioData;
    try {
      if (_message.convType == ConvType.group.index + 1) {
        GroupTextMessageData groupTextMessageData =
            GroupTextMessageData.fromJson(jsonDecode(_message.message ?? ""));
        audioList = (jsonDecode(groupTextMessageData.message ?? "") is List
                ? jsonDecode(groupTextMessageData.message ?? "") as List
                : [jsonDecode(groupTextMessageData.message ?? "")])
            .map((data) => AudioData.fromJson(data))
            .toList();
      } else {
        audioList = (jsonDecode(_message.message ?? "") is List
                ? jsonDecode(_message.message ?? "") as List
                : [jsonDecode(_message.message ?? "")])
            .map((data) => AudioData.fromJson(data))
            .toList();
      }
      audioData = audioList.isNotEmpty ? audioList.first : null;
    } catch (e) {
      debugPrint('Error Occured in AudioData : $e');
      return commonBackgroundContainer(context,
          child: const SizedBox.shrink(),
          isReceived: isReceived,
          message: _message);
    }

    // AudioData audioData = AudioData.fromJson(jsonDecode(_message.message ?? ""));
    // Log.debug("GetAudioData: ${audioData.toJson()}");

    var voiceMsgView = commonBackgroundContainer(
      context,
      message: _message,
      onPress: () async {
        if (audioData != null) {
          if (read.isLongPress) {
            read.onMessageTap(message: _message);
          } else {
            if (await checkFileExistsOrNot(_message)) {}
          }
        }
      },
      isReceived: isReceived,
      child: audioData == null
          ? const SizedBox.shrink()
          : FutureBuilder(
              future: checkFileExistsOrNot(_message),
              builder: (context, snapshot) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CustomAudioPlayer(
                          filePath: audioData!.audioLocalPath,
                          serverFilePath: audioData.audioServerPath ?? "",
                          voiceDuration:
                              parseDuration(audioData.duration ?? "0"),
                        ),
                        // const Gap(8),
                        // if (!isReceived) ...[
                        if (_message.readStatus == ReadStatus.fail.index) ...[
                          Container(
                            margin: const EdgeInsets.only(right: 8),
                            child: InkWell(
                              onTap: () {
                                read.sendAudioMessage(
                                    messageData: _message,
                                    selectedAudioPaths: [
                                      audioData!.audioLocalPath
                                    ],
                                    chat: audioData.chat);
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                    color: context.colorScheme.primary,
                                    borderRadius: BorderRadius.circular(35)),
                                padding: const EdgeInsets.symmetric(
                                    vertical: 5, horizontal: 10),
                                child: Text(
                                  S.of(context).tbnRetry.toString(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineLarge
                                      ?.copyWith(
                                          color:
                                              context.colorScheme.background),
                                ),
                              ),
                            ),
                          ),
                        ] /*else if (snapshot.data == false && _message.readStatus != ReadStatus.downloading.index) ...[
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: InkWell(
                          onTap: () {
                            read.downloadAttachment(
                                serverPath:
                                    "${Singletons.I.environment.config.chatAttachmentUrl}audio/${audioData.audioServerPath}",
                                fileName: audioData.audioName,
                                message: _message);
                          },
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(color: Colors.black.withOpacity(0.3), shape: BoxShape.circle),
                            height: 30,
                            width: 30,
                            child: const AppImage.asset(
                              AppImages.download,
                              color: AppColor.white,
                              height: 30,
                              width: 30,
                            ),
                          ),
                        ),
                      ),
                    ]*/
                        else if (_message.readStatus ==
                                ReadStatus.pending.index ||
                            _message.readStatus ==
                                ReadStatus.downloading.index) ...[
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: SizedBox(
                              height: 24,
                              width: 24,
                              child: CircularProgressIndicator(
                                color: context.colorScheme.primary,
                                strokeWidth: 2,
                              ),
                            ),
                          )
                        ],
                        // ],
                      ],
                    ),
                    if (audioList.isNotEmpty &&
                        audioList.first.chat != null &&
                        audioList.first.chat!.isNotEmpty)
                      Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 15, horizontal: 16),
                          child: linkifyWidget(context,
                              audioList.first.chat ?? '', isReceived, read))
                  ],
                );
              },
            ),
    );

    return voiceMsgView;
  }

  Widget getVideoMessageView(
      {required BuildContext context, required bool isReceived}) {
    var read;

    if (_message.convType == ConvType.user.index + 1) {
      read = context.read<ChatProvider>();
    } else if (_message.convType == ConvType.business.index + 1) {
      read = context.read<BusinessChatProvider>();
    } else {
      read = context.read<GroupChatProvider>();
    }

    // VideoData videoData;
    // if (_message.convType == ConvType.group.index + 1) {
    //   //  Log.debug("GetMessageDataBefore: ${_message.message}");
    //   GroupTextMessageData groupTextMessageData =
    //       GroupTextMessageData.fromJson(jsonDecode(_message.message ?? ""));
    //   //  Log.debug("GetMessageData: ${groupTextMessageData.message}");
    //   videoData =
    //       VideoData.fromJson(jsonDecode(groupTextMessageData.message ?? ""));
    // } else {
    //   videoData = VideoData.fromJson(jsonDecode(_message.message ?? ""));
    // }
    // VideoData videoData = VideoData.fromJson(jsonDecode(_message.message ?? ""));
    // Log.debug("GetVideoData: ${videoData.toJson()}");

    List<VideoData> videoList = [];
    try {
      if (_message.convType == ConvType.group.index + 1) {
        GroupTextMessageData groupTextMessageData =
            GroupTextMessageData.fromJson(jsonDecode(_message.message ?? ""));
        videoList = (jsonDecode(groupTextMessageData.message ?? "") is List
                ? jsonDecode(groupTextMessageData.message ?? "") as List
                : [jsonDecode(groupTextMessageData.message ?? "")])
            .map((data) => VideoData.fromJson(data))
            .toList();
      } else {
        videoList = (jsonDecode(_message.message ?? "") is List
                ? jsonDecode(_message.message ?? "") as List
                : [jsonDecode(_message.message ?? "")])
            .map((data) => VideoData.fromJson(data))
            .toList();
      }
    } catch (e) {
      debugPrint('Error Occured in VideoData : $e');
      return commonBackgroundContainer(context,
          child: const SizedBox.shrink(),
          isReceived: isReceived,
          message: _message);
    }

    var videoMsgView = commonBackgroundContainer(context, message: _message,
        onPress: () async {
      if (videoList.isNotEmpty) {
        if (read.isLongPress) {
          read.onMessageTap(message: _message);
        } else {
          // if (await checkFileExistsOrNot(_message)) {
          //   openFile(videoList.first.videoLocalPath);
          // }
          showDialog(
            context: context,
            builder: (BuildContext dtx) {
              return Dialog(
                child: SizedBox(
                  width: double.infinity,
                  height: context.height * 0.65, // Adjust height as needed
                  child: FutureBuilder(
                      future: checkFileExistsOrNot(_message),
                      builder: (context, snapshot) {
                        return Stack(
                          alignment: Alignment.center,
                          children: [
                            CarouselSlider(
                              options: CarouselOptions(
                                height: context.height * 0.6,
                                enlargeCenterPage: true,
                                enableInfiniteScroll: false,
                                initialPage: 0,
                                autoPlay: false,
                              ),
                              items: videoList.map((url) {
                                return Builder(
                                  builder: (BuildContext context) {
                                    return InkWell(
                                      onTap: () async {
                                        if (await checkFileExistsOrNot(
                                            _message)) {
                                          openFile(url.videoLocalPath);
                                        }
                                      },
                                      child: Container(
                                        width:
                                            MediaQuery.of(context).size.width,
                                        alignment: Alignment.center,
                                        margin: const EdgeInsets.symmetric(
                                            horizontal: 5.0),
                                        decoration: const BoxDecoration(
                                          color: Colors.white,
                                        ),
                                        child: (snapshot.data == true)
                                            ? Stack(
                                                alignment: Alignment.center,
                                                children: [
                                                    if (snapshot.data ==
                                                        true) ...[
                                                      ClipRRect(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(20),
                                                        child:
                                                            url.videoLocalThumbnail
                                                                    .isEmpty
                                                                ? AppImage
                                                                    .asset(
                                                                    AppImages
                                                                        .videoPlaceholder,
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    height: context
                                                                        .width,
                                                                    width: context
                                                                        .width,
                                                                  )
                                                                : Image.file(
                                                                    File(url
                                                                        .videoLocalThumbnail),
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    height: context
                                                                        .width,
                                                                    width: context
                                                                        .width,
                                                                    // color: isReceived ? context.colorScheme.onBackground : AppColor.white,
                                                                  ),
                                                      ),
                                                      if (url
                                                          .videoLocalThumbnail
                                                          .isNotEmpty) ...[
                                                        Align(
                                                          alignment:
                                                              Alignment.center,
                                                          child: Container(
                                                            padding:
                                                                const EdgeInsets
                                                                    .all(8),
                                                            decoration: BoxDecoration(
                                                                color: Colors
                                                                    .black
                                                                    .withOpacity(
                                                                        0.5),
                                                                shape: BoxShape
                                                                    .circle),
                                                            height: 50,
                                                            width: 50,
                                                            child:
                                                                const AppImage
                                                                    .asset(
                                                              AppImages
                                                                  .playIcon,
                                                              color: AppColor
                                                                  .white,
                                                              height: 30,
                                                              width: 30,
                                                            ),
                                                          ),
                                                        ),
                                                      ]
                                                    ] else ...[
                                                      ClipRRect(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(20),
                                                        child: AppImage
                                                            .squareNetwork(
                                                          "${Singletons.I.environment.config.chatAttachmentUrl}video/${url.videoResponse?.thumbnail}",
                                                          size: context.width,
                                                          fit: BoxFit.cover,
                                                          radius: 12,
                                                          placeHolder: AppImages
                                                              .videoPlaceholder,
                                                        ),
                                                      ).blurred(
                                                          blur: 8,
                                                          colorOpacity: 0),
                                                      Align(
                                                        alignment:
                                                            Alignment.center,
                                                        child: Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(8),
                                                          decoration: BoxDecoration(
                                                              color: Colors
                                                                  .black
                                                                  .withOpacity(
                                                                      0.5),
                                                              shape: BoxShape
                                                                  .circle),
                                                          height: 50,
                                                          width: 50,
                                                          child: const AppImage
                                                              .asset(
                                                            AppImages.playIcon,
                                                            color:
                                                                AppColor.white,
                                                            height: 30,
                                                            width: 30,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ])
                                            : ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                                child: AppImage.squareNetwork(
                                                  "${Singletons.I.environment.config.chatAttachmentUrl}video/${url.videoResponse?.thumbnail}",
                                                  size: context.width * 2 / 2,
                                                  fit: BoxFit.cover,
                                                  radius: 12,
                                                  placeHolder: AppImages
                                                      .galleryPlaceholder,
                                                ),
                                              ),
                                      ),
                                    );
                                  },
                                );
                              }).toList(),
                            ),
                            Align(
                              alignment: Alignment.topRight,
                              child: IconButton(
                                  onPressed: () {
                                    Navigator.pop(dtx);
                                  },
                                  icon: const Icon(Icons.close,
                                      color: AppColor.grey)),
                            )
                          ],
                        );
                      }),
                ),
              );
            },
          );
        }
      }
    },
        isReceived: isReceived,
        child: videoList.isEmpty
            ? const SizedBox.shrink()
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  FutureBuilder(
                    future: checkFileExistsOrNot(_message),
                    builder: (context, snapshot) {
                      return Stack(
                        children: [
                          //if (_message.readStatus == ReadStatus.pending.index || _message.readStatus == ReadStatus.fail.index) ...[
                          SizedBox(
                            height: videoList.length == 1
                                ? context.width * 2 / 4
                                : context.width * 2 / 8,
                            width: context.width * 2 / 4,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Flexible(
                                  child: Stack(
                                    children: [
                                      if (snapshot.data == true) ...[
                                        ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(20),
                                          child: videoList.first
                                                  .videoLocalThumbnail.isEmpty
                                              ? AppImage.asset(
                                                  AppImages.videoPlaceholder,
                                                  fit: BoxFit.cover,
                                                  height: context.width * 2 / 4,
                                                  width: context.width * 2 / 4,
                                                )
                                              : Image.file(
                                                  File(videoList.first
                                                      .videoLocalThumbnail),
                                                  fit: BoxFit.cover,
                                                  height: context.width * 2 / 4,
                                                  width: context.width * 2 / 4,
                                                  // color: isReceived ? context.colorScheme.onBackground : AppColor.white,
                                                ),
                                        ),
                                        if (videoList.first.videoLocalThumbnail
                                            .isNotEmpty) ...[
                                          Positioned(
                                            right: 70,
                                            left: 70,
                                            top: 70,
                                            bottom: 70,
                                            child: Container(
                                              padding: const EdgeInsets.all(8),
                                              decoration: BoxDecoration(
                                                  color: Colors.black
                                                      .withOpacity(0.5),
                                                  shape: BoxShape.circle),
                                              height: 8,
                                              width: 8,
                                              child: const AppImage.asset(
                                                AppImages.playIcon,
                                                color: AppColor.white,
                                                height: 30,
                                                width: 30,
                                              ),
                                            ),
                                          ),
                                        ]
                                      ] else ...[
                                        ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(20),
                                          child: AppImage.squareNetwork(
                                            "${Singletons.I.environment.config.chatAttachmentUrl}video/${videoList.first.videoResponse?.thumbnail}",
                                            size: context.width * 2 / 4,
                                            fit: BoxFit.cover,
                                            radius: 12,
                                            placeHolder:
                                                AppImages.videoPlaceholder,
                                          ),
                                        ).blurred(blur: 8, colorOpacity: 0),
                                        Positioned(
                                          right: 70,
                                          left: 70,
                                          top: 70,
                                          bottom: 70,
                                          child: Container(
                                            padding: const EdgeInsets.all(8),
                                            decoration: BoxDecoration(
                                                color: Colors.black
                                                    .withOpacity(0.5),
                                                shape: BoxShape.circle),
                                            height: 8,
                                            width: 8,
                                            child: const AppImage.asset(
                                              AppImages.playIcon,
                                              color: AppColor.white,
                                              height: 30,
                                              width: 30,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                                if (videoList.length > 1) const Gap(8),
                                if (videoList.length > 1)
                                  Flexible(
                                    child: Stack(
                                      children: [
                                        if (snapshot.data == true) ...[
                                          ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(20),
                                            child: videoList[1]
                                                    .videoLocalThumbnail
                                                    .isEmpty
                                                ? AppImage.asset(
                                                    AppImages.videoPlaceholder,
                                                    fit: BoxFit.cover,
                                                    height:
                                                        context.width * 2 / 4,
                                                    width:
                                                        context.width * 2 / 4,
                                                  )
                                                : Image.file(
                                                    File(videoList[1]
                                                        .videoLocalThumbnail),
                                                    fit: BoxFit.cover,
                                                    height:
                                                        context.width * 2 / 4,
                                                    width:
                                                        context.width * 2 / 4,
                                                    // color: isReceived ? context.colorScheme.onBackground : AppColor.white,
                                                  ),
                                          ),
                                          if (videoList[1]
                                              .videoLocalThumbnail
                                              .isNotEmpty) ...[
                                            Positioned(
                                              right: 70,
                                              left: 70,
                                              top: 70,
                                              bottom: 70,
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.all(8),
                                                decoration: BoxDecoration(
                                                    color: Colors.black
                                                        .withOpacity(0.5),
                                                    shape: BoxShape.circle),
                                                height: 8,
                                                width: 8,
                                                child: const AppImage.asset(
                                                  AppImages.playIcon,
                                                  color: AppColor.white,
                                                  height: 30,
                                                  width: 30,
                                                ),
                                              ),
                                            ),
                                          ]
                                        ] else ...[
                                          ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(20),
                                            child: AppImage.squareNetwork(
                                              "${Singletons.I.environment.config.chatAttachmentUrl}video/${videoList[1].videoResponse?.thumbnail}",
                                              size: context.width * 2 / 4,
                                              fit: BoxFit.cover,
                                              radius: 12,
                                              placeHolder:
                                                  AppImages.videoPlaceholder,
                                            ),
                                          ).blurred(blur: 8, colorOpacity: 0),
                                          Positioned(
                                            right: 70,
                                            left: 70,
                                            top: 70,
                                            bottom: 70,
                                            child: Container(
                                              padding: const EdgeInsets.all(8),
                                              decoration: BoxDecoration(
                                                  color: Colors.black
                                                      .withOpacity(0.5),
                                                  shape: BoxShape.circle),
                                              height: 8,
                                              width: 8,
                                              child: const AppImage.asset(
                                                AppImages.playIcon,
                                                color: AppColor.white,
                                                height: 30,
                                                width: 30,
                                              ),
                                            ),
                                          ),
                                        ],
                                        if (videoList.length > 2)
                                          Container(
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                                color: Colors.black45),
                                            height: context.width * 2 / 4,
                                            width: context.width * 2 / 4,
                                            alignment: Alignment.center,
                                            child: Text(
                                              '+${videoList.length - 1}',
                                              style: const TextStyle(
                                                  fontSize: 20,
                                                  fontWeight: FontWeight.bold,
                                                  color: AppColor.white),
                                            ),
                                          )
                                      ],
                                    ),
                                  )
                              ],
                            ),
                          ),

                          if (_message.readStatus == ReadStatus.fail.index) ...[
                            Positioned(
                              bottom: 6,
                              right: 6,
                              child: InkWell(
                                onTap: () {
                                  final chat = videoList.isNotEmpty
                                      ? videoList.first.chat
                                      : '';
                                  read.onSelectVideo(
                                      videoList
                                          .map((e) => e.videoLocalPath)
                                          .toList(),
                                      videoList
                                          .map((e) => e.videoLocalThumbnail)
                                          .toList(),
                                      messageData: _message,
                                      chat: chat);
                                },
                                child: commonFailAttachment(context),
                              ),
                            ),
                          ] else if (snapshot.data == false &&
                              _message.readStatus !=
                                  ReadStatus.downloading.index) ...[
                            Positioned(
                              bottom: 6,
                              right: 6,
                              child: InkWell(
                                onTap: () {
                                  List<String> serverPaths = [];
                                  List<String> fileNames = [];
                                  for (int i = 0; i < videoList.length; i++) {
                                    serverPaths.add(
                                        "${Singletons.I.environment.config.chatAttachmentUrl}video/${videoList[i].videoResponse?.video}");
                                    var currentDate =
                                        "VIDEO ${DateTime.now().toString()}";
                                    fileNames.add(
                                        "${currentDate.replaceAll(" ", "_").replaceAll(RegExp('[^A-Za-z0-9_]'), "")}.mp4");
                                  }
                                  read.downloadAttachment(
                                    serverPaths: serverPaths,
                                    fileNames: fileNames,
                                    message: _message,
                                  );
                                  // var currentDate =
                                  //     "VIDEO ${DateTime.now().toString()}";
                                  // read.downloadAttachment(
                                  //   serverPaths:
                                  //       "${Singletons.I.environment.config.chatAttachmentUrl}video/${videoData.videoResponse?.video}",
                                  //   fileNames:
                                  //       "${currentDate.replaceAll(" ", "_").replaceAll(RegExp('[^A-Za-z0-9_]'), "")}.mp4",
                                  //   message: _message,
                                  // );
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                      color: Colors.black.withOpacity(0.3),
                                      shape: BoxShape.circle),
                                  height: 30,
                                  width: 30,
                                  child: const AppImage.asset(
                                    AppImages.download,
                                    color: AppColor.white,
                                    height: 30,
                                    width: 30,
                                  ),
                                ),
                              ),
                            ),
                          ] else if (_message.readStatus ==
                                  ReadStatus.pending.index ||
                              _message.readStatus ==
                                  ReadStatus.downloading.index) ...[
                            Positioned(
                              bottom: 6,
                              right: 6,
                              child: Stack(
                                children: [
                                  commonCircleProgress(
                                      context), // Display circular progress
                                  // const Positioned.fill( // Positioned to fill the entire Stack
                                  //   child: Center( // Center the text widget
                                  //     child: Text("99+",
                                  //       style: TextStyle(fontSize: 12),
                                  //     ),
                                  //   ),
                                  // ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      );
                    },
                  ),
                  if (videoList.isNotEmpty &&
                      videoList.first.chat != null &&
                      videoList.first.chat!.isNotEmpty)
                    Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 8,
                        ),
                        child: linkifyWidget(context,
                            videoList.first.chat ?? '', isReceived, read))
                ],
              ));

    return videoMsgView;
  }

  Widget getDocumentMessageView(
      {required BuildContext context, required bool isReceived}) {
    var read;

    if (_message.convType == ConvType.user.index + 1) {
      read = context.read<ChatProvider>();
    } else if (_message.convType == ConvType.business.index + 1) {
      read = context.read<BusinessChatProvider>();
    } else {
      read = context.read<GroupChatProvider>();
    }

    // DocumentData documentData;
    // if (_message.convType == ConvType.group.index + 1) {
    //   // Log.debug("GetMessageDataBefore: ${_message.message}");
    //   GroupTextMessageData groupTextMessageData =
    //       GroupTextMessageData.fromJson(jsonDecode(_message.message ?? ""));
    //   //  Log.debug("GetMessageData: ${groupTextMessageData.message}");
    //   documentData =
    //       DocumentData.fromJson(jsonDecode(groupTextMessageData.message ?? ""));
    // } else {
    //   documentData = DocumentData.fromJson(jsonDecode(_message.message ?? ""));
    // }

    // DocumentData documentData = DocumentData.fromJson(jsonDecode(_message.message ?? ""));
    // Log.debug("GetDocumentData: ${documentData.toJson()}");

    List<DocumentData> documentList = [];
    try {
      if (_message.convType == ConvType.group.index + 1) {
        GroupTextMessageData groupTextMessageData =
            GroupTextMessageData.fromJson(jsonDecode(_message.message ?? ""));
        documentList = (jsonDecode(groupTextMessageData.message ?? "") is List
                ? jsonDecode(groupTextMessageData.message ?? "") as List
                : [jsonDecode(groupTextMessageData.message ?? "")])
            .map((data) => DocumentData.fromJson(data))
            .toList();
      } else {
        documentList = (jsonDecode(_message.message ?? "") is List
                ? jsonDecode(_message.message ?? "") as List
                : [jsonDecode(_message.message ?? "")])
            .map((data) => DocumentData.fromJson(data))
            .toList();
      }
    } catch (e) {
      debugPrint('Error Occured in DocumentData : $e');
      return commonBackgroundContainer(context,
          child: const SizedBox.shrink(),
          isReceived: isReceived,
          message: _message);
    }

    var docsMsgView = commonBackgroundContainer(context, message: _message,
        onPress: () async {
      if (documentList.isNotEmpty) {
        if (read.isLongPress) {
          read.onMessageTap(message: _message);
        }
        // else {
        //   if (await checkFileExistsOrNot(_message)) {
        //     openFile(documentData.docsLocalPath);
        //   }
        // }
      }
    },
        isReceived: isReceived,
        child: documentList.isEmpty
            ? const SizedBox.shrink()
            : Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FutureBuilder(
                    future: checkFileExistsOrNot(_message),
                    builder: (context, snapshot) {
                      // Log.debug("CheckDocsLocalPath: ${documentData.docsLocalPath}, ${snapshot.data}, ReadStatus: ${_message.readStatus}");
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: documentList
                                .map((documentData) => Padding(
                                      padding: const EdgeInsets.all(8),
                                      child: InkWell(
                                        onTap: () async {
                                          if (await checkFileExistsOrNot(
                                              _message)) {
                                            openFile(
                                                documentData.docsLocalPath);
                                          }
                                        },
                                        child: Row(
                                          children: [
                                            Container(
                                              padding: const EdgeInsets.all(6),
                                              decoration: BoxDecoration(
                                                  color: context
                                                      .colorScheme.background,
                                                  borderRadius:
                                                      BorderRadius.circular(8)),
                                              child: const AppImage.squareAsset(
                                                AppImages.docsChat,
                                                fit: BoxFit.cover,
                                                size: 22,
                                              ),
                                            ),
                                            const Gap(8),
                                            Expanded(
                                              child: Text(
                                                documentData.docsName
                                                    .toString(),
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .headlineLarge,
                                              ),
                                            ),
                                            const Gap(8),

                                            // if (_message.readStatus ==
                                            //     ReadStatus.fail.index) ...[
                                            //   InkWell(
                                            //     onTap: () {
                                            //       read.pickDocument(
                                            //           messageData: _message,
                                            //           selectedDocsPath:
                                            //               documentData.docsLocalPath);
                                            //     },
                                            //     child: commonFailAttachment(context),
                                            //   ),
                                            // ] else if (snapshot.data == false &&
                                            //     _message.readStatus !=
                                            //         ReadStatus.downloading.index) ...[
                                            //   InkWell(
                                            //     onTap: () {
                                            //       List<String> serverPaths = [];
                                            //       List<String> fileNames = [];
                                            //       for (int i = 0;
                                            //           i < documentList.length;
                                            //           i++) {
                                            //         serverPaths.add(
                                            //             "${Singletons.I.environment.config.chatAttachmentUrl}files/${documentList[i].serverDocsName}");

                                            //         fileNames
                                            //             .add(documentList[i].docsName);
                                            //       }
                                            //       read.downloadAttachment(
                                            //         serverPaths: serverPaths,
                                            //         fileNames: fileNames,
                                            //         message: _message,
                                            //       );
                                            //       // read.downloadAttachment(
                                            //       //     serverPath:
                                            //       //         "${Singletons.I.environment.config.chatAttachmentUrl}files/${documentData.serverDocsName}",
                                            //       //     fileName: documentData.docsName,
                                            //       //     message: _message);
                                            //     },
                                            //     child: Container(
                                            //       padding: const EdgeInsets.all(8),
                                            //       decoration: BoxDecoration(
                                            //           color:
                                            //               Colors.black.withOpacity(0.3),
                                            //           shape: BoxShape.circle),
                                            //       height: 30,
                                            //       width: 30,
                                            //       child: const AppImage.asset(
                                            //         AppImages.download,
                                            //         color: AppColor.white,
                                            //         height: 30,
                                            //         width: 30,
                                            //       ),
                                            //     ),
                                            //   ),
                                            // ] else if (_message.readStatus ==
                                            //         ReadStatus.pending.index ||
                                            //     _message.readStatus ==
                                            //         ReadStatus.downloading.index) ...[
                                            //   commonCircleProgress(context)
                                            // ],
                                          ],
                                        ),
                                      ),
                                    ))
                                .toList(),
                          ),
                          if (_message.readStatus == ReadStatus.fail.index) ...[
                            InkWell(
                              onTap: () {
                                // read.pickDocument(
                                //     messageData: _message,
                                //     selectedDocsPath: documentList.map((e) => e.docsLocalPath).toList());
                                final chat = documentList.isNotEmpty
                                    ? documentList.first.chat
                                    : '';
                                read.sendDocumentMessage(
                                    messageData: _message,
                                    selectedDocsPaths: documentList
                                        .map((e) => e.docsLocalPath)
                                        .toList(),
                                    chat: chat);
                              },
                              child: commonFailAttachment(context),
                            ),
                          ] else if (snapshot.data == false &&
                              _message.readStatus !=
                                  ReadStatus.downloading.index) ...[
                            InkWell(
                              onTap: () {
                                List<String> serverPaths = [];
                                List<String> fileNames = [];
                                for (int i = 0; i < documentList.length; i++) {
                                  serverPaths.add(
                                      "${Singletons.I.environment.config.chatAttachmentUrl}files/${documentList[i].serverDocsName}");

                                  fileNames.add(documentList[i].docsName);
                                }
                                read.downloadAttachment(
                                  serverPaths: serverPaths,
                                  fileNames: fileNames,
                                  message: _message,
                                );
                                // read.downloadAttachment(
                                //     serverPath:
                                //         "${Singletons.I.environment.config.chatAttachmentUrl}files/${documentData.serverDocsName}",
                                //     fileName: documentData.docsName,
                                //     message: _message);
                              },
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                    color: Colors.black.withOpacity(0.3),
                                    shape: BoxShape.circle),
                                height: 30,
                                width: 30,
                                child: const AppImage.asset(
                                  AppImages.download,
                                  color: AppColor.white,
                                  height: 30,
                                  width: 30,
                                ),
                              ),
                            ),
                          ] else if (_message.readStatus ==
                                  ReadStatus.pending.index ||
                              _message.readStatus ==
                                  ReadStatus.downloading.index) ...[
                            commonCircleProgress(context)
                          ],
                        ],
                      );
                    },
                  ),
                  if (documentList.isNotEmpty &&
                      documentList.first.chat != null &&
                      documentList.first.chat!.isNotEmpty)
                    Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 8,
                        ),
                        child: linkifyWidget(context,
                            documentList.first.chat ?? '', isReceived, read))
                ],
              ));

    return docsMsgView;
  }

  String getReadMessageImage({required int readStatus}) {
    // print(readStatus);
    //  print(
    //      "readStatus--------------------------------------------------------------------------------");
    if (readStatus == ReadStatus.pending.index) {
      //  print(readStatus);
      //  print(
      //     "readStatus-----------------------------------111111111111111111111111---------------------------------------------");
      return AppImages.pendingMsg;
    } else if (readStatus == ReadStatus.sent.index) {
      //   print(readStatus);
      //  print(
      //     "readStatus-------------------------------------2222222222222222222222222222222222222-------------------------------------------");
      return AppImages.check;
    } else if (readStatus == ReadStatus.deliver.index) {
      // print(readStatus);
      // print(
      //    "readStatus----------------33333333333333333333333333333333333----------------------------------------------------------------");
      return AppImages.checkDoubleLine;
    } else if (readStatus == ReadStatus.read.index) {
      //   print(readStatus);
      return AppImages.checkReadMsg;
    } else if (readStatus == ReadStatus.fail.index) {
      //  print(readStatus);
      //  print(
      //     "readStatus-----------------------------------55555555555555555555555555555555555555---------------------------------------------");
      return AppImages.failMsg;
    } else {
      return AppImages.check;
    }
  }

  Widget commonBackgroundContainer(BuildContext context,
      {required bool isReceived,
      required Message message,
      required Widget child,
      VoidCallback? onPress}) {
    return isReceived &&
            message.deletedStatus == DeleteStatus.deleteForEveryOne.index
        ? commonDeletedText(context, isReceived)
        : !isReceived &&
                (message.deletedStatus ==
                        DeleteStatus.deleteForEveryOne.index ||
                    message.deletedStatus == DeleteStatus.deleteForMe.index)
            ? commonDeletedText(context, isReceived)
            : message.deletedStatus == DeleteStatus.none.index
                ? Container(
                    padding: (message.msgType == MessageType.voice.index + 1)
                        ? (message.isEdited == true)
                            ? const EdgeInsets.only(top: 10, left: 10)
                            : const EdgeInsets.all(0)
                        : const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadiusDirectional.only(
                        topStart: const Radius.circular(20),
                        topEnd: const Radius.circular(20),
                        bottomStart: isReceived
                            ? Radius.zero
                            : const Radius.circular(20),
                        bottomEnd: isReceived
                            ? const Radius.circular(20)
                            : Radius.zero,
                      ),
                      color:
                          isReceived ? AppColor.darkGrey : AppColor.lightCard,
                    ),
                    child: InkWell(
                      onTap: onPress,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (message.isForwarded ?? false) ...[
                            commonForwardText(context, isReceived),
                          ],
                          if (message.isEdited == true) ...[
                            commonEditedText(context, isReceived),
                          ],
                          child,
                        ],
                      ),
                    ),
                  )
                : commonDeletedText(context, isReceived);
  }

  commonCircleProgress1(BuildContext context, {Message? message}) {
    return SizedBox(
      height: 100,
      width: 100,
      child: CircularProgressIndicator(
        color: context.colorScheme.primary,
        strokeWidth: 2,
      ),
    );
  }

  commonCircleProgress(BuildContext context, {Message? message}) {
    return SizedBox(
      height: 24,
      width: 24,
      child: CircularProgressIndicator(
        color: context.colorScheme.primary,
        strokeWidth: 2,
      ),
    );
  }

  commonForwardText(BuildContext context, bool isReceived) {
    return Container(
      margin: _message.msgType == MessageType.voice.index + 1
          ? const EdgeInsets.only(left: 12, top: 4)
          : EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const AppImage.asset(
                AppImages.shareMessage,
                color: /*isReceived ? AppColor.onSecondry : */ AppColor.enable,
                height: 14,
              ),
              const Gap(4),
              Text(
                S.of(context).forwarded.toString(),
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    color: /*isReceived ? AppColor.onSecondry :*/
                        AppColor.enable),
              ),
            ],
          ),
          const Gap(4),
        ],
      ),
    );
  }

  commonEditedText(BuildContext context, bool isReceived) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const AppImage.asset(
              AppImages.editIcon,
              color: /*isReceived ? AppColor.onSecondry :*/ AppColor.enable,
              height: 12,
            ),
            const Gap(4),
            Text(
              S.of(context).edited.toString(),
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  color: /*isReceived ? AppColor.onSecondry :*/
                      AppColor.enable),
            ),
          ],
        ),
        const Gap(4),
      ],
    );
  }

  commonDeletedText(BuildContext context, bool isReceived) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadiusDirectional.only(
          topStart: const Radius.circular(12),
          topEnd: const Radius.circular(12),
          bottomStart: isReceived ? Radius.zero : const Radius.circular(12),
          bottomEnd: isReceived ? const Radius.circular(12) : Radius.zero,
        ),
        color: AppColor.enable,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).thisMessageWasDeleted.toString(),
            style: Theme.of(context)
                .textTheme
                .headlineLarge
                ?.copyWith(color: AppColor.primary),
          ),
        ],
      ),
    );
  }

  commonFailAttachment(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: context.colorScheme.primary,
          borderRadius: BorderRadius.circular(35)),
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      child: Text(
        S.of(context).tbnRetry.toString(),
        style: Theme.of(context)
            .textTheme
            .headlineLarge
            ?.copyWith(color: context.colorScheme.background),
      ),
    );
  }

  commonPopupMenu(BuildContext context, read,
      {required Message message, required bool isReceived}) {
    List<ImageData> imageList = [];
    List<VideoData> videoList = [];
    List<AudioData> audioList = [];
    List<DocumentData> documentList = [];

    //* Check the message type and decode the message for the attachment edit message feature
    try {
      if (message.msgType != MessageType.text.index + 1) {
        final decodedMessage = jsonDecode(message.message ?? '');

        if (decodedMessage is List) {
          for (var data in decodedMessage) {
            final Map<String, dynamic> jsonData = data as Map<String, dynamic>;

            if (jsonData.containsKey('imageLocalPath') &&
                jsonData.containsKey('imageServerPath')) {
              imageList.add(ImageData.fromJson(jsonData));
            } else if (jsonData.containsKey('videoLocalPath') &&
                jsonData.containsKey('videoResponse')) {
              videoList.add(VideoData.fromJson(jsonData));
            } else if (jsonData.containsKey('audioLocalPath') &&
                jsonData.containsKey('audioServerPath')) {
              audioList.add(AudioData.fromJson(jsonData));
            } else if (jsonData.containsKey('docsLocalPath') &&
                jsonData.containsKey('serverDocsName')) {
              documentList.add(DocumentData.fromJson(jsonData));
            }
          }
        } else if (decodedMessage is Map) {
          // Handle the case where decodedMessage is a Map
          if (decodedMessage.containsKey('message')) {
            final List<dynamic> messagesList =
                jsonDecode(decodedMessage['message']) as List<dynamic>;

            for (var data in messagesList) {
              final Map<String, dynamic> jsonData =
                  data as Map<String, dynamic>;

              if (jsonData.containsKey('imageLocalPath') &&
                  jsonData.containsKey('imageServerPath')) {
                imageList.add(ImageData.fromJson(jsonData));
              } else if (jsonData.containsKey('videoLocalPath') &&
                  jsonData.containsKey('videoResponse')) {
                videoList.add(VideoData.fromJson(jsonData));
              } else if (jsonData.containsKey('audioLocalPath') &&
                  jsonData.containsKey('audioServerPath')) {
                audioList.add(AudioData.fromJson(jsonData));
              } else if (jsonData.containsKey('docsLocalPath') &&
                  jsonData.containsKey('serverDocsName')) {
                documentList.add(DocumentData.fromJson(jsonData));
              }
            }
          }
        }
      }
    } catch (e) {
      print('Error decoding message: $e');
    }

    return !read.isLongPress
        ? Theme(
            data: ThemeData.from(
                useMaterial3: false, colorScheme: context.colorScheme),
            child: PopupMenuButton<int>(
              padding: const EdgeInsets.all(0),
              onSelected: (index) {},
              itemBuilder: (context) => [
                if (!isReceived &&
                    _message.deletedStatus == 0 &&
                    _message.convType != ConvType.business.index + 1) ...[
                  PopupMenuItem(
                    child: commonMenuItem(context,
                        text: S.of(context).info,
                        icon: AppImages.options, onTap: () {
                      Navigator.of(context).pop();
                      read.openMessageInfo(message);
                    }),
                  ),
                ],
                if (!isReceived &&
                    (_message.msgType == MessageType.text.index + 1 ||
                        ((imageList.isNotEmpty &&
                                imageList.first.chat != null &&
                                imageList.first.chat!.isNotEmpty) ||
                            (videoList.isNotEmpty &&
                                videoList.first.chat != null &&
                                videoList.first.chat!.isNotEmpty) ||
                            (audioList.isNotEmpty &&
                                audioList.first.chat != null &&
                                audioList.first.chat!.isNotEmpty) ||
                            (documentList.isNotEmpty &&
                                documentList.first.chat != null &&
                                documentList.first.chat!.isNotEmpty))) &&
                    // _message.msgType == MessageType.text.index + 1 &&
                    _message.deletedStatus == 0) ...[
                  if (_message.convType == ConvType.business.index + 1) ...[
                    if (read.inboxDetails.business?.isAllowEditMsg == 1) ...[
                      PopupMenuItem(
                        child: commonMenuItem(context,
                            text: S.of(context).edit,
                            icon: AppImages.editIcon, onTap: () {
                          Navigator.of(context).pop();
                          read.onTapEditIcon(message: message);
                        }),
                      ),
                    ],
                  ] else ...[
                    PopupMenuItem(
                      child: commonMenuItem(context,
                          text: S.of(context).edit,
                          icon: AppImages.editIcon, onTap: () {
                        Navigator.of(context).pop();
                        read.onTapEditIcon(message: message);
                      }),
                    ),
                  ],
                ],
                if (_message.convType == ConvType.business.index + 1) ...[
                  if (read.inboxDetails.business?.isAllowDeleteMsg == 1) ...[
                    PopupMenuItem(
                      child: commonMenuItem(context,
                          text: S.of(context).delete,
                          icon: AppImages.delete, onTap: () {
                        Navigator.of(context).pop();
                        read.onTapDeleteIcon(message: message);
                      }),
                    ),
                  ],
                ] else ...[
                  PopupMenuItem(
                    child: commonMenuItem(context,
                        text: S.of(context).delete,
                        icon: AppImages.delete, onTap: () {
                      Navigator.of(context).pop();
                      read.onTapDeleteIcon(message: message);
                    }),
                  ),
                ],
                if (_message.msgType == MessageType.text.index + 1 &&
                    _message.deletedStatus == 0) ...[
                  PopupMenuItem(
                    child: commonMenuItem(context,
                        text: S.of(context).copy,
                        icon: AppImages.copy, onTap: () {
                      Navigator.of(context).pop();
                      read.copyToClipBoard(message: message);
                    }),
                  ),
                ],
                if (_message.deletedStatus == 0 &&
                    (_message.readStatus != ReadStatus.pending.index &&
                        _message.readStatus != ReadStatus.fail.index)) ...[
                  PopupMenuItem(
                    child: commonMenuItem(context,
                        text: S.of(context).forward,
                        icon: AppImages.shareMessage, onTap: () {
                      Navigator.of(context).pop();
                      read.getInboxList(message: message);
                    }),
                  ),
                ],
              ],
              offset: const Offset(0, -60),
              color: context.colorScheme.background,
              elevation: 10,
              child: commonOptionButton(isReceived),
            ),
          )
        : commonOptionButton(isReceived);
  }

  commonOptionButton(bool isReceived) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(
              right: isReceived ? 0 : 16, left: isReceived ? 16 : 0),
          child: AppImage.asset(
            AppImages.menuIcon,
            color: AppColor.enable.withOpacity(0.5),
          ),
        ),
        const Gap(24),
      ],
    );
  }

  commonImojiIcon(bool isReceived) {
    return Padding(
      padding:
          EdgeInsets.only(right: isReceived ? 0 : 4, left: isReceived ? 4 : 0),
      child: AppImage.asset(
        AppImages.chatEmoji,
        color: AppColor.enable.withOpacity(0.5),
      ),
    );
  }

  commonMenuItem(
    BuildContext context, {
    required String text,
    required String icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            AppImage.asset(
              icon,
              color: AppColor.enable,
              height: 16,
            ),
            const Gap(8),
            Text(
              text.toString(),
              style: context.textTheme.labelLarge?.copyWith(
                  fontSize: 14,
                  color: context.colorScheme.surfaceVariant,
                  fontWeight: FontWeight.w600),
            )
          ],
        ),
      ),
    );
  }

  //* This widget convert normal text into linkify mention people
  Linkify linkifyWidget(BuildContext context, String attachementMessage,
      bool isReceived, var read) {
    return Linkify(
      onOpen: (link) {
        if (link is TagElement) {
          handleTagTap(userId: link.userId, context: context);
        } else {
          openLink(link);
        }
      },
      text: attachementMessage,
      options: const LinkifyOptions(humanize: false),
      textScaleFactor: 1,
      linkStyle: TextStyle(
        color: isReceived ? Colors.orange : Colors.orange,
        fontSize: 14,
        textBaseline: TextBaseline.alphabetic,
        decoration: TextDecoration.none,
      ),
      linkifiers: [
        TagLinkifier(
            userList: read.allAdminAndMemberData,
            onTagTap: (userId) {
              handleTagTap(userId: userId, context: context);
            }),
      ],
      style: TextStyle(
          color: isReceived ? context.colorScheme.onPrimary : AppColor.black,
          fontSize: 14),
    );
  }
}

// class AnimationControllerWrapper {
//   final AnimationController animationController;
//   AnimationControllerWrapper({required TickerProvider vsync})
//       : animationController = AnimationController(
//           vsync: vsync,
//           duration: const Duration(seconds: 1),
//         );
// }
