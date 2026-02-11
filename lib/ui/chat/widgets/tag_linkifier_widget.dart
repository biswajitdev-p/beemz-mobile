import 'package:beemz/ui/chat/widgets/tag_element_widget.dart';
import 'package:flutter_linkify/flutter_linkify.dart';

class TagLinkifier extends Linkifier {
  final void Function(String) onTagTap;
  final List<Map<String, dynamic>> userList;

  TagLinkifier({
    required this.onTagTap,
    required this.userList,
  });

  @override
  List<LinkifyElement> parse(
      List<LinkifyElement> elements, LinkifyOptions options) {
    final newElements = <LinkifyElement>[];
    final regExp =
        RegExp(r'<:\s*([\w]+(?:\s[\w]+){0,2})\s*>'); // Adjusted regex

    for (var element in elements) {
      if (element is TextElement) {
        final matches = regExp.allMatches(element.text);

        int lastMatchEnd = 0;
        for (final match in matches) {
          if (match.start > lastMatchEnd) {
            newElements.add(
                TextElement(element.text.substring(lastMatchEnd, match.start)));
          }

          final tagText = match.group(1);
          if (tagText != null) {
            if (tagText.toLowerCase() == 'all') {
              // Highlight '<: all >' tag
              newElements.add(TagElement('@all ', '', onTagTap));
            } else {
              final userId = getUserIdByName(tagText); // Fetch user ID by name
              if (userId != null) {
                newElements.add(TagElement('@$tagText ', userId, onTagTap));
              } else {
                // If the user doesn't exist, add the original text
                newElements.add(TextElement('@$tagText'));
              }
            }
          }
          lastMatchEnd = match.end;
        }

        if (lastMatchEnd < element.text.length) {
          newElements.add(TextElement(element.text.substring(lastMatchEnd)));
        }
      } else {
        newElements.add(element);
      }
    }

    return newElements;
  }

  String? getUserIdByName(String name) {
    final user = userList.firstWhere(
        (user) => user['display'].toLowerCase() == name.toLowerCase(),
        orElse: () => {});
    return user.isNotEmpty ? user['id'] : null;
  }
}
