import 'package:drift/drift.dart';

class FavoriteArticles extends Table {
  TextColumn get url => text()();
  TextColumn get jsonData => text()();
  DateTimeColumn get savedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {url};
}
