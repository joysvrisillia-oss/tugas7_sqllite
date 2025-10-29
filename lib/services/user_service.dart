import '../db_helper/repository.dart';
import '../model/user.dart';

class UserService {
  final Repository _repository = Repository();

  Future<int?> saveUser(User user) async {
    return await _repository.insertData('user', user.toMap());
  }

  Future<List<User>> readAllUsers() async {
    var rows = await _repository.readData('user');
    List<User> list = [];
    if (rows != null) {
      for (var row in rows) {
        list.add(User.fromMap(row));
      }
    }
    return list;
  }

  Future<int?> updateUser(User user) async {
    return await _repository.updateData('user', user.toMap());
  }

  Future<int?> deleteUser(int id) async {
    return await _repository.deleteDataById('user', id);
  }
}
