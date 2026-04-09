// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $FavoriteArticlesTable extends FavoriteArticles
    with TableInfo<$FavoriteArticlesTable, FavoriteArticle> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FavoriteArticlesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _urlMeta = const VerificationMeta('url');
  @override
  late final GeneratedColumn<String> url = GeneratedColumn<String>(
    'url',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _jsonDataMeta = const VerificationMeta(
    'jsonData',
  );
  @override
  late final GeneratedColumn<String> jsonData = GeneratedColumn<String>(
    'json_data',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _savedAtMeta = const VerificationMeta(
    'savedAt',
  );
  @override
  late final GeneratedColumn<DateTime> savedAt = GeneratedColumn<DateTime>(
    'saved_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [url, jsonData, savedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'favorite_articles';
  @override
  VerificationContext validateIntegrity(
    Insertable<FavoriteArticle> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('url')) {
      context.handle(
        _urlMeta,
        url.isAcceptableOrUnknown(data['url']!, _urlMeta),
      );
    } else if (isInserting) {
      context.missing(_urlMeta);
    }
    if (data.containsKey('json_data')) {
      context.handle(
        _jsonDataMeta,
        jsonData.isAcceptableOrUnknown(data['json_data']!, _jsonDataMeta),
      );
    } else if (isInserting) {
      context.missing(_jsonDataMeta);
    }
    if (data.containsKey('saved_at')) {
      context.handle(
        _savedAtMeta,
        savedAt.isAcceptableOrUnknown(data['saved_at']!, _savedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {url};
  @override
  FavoriteArticle map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FavoriteArticle(
      url: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}url'],
      )!,
      jsonData: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}json_data'],
      )!,
      savedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}saved_at'],
      )!,
    );
  }

  @override
  $FavoriteArticlesTable createAlias(String alias) {
    return $FavoriteArticlesTable(attachedDatabase, alias);
  }
}

class FavoriteArticle extends DataClass implements Insertable<FavoriteArticle> {
  final String url;
  final String jsonData;
  final DateTime savedAt;
  const FavoriteArticle({
    required this.url,
    required this.jsonData,
    required this.savedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['url'] = Variable<String>(url);
    map['json_data'] = Variable<String>(jsonData);
    map['saved_at'] = Variable<DateTime>(savedAt);
    return map;
  }

  FavoriteArticlesCompanion toCompanion(bool nullToAbsent) {
    return FavoriteArticlesCompanion(
      url: Value(url),
      jsonData: Value(jsonData),
      savedAt: Value(savedAt),
    );
  }

  factory FavoriteArticle.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FavoriteArticle(
      url: serializer.fromJson<String>(json['url']),
      jsonData: serializer.fromJson<String>(json['jsonData']),
      savedAt: serializer.fromJson<DateTime>(json['savedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'url': serializer.toJson<String>(url),
      'jsonData': serializer.toJson<String>(jsonData),
      'savedAt': serializer.toJson<DateTime>(savedAt),
    };
  }

  FavoriteArticle copyWith({
    String? url,
    String? jsonData,
    DateTime? savedAt,
  }) => FavoriteArticle(
    url: url ?? this.url,
    jsonData: jsonData ?? this.jsonData,
    savedAt: savedAt ?? this.savedAt,
  );
  FavoriteArticle copyWithCompanion(FavoriteArticlesCompanion data) {
    return FavoriteArticle(
      url: data.url.present ? data.url.value : this.url,
      jsonData: data.jsonData.present ? data.jsonData.value : this.jsonData,
      savedAt: data.savedAt.present ? data.savedAt.value : this.savedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FavoriteArticle(')
          ..write('url: $url, ')
          ..write('jsonData: $jsonData, ')
          ..write('savedAt: $savedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(url, jsonData, savedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FavoriteArticle &&
          other.url == this.url &&
          other.jsonData == this.jsonData &&
          other.savedAt == this.savedAt);
}

class FavoriteArticlesCompanion extends UpdateCompanion<FavoriteArticle> {
  final Value<String> url;
  final Value<String> jsonData;
  final Value<DateTime> savedAt;
  final Value<int> rowid;
  const FavoriteArticlesCompanion({
    this.url = const Value.absent(),
    this.jsonData = const Value.absent(),
    this.savedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FavoriteArticlesCompanion.insert({
    required String url,
    required String jsonData,
    this.savedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : url = Value(url),
       jsonData = Value(jsonData);
  static Insertable<FavoriteArticle> custom({
    Expression<String>? url,
    Expression<String>? jsonData,
    Expression<DateTime>? savedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (url != null) 'url': url,
      if (jsonData != null) 'json_data': jsonData,
      if (savedAt != null) 'saved_at': savedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FavoriteArticlesCompanion copyWith({
    Value<String>? url,
    Value<String>? jsonData,
    Value<DateTime>? savedAt,
    Value<int>? rowid,
  }) {
    return FavoriteArticlesCompanion(
      url: url ?? this.url,
      jsonData: jsonData ?? this.jsonData,
      savedAt: savedAt ?? this.savedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (url.present) {
      map['url'] = Variable<String>(url.value);
    }
    if (jsonData.present) {
      map['json_data'] = Variable<String>(jsonData.value);
    }
    if (savedAt.present) {
      map['saved_at'] = Variable<DateTime>(savedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FavoriteArticlesCompanion(')
          ..write('url: $url, ')
          ..write('jsonData: $jsonData, ')
          ..write('savedAt: $savedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $FavoriteArticlesTable favoriteArticles = $FavoriteArticlesTable(
    this,
  );
  late final FavoriteArticleDao favoriteArticleDao = FavoriteArticleDao(
    this as AppDatabase,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [favoriteArticles];
}

typedef $$FavoriteArticlesTableCreateCompanionBuilder =
    FavoriteArticlesCompanion Function({
      required String url,
      required String jsonData,
      Value<DateTime> savedAt,
      Value<int> rowid,
    });
typedef $$FavoriteArticlesTableUpdateCompanionBuilder =
    FavoriteArticlesCompanion Function({
      Value<String> url,
      Value<String> jsonData,
      Value<DateTime> savedAt,
      Value<int> rowid,
    });

class $$FavoriteArticlesTableFilterComposer
    extends Composer<_$AppDatabase, $FavoriteArticlesTable> {
  $$FavoriteArticlesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get jsonData => $composableBuilder(
    column: $table.jsonData,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get savedAt => $composableBuilder(
    column: $table.savedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FavoriteArticlesTableOrderingComposer
    extends Composer<_$AppDatabase, $FavoriteArticlesTable> {
  $$FavoriteArticlesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get url => $composableBuilder(
    column: $table.url,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get jsonData => $composableBuilder(
    column: $table.jsonData,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get savedAt => $composableBuilder(
    column: $table.savedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FavoriteArticlesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FavoriteArticlesTable> {
  $$FavoriteArticlesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get url =>
      $composableBuilder(column: $table.url, builder: (column) => column);

  GeneratedColumn<String> get jsonData =>
      $composableBuilder(column: $table.jsonData, builder: (column) => column);

  GeneratedColumn<DateTime> get savedAt =>
      $composableBuilder(column: $table.savedAt, builder: (column) => column);
}

class $$FavoriteArticlesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FavoriteArticlesTable,
          FavoriteArticle,
          $$FavoriteArticlesTableFilterComposer,
          $$FavoriteArticlesTableOrderingComposer,
          $$FavoriteArticlesTableAnnotationComposer,
          $$FavoriteArticlesTableCreateCompanionBuilder,
          $$FavoriteArticlesTableUpdateCompanionBuilder,
          (
            FavoriteArticle,
            BaseReferences<
              _$AppDatabase,
              $FavoriteArticlesTable,
              FavoriteArticle
            >,
          ),
          FavoriteArticle,
          PrefetchHooks Function()
        > {
  $$FavoriteArticlesTableTableManager(
    _$AppDatabase db,
    $FavoriteArticlesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FavoriteArticlesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FavoriteArticlesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FavoriteArticlesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> url = const Value.absent(),
                Value<String> jsonData = const Value.absent(),
                Value<DateTime> savedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FavoriteArticlesCompanion(
                url: url,
                jsonData: jsonData,
                savedAt: savedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String url,
                required String jsonData,
                Value<DateTime> savedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FavoriteArticlesCompanion.insert(
                url: url,
                jsonData: jsonData,
                savedAt: savedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FavoriteArticlesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FavoriteArticlesTable,
      FavoriteArticle,
      $$FavoriteArticlesTableFilterComposer,
      $$FavoriteArticlesTableOrderingComposer,
      $$FavoriteArticlesTableAnnotationComposer,
      $$FavoriteArticlesTableCreateCompanionBuilder,
      $$FavoriteArticlesTableUpdateCompanionBuilder,
      (
        FavoriteArticle,
        BaseReferences<_$AppDatabase, $FavoriteArticlesTable, FavoriteArticle>,
      ),
      FavoriteArticle,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$FavoriteArticlesTableTableManager get favoriteArticles =>
      $$FavoriteArticlesTableTableManager(_db, _db.favoriteArticles);
}
