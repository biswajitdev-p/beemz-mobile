part of swapsies.data.database;

const _queries = <String, String>{
  // messages
  'deleteMessage': 'DELETE FROM messages WHERE id = ?',
  'getMessage': 'SELECT * FROM messages WHERE (senderId = ?1 AND receiverId = ?2) OR (receiverId = ?1 AND senderId = ?2)',
  'getConversation': 'SELECT * FROM conversations WHERE senderId = ? AND receiverId = ? AND type = ?',
  'getGroups': 'SELECT groupId FROM conversations WHERE type = 3',
  'getBusinessConversation': 'SELECT * FROM conversations WHERE senderId = ? AND businessId = ? AND type = ? AND receiverId IS NULL AND active = 1',
  'getEmployeeBusinessConversation': 'SELECT * FROM conversations WHERE senderId = ? AND businessId = ? AND type = ? AND receiverId = ? AND chatCategory = ?  AND active = 1',
  'findConversation': 'SELECT COUNT(*) FROM conversations WHERE senderId = ?1 AND receiverId = ?2',
  'getGroupConversation': 'SELECT * FROM conversations WHERE senderId = ?1 AND groupId = ?2 AND active = 1',
  'getGroupConversationDeActive': 'SELECT * FROM conversations WHERE senderId = ?1 AND groupId = ?2 AND active = 0',
  'deleteGroup': 'DELETE FROM conversations WHERE chatId = ?1 AND active = 0',
  'getBusinessConversationByChatId': 'SELECT * FROM conversations WHERE chatId = ?1 AND type = 2 AND active = 1'
};
