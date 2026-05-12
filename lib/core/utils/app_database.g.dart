// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $UniversitasTabelTable extends UniversitasTabel
    with TableInfo<$UniversitasTabelTable, UniversitasTabelData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UniversitasTabelTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _domainsMeta =
      const VerificationMeta('domains');
  @override
  late final GeneratedColumn<String> domains = GeneratedColumn<String>(
      'domains', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _webPagesMeta =
      const VerificationMeta('webPages');
  @override
  late final GeneratedColumn<String> webPages = GeneratedColumn<String>(
      'web_pages', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _countryMeta =
      const VerificationMeta('country');
  @override
  late final GeneratedColumn<String> country = GeneratedColumn<String>(
      'country', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _alphaTwoCodeMeta =
      const VerificationMeta('alphaTwoCode');
  @override
  late final GeneratedColumn<String> alphaTwoCode = GeneratedColumn<String>(
      'alpha_two_code', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _stateProvinceMeta =
      const VerificationMeta('stateProvince');
  @override
  late final GeneratedColumn<String> stateProvince = GeneratedColumn<String>(
      'state_province', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [id, name, domains, webPages, country, alphaTwoCode, stateProvince];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'universitas_tabel';
  @override
  VerificationContext validateIntegrity(
      Insertable<UniversitasTabelData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('domains')) {
      context.handle(_domainsMeta,
          domains.isAcceptableOrUnknown(data['domains']!, _domainsMeta));
    } else if (isInserting) {
      context.missing(_domainsMeta);
    }
    if (data.containsKey('web_pages')) {
      context.handle(_webPagesMeta,
          webPages.isAcceptableOrUnknown(data['web_pages']!, _webPagesMeta));
    } else if (isInserting) {
      context.missing(_webPagesMeta);
    }
    if (data.containsKey('country')) {
      context.handle(_countryMeta,
          country.isAcceptableOrUnknown(data['country']!, _countryMeta));
    } else if (isInserting) {
      context.missing(_countryMeta);
    }
    if (data.containsKey('alpha_two_code')) {
      context.handle(
          _alphaTwoCodeMeta,
          alphaTwoCode.isAcceptableOrUnknown(
              data['alpha_two_code']!, _alphaTwoCodeMeta));
    } else if (isInserting) {
      context.missing(_alphaTwoCodeMeta);
    }
    if (data.containsKey('state_province')) {
      context.handle(
          _stateProvinceMeta,
          stateProvince.isAcceptableOrUnknown(
              data['state_province']!, _stateProvinceMeta));
    } else if (isInserting) {
      context.missing(_stateProvinceMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UniversitasTabelData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UniversitasTabelData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      domains: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}domains'])!,
      webPages: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}web_pages'])!,
      country: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}country'])!,
      alphaTwoCode: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}alpha_two_code'])!,
      stateProvince: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}state_province'])!,
    );
  }

  @override
  $UniversitasTabelTable createAlias(String alias) {
    return $UniversitasTabelTable(attachedDatabase, alias);
  }
}

class UniversitasTabelData extends DataClass
    implements Insertable<UniversitasTabelData> {
  final int id;
  final String name;
  final String domains;
  final String webPages;
  final String country;
  final String alphaTwoCode;
  final String stateProvince;
  const UniversitasTabelData(
      {required this.id,
      required this.name,
      required this.domains,
      required this.webPages,
      required this.country,
      required this.alphaTwoCode,
      required this.stateProvince});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['domains'] = Variable<String>(domains);
    map['web_pages'] = Variable<String>(webPages);
    map['country'] = Variable<String>(country);
    map['alpha_two_code'] = Variable<String>(alphaTwoCode);
    map['state_province'] = Variable<String>(stateProvince);
    return map;
  }

  UniversitasTabelCompanion toCompanion(bool nullToAbsent) {
    return UniversitasTabelCompanion(
      id: Value(id),
      name: Value(name),
      domains: Value(domains),
      webPages: Value(webPages),
      country: Value(country),
      alphaTwoCode: Value(alphaTwoCode),
      stateProvince: Value(stateProvince),
    );
  }

  factory UniversitasTabelData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UniversitasTabelData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      domains: serializer.fromJson<String>(json['domains']),
      webPages: serializer.fromJson<String>(json['webPages']),
      country: serializer.fromJson<String>(json['country']),
      alphaTwoCode: serializer.fromJson<String>(json['alphaTwoCode']),
      stateProvince: serializer.fromJson<String>(json['stateProvince']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'domains': serializer.toJson<String>(domains),
      'webPages': serializer.toJson<String>(webPages),
      'country': serializer.toJson<String>(country),
      'alphaTwoCode': serializer.toJson<String>(alphaTwoCode),
      'stateProvince': serializer.toJson<String>(stateProvince),
    };
  }

  UniversitasTabelData copyWith(
          {int? id,
          String? name,
          String? domains,
          String? webPages,
          String? country,
          String? alphaTwoCode,
          String? stateProvince}) =>
      UniversitasTabelData(
        id: id ?? this.id,
        name: name ?? this.name,
        domains: domains ?? this.domains,
        webPages: webPages ?? this.webPages,
        country: country ?? this.country,
        alphaTwoCode: alphaTwoCode ?? this.alphaTwoCode,
        stateProvince: stateProvince ?? this.stateProvince,
      );
  UniversitasTabelData copyWithCompanion(UniversitasTabelCompanion data) {
    return UniversitasTabelData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      domains: data.domains.present ? data.domains.value : this.domains,
      webPages: data.webPages.present ? data.webPages.value : this.webPages,
      country: data.country.present ? data.country.value : this.country,
      alphaTwoCode: data.alphaTwoCode.present
          ? data.alphaTwoCode.value
          : this.alphaTwoCode,
      stateProvince: data.stateProvince.present
          ? data.stateProvince.value
          : this.stateProvince,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UniversitasTabelData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('domains: $domains, ')
          ..write('webPages: $webPages, ')
          ..write('country: $country, ')
          ..write('alphaTwoCode: $alphaTwoCode, ')
          ..write('stateProvince: $stateProvince')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id, name, domains, webPages, country, alphaTwoCode, stateProvince);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UniversitasTabelData &&
          other.id == this.id &&
          other.name == this.name &&
          other.domains == this.domains &&
          other.webPages == this.webPages &&
          other.country == this.country &&
          other.alphaTwoCode == this.alphaTwoCode &&
          other.stateProvince == this.stateProvince);
}

class UniversitasTabelCompanion extends UpdateCompanion<UniversitasTabelData> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> domains;
  final Value<String> webPages;
  final Value<String> country;
  final Value<String> alphaTwoCode;
  final Value<String> stateProvince;
  const UniversitasTabelCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.domains = const Value.absent(),
    this.webPages = const Value.absent(),
    this.country = const Value.absent(),
    this.alphaTwoCode = const Value.absent(),
    this.stateProvince = const Value.absent(),
  });
  UniversitasTabelCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String domains,
    required String webPages,
    required String country,
    required String alphaTwoCode,
    required String stateProvince,
  })  : name = Value(name),
        domains = Value(domains),
        webPages = Value(webPages),
        country = Value(country),
        alphaTwoCode = Value(alphaTwoCode),
        stateProvince = Value(stateProvince);
  static Insertable<UniversitasTabelData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? domains,
    Expression<String>? webPages,
    Expression<String>? country,
    Expression<String>? alphaTwoCode,
    Expression<String>? stateProvince,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (domains != null) 'domains': domains,
      if (webPages != null) 'web_pages': webPages,
      if (country != null) 'country': country,
      if (alphaTwoCode != null) 'alpha_two_code': alphaTwoCode,
      if (stateProvince != null) 'state_province': stateProvince,
    });
  }

  UniversitasTabelCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<String>? domains,
      Value<String>? webPages,
      Value<String>? country,
      Value<String>? alphaTwoCode,
      Value<String>? stateProvince}) {
    return UniversitasTabelCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      domains: domains ?? this.domains,
      webPages: webPages ?? this.webPages,
      country: country ?? this.country,
      alphaTwoCode: alphaTwoCode ?? this.alphaTwoCode,
      stateProvince: stateProvince ?? this.stateProvince,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (domains.present) {
      map['domains'] = Variable<String>(domains.value);
    }
    if (webPages.present) {
      map['web_pages'] = Variable<String>(webPages.value);
    }
    if (country.present) {
      map['country'] = Variable<String>(country.value);
    }
    if (alphaTwoCode.present) {
      map['alpha_two_code'] = Variable<String>(alphaTwoCode.value);
    }
    if (stateProvince.present) {
      map['state_province'] = Variable<String>(stateProvince.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UniversitasTabelCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('domains: $domains, ')
          ..write('webPages: $webPages, ')
          ..write('country: $country, ')
          ..write('alphaTwoCode: $alphaTwoCode, ')
          ..write('stateProvince: $stateProvince')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UniversitasTabelTable universitasTabel =
      $UniversitasTabelTable(this);
  late final UniversitasDao universitasDao =
      UniversitasDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [universitasTabel];
}

typedef $$UniversitasTabelTableCreateCompanionBuilder
    = UniversitasTabelCompanion Function({
  Value<int> id,
  required String name,
  required String domains,
  required String webPages,
  required String country,
  required String alphaTwoCode,
  required String stateProvince,
});
typedef $$UniversitasTabelTableUpdateCompanionBuilder
    = UniversitasTabelCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> domains,
  Value<String> webPages,
  Value<String> country,
  Value<String> alphaTwoCode,
  Value<String> stateProvince,
});

class $$UniversitasTabelTableFilterComposer
    extends Composer<_$AppDatabase, $UniversitasTabelTable> {
  $$UniversitasTabelTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get domains => $composableBuilder(
      column: $table.domains, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get webPages => $composableBuilder(
      column: $table.webPages, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get country => $composableBuilder(
      column: $table.country, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get alphaTwoCode => $composableBuilder(
      column: $table.alphaTwoCode, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get stateProvince => $composableBuilder(
      column: $table.stateProvince, builder: (column) => ColumnFilters(column));
}

class $$UniversitasTabelTableOrderingComposer
    extends Composer<_$AppDatabase, $UniversitasTabelTable> {
  $$UniversitasTabelTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get domains => $composableBuilder(
      column: $table.domains, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get webPages => $composableBuilder(
      column: $table.webPages, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get country => $composableBuilder(
      column: $table.country, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get alphaTwoCode => $composableBuilder(
      column: $table.alphaTwoCode,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get stateProvince => $composableBuilder(
      column: $table.stateProvince,
      builder: (column) => ColumnOrderings(column));
}

class $$UniversitasTabelTableAnnotationComposer
    extends Composer<_$AppDatabase, $UniversitasTabelTable> {
  $$UniversitasTabelTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get domains =>
      $composableBuilder(column: $table.domains, builder: (column) => column);

  GeneratedColumn<String> get webPages =>
      $composableBuilder(column: $table.webPages, builder: (column) => column);

  GeneratedColumn<String> get country =>
      $composableBuilder(column: $table.country, builder: (column) => column);

  GeneratedColumn<String> get alphaTwoCode => $composableBuilder(
      column: $table.alphaTwoCode, builder: (column) => column);

  GeneratedColumn<String> get stateProvince => $composableBuilder(
      column: $table.stateProvince, builder: (column) => column);
}

class $$UniversitasTabelTableTableManager extends RootTableManager<
    _$AppDatabase,
    $UniversitasTabelTable,
    UniversitasTabelData,
    $$UniversitasTabelTableFilterComposer,
    $$UniversitasTabelTableOrderingComposer,
    $$UniversitasTabelTableAnnotationComposer,
    $$UniversitasTabelTableCreateCompanionBuilder,
    $$UniversitasTabelTableUpdateCompanionBuilder,
    (
      UniversitasTabelData,
      BaseReferences<_$AppDatabase, $UniversitasTabelTable,
          UniversitasTabelData>
    ),
    UniversitasTabelData,
    PrefetchHooks Function()> {
  $$UniversitasTabelTableTableManager(
      _$AppDatabase db, $UniversitasTabelTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UniversitasTabelTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UniversitasTabelTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UniversitasTabelTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> domains = const Value.absent(),
            Value<String> webPages = const Value.absent(),
            Value<String> country = const Value.absent(),
            Value<String> alphaTwoCode = const Value.absent(),
            Value<String> stateProvince = const Value.absent(),
          }) =>
              UniversitasTabelCompanion(
            id: id,
            name: name,
            domains: domains,
            webPages: webPages,
            country: country,
            alphaTwoCode: alphaTwoCode,
            stateProvince: stateProvince,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            required String domains,
            required String webPages,
            required String country,
            required String alphaTwoCode,
            required String stateProvince,
          }) =>
              UniversitasTabelCompanion.insert(
            id: id,
            name: name,
            domains: domains,
            webPages: webPages,
            country: country,
            alphaTwoCode: alphaTwoCode,
            stateProvince: stateProvince,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$UniversitasTabelTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $UniversitasTabelTable,
    UniversitasTabelData,
    $$UniversitasTabelTableFilterComposer,
    $$UniversitasTabelTableOrderingComposer,
    $$UniversitasTabelTableAnnotationComposer,
    $$UniversitasTabelTableCreateCompanionBuilder,
    $$UniversitasTabelTableUpdateCompanionBuilder,
    (
      UniversitasTabelData,
      BaseReferences<_$AppDatabase, $UniversitasTabelTable,
          UniversitasTabelData>
    ),
    UniversitasTabelData,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UniversitasTabelTableTableManager get universitasTabel =>
      $$UniversitasTabelTableTableManager(_db, _db.universitasTabel);
}
