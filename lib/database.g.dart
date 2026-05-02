// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $BetsTable extends Bets with TableInfo<$BetsTable, Bet> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BetsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rewardTextMeta = const VerificationMeta(
    'rewardText',
  );
  @override
  late final GeneratedColumn<String> rewardText = GeneratedColumn<String>(
    'reward_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _punishmentTextMeta = const VerificationMeta(
    'punishmentText',
  );
  @override
  late final GeneratedColumn<String> punishmentText = GeneratedColumn<String>(
    'punishment_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<int> status = GeneratedColumn<int>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _resultNoteMeta = const VerificationMeta(
    'resultNote',
  );
  @override
  late final GeneratedColumn<String> resultNote = GeneratedColumn<String>(
    'result_note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _resultImagePathMeta = const VerificationMeta(
    'resultImagePath',
  );
  @override
  late final GeneratedColumn<String> resultImagePath = GeneratedColumn<String>(
    'result_image_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _resultAudioPathMeta = const VerificationMeta(
    'resultAudioPath',
  );
  @override
  late final GeneratedColumn<String> resultAudioPath = GeneratedColumn<String>(
    'result_audio_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    rewardText,
    punishmentText,
    status,
    resultNote,
    resultImagePath,
    resultAudioPath,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bets';
  @override
  VerificationContext validateIntegrity(
    Insertable<Bet> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('reward_text')) {
      context.handle(
        _rewardTextMeta,
        rewardText.isAcceptableOrUnknown(data['reward_text']!, _rewardTextMeta),
      );
    } else if (isInserting) {
      context.missing(_rewardTextMeta);
    }
    if (data.containsKey('punishment_text')) {
      context.handle(
        _punishmentTextMeta,
        punishmentText.isAcceptableOrUnknown(
          data['punishment_text']!,
          _punishmentTextMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_punishmentTextMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('result_note')) {
      context.handle(
        _resultNoteMeta,
        resultNote.isAcceptableOrUnknown(data['result_note']!, _resultNoteMeta),
      );
    }
    if (data.containsKey('result_image_path')) {
      context.handle(
        _resultImagePathMeta,
        resultImagePath.isAcceptableOrUnknown(
          data['result_image_path']!,
          _resultImagePathMeta,
        ),
      );
    }
    if (data.containsKey('result_audio_path')) {
      context.handle(
        _resultAudioPathMeta,
        resultAudioPath.isAcceptableOrUnknown(
          data['result_audio_path']!,
          _resultAudioPathMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Bet map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Bet(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      rewardText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reward_text'],
      )!,
      punishmentText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}punishment_text'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}status'],
      )!,
      resultNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}result_note'],
      ),
      resultImagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}result_image_path'],
      ),
      resultAudioPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}result_audio_path'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $BetsTable createAlias(String alias) {
    return $BetsTable(attachedDatabase, alias);
  }
}

class Bet extends DataClass implements Insertable<Bet> {
  final int id;
  final String title;
  final String rewardText;
  final String punishmentText;
  final int status;
  final String? resultNote;
  final String? resultImagePath;
  final String? resultAudioPath;
  final DateTime createdAt;
  const Bet({
    required this.id,
    required this.title,
    required this.rewardText,
    required this.punishmentText,
    required this.status,
    this.resultNote,
    this.resultImagePath,
    this.resultAudioPath,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    map['reward_text'] = Variable<String>(rewardText);
    map['punishment_text'] = Variable<String>(punishmentText);
    map['status'] = Variable<int>(status);
    if (!nullToAbsent || resultNote != null) {
      map['result_note'] = Variable<String>(resultNote);
    }
    if (!nullToAbsent || resultImagePath != null) {
      map['result_image_path'] = Variable<String>(resultImagePath);
    }
    if (!nullToAbsent || resultAudioPath != null) {
      map['result_audio_path'] = Variable<String>(resultAudioPath);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  BetsCompanion toCompanion(bool nullToAbsent) {
    return BetsCompanion(
      id: Value(id),
      title: Value(title),
      rewardText: Value(rewardText),
      punishmentText: Value(punishmentText),
      status: Value(status),
      resultNote: resultNote == null && nullToAbsent
          ? const Value.absent()
          : Value(resultNote),
      resultImagePath: resultImagePath == null && nullToAbsent
          ? const Value.absent()
          : Value(resultImagePath),
      resultAudioPath: resultAudioPath == null && nullToAbsent
          ? const Value.absent()
          : Value(resultAudioPath),
      createdAt: Value(createdAt),
    );
  }

  factory Bet.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Bet(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      rewardText: serializer.fromJson<String>(json['rewardText']),
      punishmentText: serializer.fromJson<String>(json['punishmentText']),
      status: serializer.fromJson<int>(json['status']),
      resultNote: serializer.fromJson<String?>(json['resultNote']),
      resultImagePath: serializer.fromJson<String?>(json['resultImagePath']),
      resultAudioPath: serializer.fromJson<String?>(json['resultAudioPath']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'rewardText': serializer.toJson<String>(rewardText),
      'punishmentText': serializer.toJson<String>(punishmentText),
      'status': serializer.toJson<int>(status),
      'resultNote': serializer.toJson<String?>(resultNote),
      'resultImagePath': serializer.toJson<String?>(resultImagePath),
      'resultAudioPath': serializer.toJson<String?>(resultAudioPath),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  Bet copyWith({
    int? id,
    String? title,
    String? rewardText,
    String? punishmentText,
    int? status,
    Value<String?> resultNote = const Value.absent(),
    Value<String?> resultImagePath = const Value.absent(),
    Value<String?> resultAudioPath = const Value.absent(),
    DateTime? createdAt,
  }) => Bet(
    id: id ?? this.id,
    title: title ?? this.title,
    rewardText: rewardText ?? this.rewardText,
    punishmentText: punishmentText ?? this.punishmentText,
    status: status ?? this.status,
    resultNote: resultNote.present ? resultNote.value : this.resultNote,
    resultImagePath: resultImagePath.present
        ? resultImagePath.value
        : this.resultImagePath,
    resultAudioPath: resultAudioPath.present
        ? resultAudioPath.value
        : this.resultAudioPath,
    createdAt: createdAt ?? this.createdAt,
  );
  Bet copyWithCompanion(BetsCompanion data) {
    return Bet(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      rewardText: data.rewardText.present
          ? data.rewardText.value
          : this.rewardText,
      punishmentText: data.punishmentText.present
          ? data.punishmentText.value
          : this.punishmentText,
      status: data.status.present ? data.status.value : this.status,
      resultNote: data.resultNote.present
          ? data.resultNote.value
          : this.resultNote,
      resultImagePath: data.resultImagePath.present
          ? data.resultImagePath.value
          : this.resultImagePath,
      resultAudioPath: data.resultAudioPath.present
          ? data.resultAudioPath.value
          : this.resultAudioPath,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Bet(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('rewardText: $rewardText, ')
          ..write('punishmentText: $punishmentText, ')
          ..write('status: $status, ')
          ..write('resultNote: $resultNote, ')
          ..write('resultImagePath: $resultImagePath, ')
          ..write('resultAudioPath: $resultAudioPath, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    title,
    rewardText,
    punishmentText,
    status,
    resultNote,
    resultImagePath,
    resultAudioPath,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Bet &&
          other.id == this.id &&
          other.title == this.title &&
          other.rewardText == this.rewardText &&
          other.punishmentText == this.punishmentText &&
          other.status == this.status &&
          other.resultNote == this.resultNote &&
          other.resultImagePath == this.resultImagePath &&
          other.resultAudioPath == this.resultAudioPath &&
          other.createdAt == this.createdAt);
}

class BetsCompanion extends UpdateCompanion<Bet> {
  final Value<int> id;
  final Value<String> title;
  final Value<String> rewardText;
  final Value<String> punishmentText;
  final Value<int> status;
  final Value<String?> resultNote;
  final Value<String?> resultImagePath;
  final Value<String?> resultAudioPath;
  final Value<DateTime> createdAt;
  const BetsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.rewardText = const Value.absent(),
    this.punishmentText = const Value.absent(),
    this.status = const Value.absent(),
    this.resultNote = const Value.absent(),
    this.resultImagePath = const Value.absent(),
    this.resultAudioPath = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  BetsCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    required String rewardText,
    required String punishmentText,
    this.status = const Value.absent(),
    this.resultNote = const Value.absent(),
    this.resultImagePath = const Value.absent(),
    this.resultAudioPath = const Value.absent(),
    this.createdAt = const Value.absent(),
  }) : title = Value(title),
       rewardText = Value(rewardText),
       punishmentText = Value(punishmentText);
  static Insertable<Bet> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? rewardText,
    Expression<String>? punishmentText,
    Expression<int>? status,
    Expression<String>? resultNote,
    Expression<String>? resultImagePath,
    Expression<String>? resultAudioPath,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (rewardText != null) 'reward_text': rewardText,
      if (punishmentText != null) 'punishment_text': punishmentText,
      if (status != null) 'status': status,
      if (resultNote != null) 'result_note': resultNote,
      if (resultImagePath != null) 'result_image_path': resultImagePath,
      if (resultAudioPath != null) 'result_audio_path': resultAudioPath,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  BetsCompanion copyWith({
    Value<int>? id,
    Value<String>? title,
    Value<String>? rewardText,
    Value<String>? punishmentText,
    Value<int>? status,
    Value<String?>? resultNote,
    Value<String?>? resultImagePath,
    Value<String?>? resultAudioPath,
    Value<DateTime>? createdAt,
  }) {
    return BetsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      rewardText: rewardText ?? this.rewardText,
      punishmentText: punishmentText ?? this.punishmentText,
      status: status ?? this.status,
      resultNote: resultNote ?? this.resultNote,
      resultImagePath: resultImagePath ?? this.resultImagePath,
      resultAudioPath: resultAudioPath ?? this.resultAudioPath,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (rewardText.present) {
      map['reward_text'] = Variable<String>(rewardText.value);
    }
    if (punishmentText.present) {
      map['punishment_text'] = Variable<String>(punishmentText.value);
    }
    if (status.present) {
      map['status'] = Variable<int>(status.value);
    }
    if (resultNote.present) {
      map['result_note'] = Variable<String>(resultNote.value);
    }
    if (resultImagePath.present) {
      map['result_image_path'] = Variable<String>(resultImagePath.value);
    }
    if (resultAudioPath.present) {
      map['result_audio_path'] = Variable<String>(resultAudioPath.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BetsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('rewardText: $rewardText, ')
          ..write('punishmentText: $punishmentText, ')
          ..write('status: $status, ')
          ..write('resultNote: $resultNote, ')
          ..write('resultImagePath: $resultImagePath, ')
          ..write('resultAudioPath: $resultAudioPath, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $BetsTable bets = $BetsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [bets];
}

typedef $$BetsTableCreateCompanionBuilder =
    BetsCompanion Function({
      Value<int> id,
      required String title,
      required String rewardText,
      required String punishmentText,
      Value<int> status,
      Value<String?> resultNote,
      Value<String?> resultImagePath,
      Value<String?> resultAudioPath,
      Value<DateTime> createdAt,
    });
typedef $$BetsTableUpdateCompanionBuilder =
    BetsCompanion Function({
      Value<int> id,
      Value<String> title,
      Value<String> rewardText,
      Value<String> punishmentText,
      Value<int> status,
      Value<String?> resultNote,
      Value<String?> resultImagePath,
      Value<String?> resultAudioPath,
      Value<DateTime> createdAt,
    });

class $$BetsTableFilterComposer extends Composer<_$AppDatabase, $BetsTable> {
  $$BetsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rewardText => $composableBuilder(
    column: $table.rewardText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get punishmentText => $composableBuilder(
    column: $table.punishmentText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get resultNote => $composableBuilder(
    column: $table.resultNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get resultImagePath => $composableBuilder(
    column: $table.resultImagePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get resultAudioPath => $composableBuilder(
    column: $table.resultAudioPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BetsTableOrderingComposer extends Composer<_$AppDatabase, $BetsTable> {
  $$BetsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rewardText => $composableBuilder(
    column: $table.rewardText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get punishmentText => $composableBuilder(
    column: $table.punishmentText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get resultNote => $composableBuilder(
    column: $table.resultNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get resultImagePath => $composableBuilder(
    column: $table.resultImagePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get resultAudioPath => $composableBuilder(
    column: $table.resultAudioPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BetsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BetsTable> {
  $$BetsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get rewardText => $composableBuilder(
    column: $table.rewardText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get punishmentText => $composableBuilder(
    column: $table.punishmentText,
    builder: (column) => column,
  );

  GeneratedColumn<int> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get resultNote => $composableBuilder(
    column: $table.resultNote,
    builder: (column) => column,
  );

  GeneratedColumn<String> get resultImagePath => $composableBuilder(
    column: $table.resultImagePath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get resultAudioPath => $composableBuilder(
    column: $table.resultAudioPath,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$BetsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BetsTable,
          Bet,
          $$BetsTableFilterComposer,
          $$BetsTableOrderingComposer,
          $$BetsTableAnnotationComposer,
          $$BetsTableCreateCompanionBuilder,
          $$BetsTableUpdateCompanionBuilder,
          (Bet, BaseReferences<_$AppDatabase, $BetsTable, Bet>),
          Bet,
          PrefetchHooks Function()
        > {
  $$BetsTableTableManager(_$AppDatabase db, $BetsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BetsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BetsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BetsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> rewardText = const Value.absent(),
                Value<String> punishmentText = const Value.absent(),
                Value<int> status = const Value.absent(),
                Value<String?> resultNote = const Value.absent(),
                Value<String?> resultImagePath = const Value.absent(),
                Value<String?> resultAudioPath = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => BetsCompanion(
                id: id,
                title: title,
                rewardText: rewardText,
                punishmentText: punishmentText,
                status: status,
                resultNote: resultNote,
                resultImagePath: resultImagePath,
                resultAudioPath: resultAudioPath,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String title,
                required String rewardText,
                required String punishmentText,
                Value<int> status = const Value.absent(),
                Value<String?> resultNote = const Value.absent(),
                Value<String?> resultImagePath = const Value.absent(),
                Value<String?> resultAudioPath = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => BetsCompanion.insert(
                id: id,
                title: title,
                rewardText: rewardText,
                punishmentText: punishmentText,
                status: status,
                resultNote: resultNote,
                resultImagePath: resultImagePath,
                resultAudioPath: resultAudioPath,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BetsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BetsTable,
      Bet,
      $$BetsTableFilterComposer,
      $$BetsTableOrderingComposer,
      $$BetsTableAnnotationComposer,
      $$BetsTableCreateCompanionBuilder,
      $$BetsTableUpdateCompanionBuilder,
      (Bet, BaseReferences<_$AppDatabase, $BetsTable, Bet>),
      Bet,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$BetsTableTableManager get bets => $$BetsTableTableManager(_db, _db.bets);
}
