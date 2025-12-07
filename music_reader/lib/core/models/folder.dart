import 'package:hive/hive.dart';

part 'folder.g.dart';

@HiveType(typeId: 0)
class Folder extends HiveObject {
  @HiveField(0)
  late String name;

  @HiveField(1)
  late List<String> scorePaths;

  Folder({required this.name, this.scorePaths = const []});
}
