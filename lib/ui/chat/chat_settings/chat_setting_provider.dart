part of 'chat_setting_view.dart';

class ChatSettingProvider extends BaseProvider {
  late ChatSettingChoice acceptMessagesFromPublic = ChatSettingChoice.None;
  late ChatSettingChoice acceptMessagesFromContactList = ChatSettingChoice.None;

  Permissions? permissions;

  ChatSettingProvider(super.context);

  void setData() {
    acceptMessagesFromPublic =
        permissions?.acceptMessage.public ?? false ? ChatSettingChoice.Yes : ChatSettingChoice.No;
    acceptMessagesFromContactList =
        permissions?.acceptMessage.contact ?? false ? ChatSettingChoice.Yes : ChatSettingChoice.No;
  }

  void onChange(String key, ChatSettingChoice? p1) {
    if (key == "messageFromPublic") {
      acceptMessagesFromPublic = p1!;
    } else if (key == "messageFromContact") {
      acceptMessagesFromContactList = p1!;
    }
    notifyListeners();
  }
}

enum ChatSettingChoice { Yes, No, None }
