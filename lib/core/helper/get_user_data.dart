import 'dart:convert';

import 'package:fruits_e_commerce/constant.dart';
import 'package:fruits_e_commerce/core/services/shared_preferences_singleton.dart';
import 'package:fruits_e_commerce/features/auth/data/models/user_model.dart';
import 'package:fruits_e_commerce/features/auth/domain/entities/user_entity.dart';

UserEntity getUserData() {
  var jsonString = Prefs.getString(kSaveUserData);

  UserEntity userEntity = UserModel.fromJson(jsonDecode(jsonString));
  return userEntity;
}
