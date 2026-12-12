// constructor parameter type does not match property type

import 'package:isar_community/isar.dart';

@collection
class Model {
  Model({int value = 0}) {
    this.value = value == 0 ? null : value;
  }

  Id? id;
  int? value;
}
