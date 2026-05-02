import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

part 'database.g.dart';

// 赌约表
class Bets extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get rewardText => text()();
  TextColumn get punishmentText => text()();
  IntColumn get status =>
      integer().withDefault(const Constant(0))(); // 0=进行中, 1=赢, 2=输
  TextColumn get resultNote => text().nullable()();
  TextColumn get resultImagePath => text().nullable()();
  TextColumn get resultAudioPath => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

@DriftDatabase(tables: [Bets])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.addColumn(bets, bets.resultAudioPath);
      }
    },
  );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'bets.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
