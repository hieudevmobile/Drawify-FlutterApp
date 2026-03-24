import '../../domain/entities/user.dart';
import '../models/user_model.dart';

extension UserModelMapper on UserModel {
  User toEntity() {
    return User(id: id, username: username, email: email, nickname: nickname);
  }
}
