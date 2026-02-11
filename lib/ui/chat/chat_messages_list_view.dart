part of 'chat_lib.dart';

// ignore: must_be_immutable
class ChatMessagesListView extends StatefulWidget {
   List<Message> listMessages;
  final bool isLoading;
  final bool reachAtEnd;
  final bool isTyping;
  final VoidCallback onScrollAtEnd;
  final Function(Message message) onRightSwap;
  void Function(Message message)? pagination;
  final bool isShowPaginationLoader;
  final bool isPersonalChat;
  final bool isGroupChat;
  final bool isBusinessChat;
  final ScrollController scrollController;
  bool isSearch;

  ChatMessagesListView({
    super.key,
    required this.listMessages,
    required this.onScrollAtEnd,
    this.isLoading = false,
    this.reachAtEnd = false,
    this.isTyping = false,
    this.isPersonalChat = false,
    this.isGroupChat = false,
    this.isBusinessChat = false,
    this.isSearch = false,
    required this.onRightSwap,
    required this.scrollController,
    this.pagination,
    this.isShowPaginationLoader = false,
  });

  @override
  State<ChatMessagesListView> createState() => _ChatMessagesListViewState();
}

class _ChatMessagesListViewState extends State<ChatMessagesListView> {
  var date;

  // final ScrollController scrollController = ScrollController();
  var chatProvider;

  @override
  void initState() {
    super.initState();
    //* Add a listener to the scroll controller to monitor scrolling events.
    widget.scrollController.addListener(_scrollListener);

    //* Initialize the appropriate chat provider based on the type of chat.
    if (widget.isPersonalChat) {
      chatProvider = context.read<ChatProvider>();
    } else if (widget.isGroupChat) {
      chatProvider = context.read<GroupChatProvider>();
    } else if (widget.isBusinessChat) {
      chatProvider = context.read<BusinessChatProvider>();
    }
  }

  @override
  void dispose() {
    //* Remove the scroll listener to avoid memory leaks.
    widget.scrollController.removeListener(_scrollListener);
    //* Dispose of the scroll controller when the widget is removed from the widget tree.
    widget.scrollController.dispose();
    super.dispose();
  }

  void _scrollListener() {
    //* Check if the user is at the top of the scrollable area
    bool isAtTop = widget.scrollController.position.pixels ==
        widget.scrollController.position.minScrollExtent;

    //* Update the visibility of the scroll down button based on the user's scroll position.
    if (isAtTop) {
      chatProvider.isScrollDownButtonVisible.value = false;
    } else {
      chatProvider.isScrollDownButtonVisible.value = true;
    }
  }

  void scrollToBottom() {
    //* Check if the scroll controller has clients to avoid errors.
    if (widget.scrollController.hasClients) {
      //* Smoothly scroll to the bottom of the scrollable area.
      widget.scrollController.animateTo(
        widget.scrollController.position.minScrollExtent,
        duration: const Duration(
            milliseconds: 300), //* Duration of the scroll animation.
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    var listMessages = widget.listMessages.reversed.toList();
    print('=====>> CURRENT chat messages counts : ${listMessages.length}');

    // inspect(listMessages);
    return Stack(
      fit: StackFit.expand,
      children: [
        NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            // if (notification.metrics.pixels >=
            //         notification.metrics.maxScrollExtent &&
            //     !widget.isLoading &&
            //     !widget.reachAtEnd) {
            //   widget.onScrollAtEnd();
            // }
            // return true;
            if (notification is ScrollEndNotification &&
                notification.metrics.extentAfter ==0) {
              // User has reached the end of the list
              // Load more data or trigger pagination in flutter
              if (widget.pagination != null) {
                widget.pagination!(listMessages.last,);
              }
            }
            return false;
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Expanded(
                child: Scrollbar(
                  child: CustomScrollView(
                    controller: widget.scrollController,
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    reverse: true,
                    slivers: [
                      SliverPadding(
                        // padding: EdgeInsetsDirectional.fromSTEB(20, 32, 20, 24+context.mediaQueryPadding.bottom),
                        padding: EdgeInsets.only(
                            top: 32, bottom: context.mediaQueryPadding.bottom),
                        sliver: SliverList(
                          delegate: SliverChildBuilderDelegate(
                            (context, initialIndex) {
                              var index = initialIndex ~/ 2;
                              var message = listMessages[index];
                              // Log.debug("Strength Issue ::- $initialIndex $index ${listMessages.length} ${listMessages[index].message}");

                              //  Log.debug("Swipe to  ::- ${message.message} : ${message.readStatus != ReadStatus.fail.index} ->: ${message.readStatus != ReadStatus.pending.index} ->${message.readStatus} : ${ message.deletedStatus != DeleteStatus.deleteForEveryOne.index} :${message.msgType != MessageType.groupAction.index + 1} : ${message.msgType != MessageType.assignEmployee.index + 1}");
                              if (listMessages[index].message!.endsWith("}") ||
                                  message.convType == 1 ||
                                  message.convType == 2) {
                                //if ( message.type !){
                                if (initialIndex.isEven) {
                                  return SwipeTo(
                                    key: Key(message.id),
                                    onRightSwipe: (details) {
                                      //* Right swip to replay
                                      if (message.readStatus != null &&
                                          message.deletedStatus != null &&
                                          message.msgType != null) {
                                        if (message.readStatus !=
                                                ReadStatus.fail.index &&
                                            message.readStatus !=
                                                ReadStatus.pending.index &&
                                            message.deletedStatus !=
                                                DeleteStatus
                                                    .deleteForEveryOne.index &&
                                            message.msgType !=
                                                MessageType.groupAction.index +
                                                    1 &&
                                            message.msgType !=
                                                MessageType
                                                        .assignEmployee.index +
                                                    1) {
                                          widget.onRightSwap.call(message);
                                        }
                                      }
                                    },
                                    onLeftSwipe: (details) {
                                      //* Left swip to replay
                                      if (message.readStatus != null &&
                                          message.deletedStatus != null &&
                                          message.msgType != null) {
                                        if (message.readStatus !=
                                                ReadStatus.fail.index &&
                                            message.readStatus !=
                                                ReadStatus.pending.index &&
                                            message.deletedStatus !=
                                                DeleteStatus
                                                    .deleteForEveryOne.index &&
                                            message.msgType !=
                                                MessageType.groupAction.index +
                                                    1 &&
                                            message.msgType !=
                                                MessageType
                                                        .assignEmployee.index +
                                                    1) {
                                          widget.onRightSwap.call(message);
                                        }
                                      }
                                    },
                                    child: ChatMessageView(
                                      key: Key("$initialIndex"),
                                      listMessages[index],
                                      index: index,
                                    ),
                                  );
                                } else {
                                  if (index == 0 && listMessages.length > 1) {
                                    var nextMessage = listMessages[index + 1];
                                    if (message.createdDate!.isToday &&
                                        !nextMessage.createdDate!.isToday) {
                                      return getMessageTimeHeader(
                                          context, message);
                                      // return const SizedBox.shrink();
                                    }
                                  } else if (index == listMessages.length - 1) {
                                    /*if (listMessages[index].createdDate != null) {
                                    date = listMessages[index].createdDate!.toLocalString("dd MMMM yyyy");
                                  }*/
                                    return Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        if(widget.isShowPaginationLoader)
                                          Padding(
                                          padding: const EdgeInsets.symmetric(vertical: 4),
                                          child: CupertinoActivityIndicator(color: context.colorScheme.primary,),
                                        ),
                                        getMessageTimeHeader(
                                            context, message),
                                      ],
                                    );
                                    // return const SizedBox.shrink();
                                  } else {
                                    var nextMessage = listMessages[index + 1];
                                    if (message.createdDate != null &&
                                        nextMessage.createdDate != null) {
                                      if (message.createdDate!.isToday &&
                                          !nextMessage.createdDate!.isToday) {
                                        return getMessageTimeHeader(
                                            context, message);
                                        // return const SizedBox.shrink();
                                      } else if (!nextMessage.createdDate!
                                          .isSameDay(message.createdDate!)) {
                                        //date = listMessages[index].createdDate!.toLocalString("dd, MMM");
                                        return getMessageTimeHeader(
                                            context, message);
                                        // return const SizedBox.shrink();
                                      }
                                    }
                                  }
                                  // return const Text("EmptyDataSetCheck9632");
                                  return const Gap(4);
                                }
                              } else {
                                return const Gap(3);
                              }
                              //}
                            },
                            childCount: (listMessages.length * 2),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              //* Display a typing animation when another user is typing
              if (widget.isTyping)
                Padding(
                  padding: const EdgeInsets.only(left: 16),
                  child: Builder(builder: (context) {
                    return Lottie.asset('assets/typing.json',
                        width: 60,
                        height: 28,
                        fit: BoxFit.fitWidth,
                        alignment: Alignment.bottomCenter);
                  }),
                ),
            ],
          ),
        ),

        //* Display a scroll-down button if the user is not at the bottom of the chat
        ValueListenableBuilder(
            valueListenable: chatProvider.isScrollDownButtonVisible,
            builder: (context, isScrollDownButtonVisible, _) {
              return Visibility(
                visible: chatProvider.isScrollDownButtonVisible.value,
                child: Align(
                  alignment: Alignment.bottomRight,
                  child: Padding(
                      padding: const EdgeInsets.only(right: 25),
                      child: GestureDetector(
                        onTap: () {
                          scrollToBottom();
                        },
                        child: Container(
                          height: 45,
                          width: 45,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                              color: const Color(0xffEBEBEB),
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                    color: Colors.black.withOpacity(0.5),
                                    blurRadius: 5.0,
                                    offset: const Offset(0, 5)),
                              ]),
                          child: Image.asset(
                            'assets/icons/scroll_down_icon.png',
                            // fit: BoxFit.cover,
                          ),
                        ),
                      )

                      // CircleAvatar(
                      //   radius: 28,
                      //   backgroundColor: const Color(0xffEBEBEB),
                      //   child: IconButton(
                      //     onPressed: () {
                      //       scrollToBottom();
                      //     },
                      //     icon: const Icon(
                      //       size: 30,
                      //       Icons.keyboard_double_arrow_down,
                      //     ),
                      //   ),
                      // ),
                      ),
                ),
              );
            }),

        /// Add here Date.
        /*if (!isSearch)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Builder(builder: (context) {
              return Container(
                height: 30,
                color: context.colorScheme.surface,
                alignment: AlignmentDirectional.center,
                child: Text("$date"
                    // date != null ? "$date" : S.of(context).today,
                    ),
              );
            }),
          ),*/
      ],
    );
  }

  String getLastMessageTime(DateTime messageDate) {
    DateTime currentTime = DateTime.now();
    var lastLocalTime = messageDate;
    final difference = currentTime.difference(lastLocalTime);
    if (difference.inHours < 24) {
      if (messageDate.day > currentTime.day) {
        return messageDate.toLocalString("dd MMMM yyyy");
      } else if (messageDate.day < currentTime.day) {
        return "yesterday";
      } else {
        return "today";
      }
      /*if (messageDate.day != currentTime.day) {
        return "yesterday";
      } else {
        return "today";
      }*/
    } else if (difference.inHours >= 24 && difference.inHours < 48) {
      return "yesterday";
    } else {
      return messageDate.toLocalString("dd MMMM yyyy");
    }
  }

  Widget getMessageTimeHeader(BuildContext context, Message message) {
    return Column(
      children: [
        const Gap(8),
        Container(
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
          decoration: BoxDecoration(
            color: AppColor.grey.withOpacity(0.2),
            borderRadius: const BorderRadius.all(Radius.circular(8)),
          ),
          // width: context.width,
          child: Text(
            getLastMessageTime(message.createdDate!),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontSize: 14,
                  color: AppColor.black,
                  fontWeight: FontWeight.w500,
                ),
          ),
        ),
        const Gap(8),
      ],
    );
  }
}
