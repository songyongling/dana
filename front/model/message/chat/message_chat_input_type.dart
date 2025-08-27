
enum MessageChatInputType { write, emoji }

class MessageChatInputTypeEntity {
  ///上一个状态
  MessageChatInputType _oldValue = MessageChatInputType.write;
  ///现在状态
  MessageChatInputType _newValue = MessageChatInputType.write;

  assignInputType(MessageChatInputType value) {
    _oldValue = _newValue;
    _newValue = value;
  }

  getOldValue() {
    return _oldValue;
  }

  getNewValue() {
    return _newValue;
  }
}