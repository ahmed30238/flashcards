import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';
import '../models/user_model.dart';
import '../models/list_model.dart';
import '../models/card_model.dart';

class StorageService {
  static late Box<User> _usersBox;
  static late Box<AppList> _listsBox;
  static late Box<CardItem> _cardsBox;
  static late Box<String> _sessionBox;

  static Future<void> init() async {
    final appDocumentDir = await getApplicationDocumentsDirectory();
    Hive.init(appDocumentDir.path);

    Hive.registerAdapter(UserAdapter());
    Hive.registerAdapter(AppListAdapter());
    Hive.registerAdapter(CardItemAdapter());

    _usersBox = await Hive.openBox<User>('users');
    _listsBox = await Hive.openBox<AppList>('lists');
    _cardsBox = await Hive.openBox<CardItem>('cards');
    _sessionBox = await Hive.openBox<String>('session');
  }

  // دوال إدارة المستخدمين
  static Future<void> addUser(User user) async =>
      await _usersBox.put(user.id, user);

  static User? getUser(String id) => _usersBox.get(id);

  static User? getUserByEmail(String email) => _usersBox.values.firstWhere(
    (user) => user.email == email,
    orElse: () => User(
      id: "",
      username: "",
      email: "",
      password: "",
    ),
  );

  static List<User> getAllUsers() => _usersBox.values.toList();

  // دوال إدارة الجلسة
  static Future<void> setCurrentUser(String userId) async =>
      await _sessionBox.put('currentUser', userId);

  static String? getCurrentUser() => _sessionBox.get('currentUser');

  static Future<void> logout() async => await _sessionBox.delete('currentUser');

  // دوال إدارة القوائم
  static Future<void> addList(AppList list) async =>
      await _listsBox.put(list.id, list);

  static List<AppList> getUserLists(String userId) =>
      _listsBox.values.where((list) => list.userId == userId).toList();

  static AppList? getList(String listId) => _listsBox.get(listId);

  static Future<void> deleteList(String listId) async {
    final cards = getListCards(listId);
    for (final card in cards) {
      await _cardsBox.delete(card.id);
    }
    await _listsBox.delete(listId);
  }

  // دوال إدارة الكروت
  static Future<void> addCard(CardItem card) async =>
      await _cardsBox.put(card.id, card);

  static List<CardItem> getListCards(String listId) =>
      _cardsBox.values.where((card) => card.listId == listId).toList();

  static CardItem? getCard(String cardId) => _cardsBox.get(cardId);

  static Future<void> deleteCard(String cardId) async =>
      await _cardsBox.delete(cardId);

  static Future<void> updateCard(CardItem card) async =>
      await _cardsBox.put(card.id, card);
}
