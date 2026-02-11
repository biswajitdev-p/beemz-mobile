
import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';

class MessageReactionView extends StatefulWidget {
  const MessageReactionView({Key? key}) : super(key: key);

  @override
  State<MessageReactionView> createState() => _MessageReactionViewState();
}

class _MessageReactionViewState extends State<MessageReactionView> {
  final _listEmojis = ["😂", "😮", "😥", "😡", "👍","👏️"];

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.colorScheme.surface,
      borderRadius: BorderRadius.circular(48),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ..._listEmojis.map((emoji) => IconButton(
            onPressed: () => Navigator.of(context).pop(emoji),
            splashRadius: 20,
            visualDensity: VisualDensity.compact,
            padding: const EdgeInsets.all(8.0),
            icon: Text(emoji, style: const TextStyle(fontSize: 20, height: 1.0), textScaleFactor: 1.0),
          )),
          IconButton(
            onPressed: () {
              Navigator.of(context).pop(1);
            },
            splashRadius: 20,
            visualDensity: VisualDensity.compact,
            padding: const EdgeInsets.all(8.0),
            color: context.colorScheme.onSurface,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}