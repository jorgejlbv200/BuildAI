// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ProjectsTable extends Projects with TableInfo<$ProjectsTable, Project> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProjectsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 120,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _projectTypeMeta = const VerificationMeta(
    'projectType',
  );
  @override
  late final GeneratedColumn<String> projectType = GeneratedColumn<String>(
    'project_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _provinceMeta = const VerificationMeta(
    'province',
  );
  @override
  late final GeneratedColumn<String> province = GeneratedColumn<String>(
    'province',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _cityMeta = const VerificationMeta('city');
  @override
  late final GeneratedColumn<String> city = GeneratedColumn<String>(
    'city',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _landAreaM2Meta = const VerificationMeta(
    'landAreaM2',
  );
  @override
  late final GeneratedColumn<double> landAreaM2 = GeneratedColumn<double>(
    'land_area_m2',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _constructionAreaM2Meta =
      const VerificationMeta('constructionAreaM2');
  @override
  late final GeneratedColumn<double> constructionAreaM2 =
      GeneratedColumn<double>(
        'construction_area_m2',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  static const VerificationMeta _floorsMeta = const VerificationMeta('floors');
  @override
  late final GeneratedColumn<int> floors = GeneratedColumn<int>(
    'floors',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _availableBudgetCentsMeta =
      const VerificationMeta('availableBudgetCents');
  @override
  late final GeneratedColumn<int> availableBudgetCents = GeneratedColumn<int>(
    'available_budget_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('draft'),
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _indirectCostCentsMeta = const VerificationMeta(
    'indirectCostCents',
  );
  @override
  late final GeneratedColumn<int> indirectCostCents = GeneratedColumn<int>(
    'indirect_cost_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _contingencyRateMeta = const VerificationMeta(
    'contingencyRate',
  );
  @override
  late final GeneratedColumn<double> contingencyRate = GeneratedColumn<double>(
    'contingency_rate',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _taxRateMeta = const VerificationMeta(
    'taxRate',
  );
  @override
  late final GeneratedColumn<double> taxRate = GeneratedColumn<double>(
    'tax_rate',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _architecturalStyleMeta =
      const VerificationMeta('architecturalStyle');
  @override
  late final GeneratedColumn<String> architecturalStyle =
      GeneratedColumn<String>(
        'architectural_style',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _finishLevelMeta = const VerificationMeta(
    'finishLevel',
  );
  @override
  late final GeneratedColumn<String> finishLevel = GeneratedColumn<String>(
    'finish_level',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('standard'),
  );
  static const VerificationMeta _facadeMaterialMeta = const VerificationMeta(
    'facadeMaterial',
  );
  @override
  late final GeneratedColumn<String> facadeMaterial = GeneratedColumn<String>(
    'facade_material',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _roofTypeMeta = const VerificationMeta(
    'roofType',
  );
  @override
  late final GeneratedColumn<String> roofType = GeneratedColumn<String>(
    'roof_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _exteriorColorMeta = const VerificationMeta(
    'exteriorColor',
  );
  @override
  late final GeneratedColumn<String> exteriorColor = GeneratedColumn<String>(
    'exterior_color',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    description,
    projectType,
    province,
    city,
    landAreaM2,
    constructionAreaM2,
    floors,
    availableBudgetCents,
    status,
    createdAt,
    updatedAt,
    deletedAt,
    indirectCostCents,
    contingencyRate,
    taxRate,
    architecturalStyle,
    finishLevel,
    facadeMaterial,
    roofType,
    exteriorColor,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'projects';
  @override
  VerificationContext validateIntegrity(
    Insertable<Project> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('project_type')) {
      context.handle(
        _projectTypeMeta,
        projectType.isAcceptableOrUnknown(
          data['project_type']!,
          _projectTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_projectTypeMeta);
    }
    if (data.containsKey('province')) {
      context.handle(
        _provinceMeta,
        province.isAcceptableOrUnknown(data['province']!, _provinceMeta),
      );
    }
    if (data.containsKey('city')) {
      context.handle(
        _cityMeta,
        city.isAcceptableOrUnknown(data['city']!, _cityMeta),
      );
    }
    if (data.containsKey('land_area_m2')) {
      context.handle(
        _landAreaM2Meta,
        landAreaM2.isAcceptableOrUnknown(
          data['land_area_m2']!,
          _landAreaM2Meta,
        ),
      );
    }
    if (data.containsKey('construction_area_m2')) {
      context.handle(
        _constructionAreaM2Meta,
        constructionAreaM2.isAcceptableOrUnknown(
          data['construction_area_m2']!,
          _constructionAreaM2Meta,
        ),
      );
    }
    if (data.containsKey('floors')) {
      context.handle(
        _floorsMeta,
        floors.isAcceptableOrUnknown(data['floors']!, _floorsMeta),
      );
    }
    if (data.containsKey('available_budget_cents')) {
      context.handle(
        _availableBudgetCentsMeta,
        availableBudgetCents.isAcceptableOrUnknown(
          data['available_budget_cents']!,
          _availableBudgetCentsMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('indirect_cost_cents')) {
      context.handle(
        _indirectCostCentsMeta,
        indirectCostCents.isAcceptableOrUnknown(
          data['indirect_cost_cents']!,
          _indirectCostCentsMeta,
        ),
      );
    }
    if (data.containsKey('contingency_rate')) {
      context.handle(
        _contingencyRateMeta,
        contingencyRate.isAcceptableOrUnknown(
          data['contingency_rate']!,
          _contingencyRateMeta,
        ),
      );
    }
    if (data.containsKey('tax_rate')) {
      context.handle(
        _taxRateMeta,
        taxRate.isAcceptableOrUnknown(data['tax_rate']!, _taxRateMeta),
      );
    }
    if (data.containsKey('architectural_style')) {
      context.handle(
        _architecturalStyleMeta,
        architecturalStyle.isAcceptableOrUnknown(
          data['architectural_style']!,
          _architecturalStyleMeta,
        ),
      );
    }
    if (data.containsKey('finish_level')) {
      context.handle(
        _finishLevelMeta,
        finishLevel.isAcceptableOrUnknown(
          data['finish_level']!,
          _finishLevelMeta,
        ),
      );
    }
    if (data.containsKey('facade_material')) {
      context.handle(
        _facadeMaterialMeta,
        facadeMaterial.isAcceptableOrUnknown(
          data['facade_material']!,
          _facadeMaterialMeta,
        ),
      );
    }
    if (data.containsKey('roof_type')) {
      context.handle(
        _roofTypeMeta,
        roofType.isAcceptableOrUnknown(data['roof_type']!, _roofTypeMeta),
      );
    }
    if (data.containsKey('exterior_color')) {
      context.handle(
        _exteriorColorMeta,
        exteriorColor.isAcceptableOrUnknown(
          data['exterior_color']!,
          _exteriorColorMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Project map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Project(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      projectType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_type'],
      )!,
      province: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}province'],
      )!,
      city: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}city'],
      )!,
      landAreaM2: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}land_area_m2'],
      )!,
      constructionAreaM2: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}construction_area_m2'],
      )!,
      floors: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}floors'],
      )!,
      availableBudgetCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}available_budget_cents'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      indirectCostCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}indirect_cost_cents'],
      )!,
      contingencyRate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}contingency_rate'],
      )!,
      taxRate: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}tax_rate'],
      )!,
      architecturalStyle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}architectural_style'],
      )!,
      finishLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}finish_level'],
      )!,
      facadeMaterial: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}facade_material'],
      )!,
      roofType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}roof_type'],
      )!,
      exteriorColor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exterior_color'],
      )!,
    );
  }

  @override
  $ProjectsTable createAlias(String alias) {
    return $ProjectsTable(attachedDatabase, alias);
  }
}

class Project extends DataClass implements Insertable<Project> {
  final String id;
  final String name;
  final String description;
  final String projectType;
  final String province;
  final String city;
  final double landAreaM2;
  final double constructionAreaM2;
  final int floors;
  final int availableBudgetCents;
  final String status;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  final int indirectCostCents;
  final double contingencyRate;
  final double taxRate;
  final String architecturalStyle;
  final String finishLevel;
  final String facadeMaterial;
  final String roofType;
  final String exteriorColor;
  const Project({
    required this.id,
    required this.name,
    required this.description,
    required this.projectType,
    required this.province,
    required this.city,
    required this.landAreaM2,
    required this.constructionAreaM2,
    required this.floors,
    required this.availableBudgetCents,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.indirectCostCents,
    required this.contingencyRate,
    required this.taxRate,
    required this.architecturalStyle,
    required this.finishLevel,
    required this.facadeMaterial,
    required this.roofType,
    required this.exteriorColor,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['description'] = Variable<String>(description);
    map['project_type'] = Variable<String>(projectType);
    map['province'] = Variable<String>(province);
    map['city'] = Variable<String>(city);
    map['land_area_m2'] = Variable<double>(landAreaM2);
    map['construction_area_m2'] = Variable<double>(constructionAreaM2);
    map['floors'] = Variable<int>(floors);
    map['available_budget_cents'] = Variable<int>(availableBudgetCents);
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['indirect_cost_cents'] = Variable<int>(indirectCostCents);
    map['contingency_rate'] = Variable<double>(contingencyRate);
    map['tax_rate'] = Variable<double>(taxRate);
    map['architectural_style'] = Variable<String>(architecturalStyle);
    map['finish_level'] = Variable<String>(finishLevel);
    map['facade_material'] = Variable<String>(facadeMaterial);
    map['roof_type'] = Variable<String>(roofType);
    map['exterior_color'] = Variable<String>(exteriorColor);
    return map;
  }

  ProjectsCompanion toCompanion(bool nullToAbsent) {
    return ProjectsCompanion(
      id: Value(id),
      name: Value(name),
      description: Value(description),
      projectType: Value(projectType),
      province: Value(province),
      city: Value(city),
      landAreaM2: Value(landAreaM2),
      constructionAreaM2: Value(constructionAreaM2),
      floors: Value(floors),
      availableBudgetCents: Value(availableBudgetCents),
      status: Value(status),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      indirectCostCents: Value(indirectCostCents),
      contingencyRate: Value(contingencyRate),
      taxRate: Value(taxRate),
      architecturalStyle: Value(architecturalStyle),
      finishLevel: Value(finishLevel),
      facadeMaterial: Value(facadeMaterial),
      roofType: Value(roofType),
      exteriorColor: Value(exteriorColor),
    );
  }

  factory Project.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Project(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String>(json['description']),
      projectType: serializer.fromJson<String>(json['projectType']),
      province: serializer.fromJson<String>(json['province']),
      city: serializer.fromJson<String>(json['city']),
      landAreaM2: serializer.fromJson<double>(json['landAreaM2']),
      constructionAreaM2: serializer.fromJson<double>(
        json['constructionAreaM2'],
      ),
      floors: serializer.fromJson<int>(json['floors']),
      availableBudgetCents: serializer.fromJson<int>(
        json['availableBudgetCents'],
      ),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      indirectCostCents: serializer.fromJson<int>(json['indirectCostCents']),
      contingencyRate: serializer.fromJson<double>(json['contingencyRate']),
      taxRate: serializer.fromJson<double>(json['taxRate']),
      architecturalStyle: serializer.fromJson<String>(
        json['architecturalStyle'],
      ),
      finishLevel: serializer.fromJson<String>(json['finishLevel']),
      facadeMaterial: serializer.fromJson<String>(json['facadeMaterial']),
      roofType: serializer.fromJson<String>(json['roofType']),
      exteriorColor: serializer.fromJson<String>(json['exteriorColor']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String>(description),
      'projectType': serializer.toJson<String>(projectType),
      'province': serializer.toJson<String>(province),
      'city': serializer.toJson<String>(city),
      'landAreaM2': serializer.toJson<double>(landAreaM2),
      'constructionAreaM2': serializer.toJson<double>(constructionAreaM2),
      'floors': serializer.toJson<int>(floors),
      'availableBudgetCents': serializer.toJson<int>(availableBudgetCents),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'indirectCostCents': serializer.toJson<int>(indirectCostCents),
      'contingencyRate': serializer.toJson<double>(contingencyRate),
      'taxRate': serializer.toJson<double>(taxRate),
      'architecturalStyle': serializer.toJson<String>(architecturalStyle),
      'finishLevel': serializer.toJson<String>(finishLevel),
      'facadeMaterial': serializer.toJson<String>(facadeMaterial),
      'roofType': serializer.toJson<String>(roofType),
      'exteriorColor': serializer.toJson<String>(exteriorColor),
    };
  }

  Project copyWith({
    String? id,
    String? name,
    String? description,
    String? projectType,
    String? province,
    String? city,
    double? landAreaM2,
    double? constructionAreaM2,
    int? floors,
    int? availableBudgetCents,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    int? indirectCostCents,
    double? contingencyRate,
    double? taxRate,
    String? architecturalStyle,
    String? finishLevel,
    String? facadeMaterial,
    String? roofType,
    String? exteriorColor,
  }) => Project(
    id: id ?? this.id,
    name: name ?? this.name,
    description: description ?? this.description,
    projectType: projectType ?? this.projectType,
    province: province ?? this.province,
    city: city ?? this.city,
    landAreaM2: landAreaM2 ?? this.landAreaM2,
    constructionAreaM2: constructionAreaM2 ?? this.constructionAreaM2,
    floors: floors ?? this.floors,
    availableBudgetCents: availableBudgetCents ?? this.availableBudgetCents,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    indirectCostCents: indirectCostCents ?? this.indirectCostCents,
    contingencyRate: contingencyRate ?? this.contingencyRate,
    taxRate: taxRate ?? this.taxRate,
    architecturalStyle: architecturalStyle ?? this.architecturalStyle,
    finishLevel: finishLevel ?? this.finishLevel,
    facadeMaterial: facadeMaterial ?? this.facadeMaterial,
    roofType: roofType ?? this.roofType,
    exteriorColor: exteriorColor ?? this.exteriorColor,
  );
  Project copyWithCompanion(ProjectsCompanion data) {
    return Project(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      description: data.description.present
          ? data.description.value
          : this.description,
      projectType: data.projectType.present
          ? data.projectType.value
          : this.projectType,
      province: data.province.present ? data.province.value : this.province,
      city: data.city.present ? data.city.value : this.city,
      landAreaM2: data.landAreaM2.present
          ? data.landAreaM2.value
          : this.landAreaM2,
      constructionAreaM2: data.constructionAreaM2.present
          ? data.constructionAreaM2.value
          : this.constructionAreaM2,
      floors: data.floors.present ? data.floors.value : this.floors,
      availableBudgetCents: data.availableBudgetCents.present
          ? data.availableBudgetCents.value
          : this.availableBudgetCents,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      indirectCostCents: data.indirectCostCents.present
          ? data.indirectCostCents.value
          : this.indirectCostCents,
      contingencyRate: data.contingencyRate.present
          ? data.contingencyRate.value
          : this.contingencyRate,
      taxRate: data.taxRate.present ? data.taxRate.value : this.taxRate,
      architecturalStyle: data.architecturalStyle.present
          ? data.architecturalStyle.value
          : this.architecturalStyle,
      finishLevel: data.finishLevel.present
          ? data.finishLevel.value
          : this.finishLevel,
      facadeMaterial: data.facadeMaterial.present
          ? data.facadeMaterial.value
          : this.facadeMaterial,
      roofType: data.roofType.present ? data.roofType.value : this.roofType,
      exteriorColor: data.exteriorColor.present
          ? data.exteriorColor.value
          : this.exteriorColor,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Project(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('projectType: $projectType, ')
          ..write('province: $province, ')
          ..write('city: $city, ')
          ..write('landAreaM2: $landAreaM2, ')
          ..write('constructionAreaM2: $constructionAreaM2, ')
          ..write('floors: $floors, ')
          ..write('availableBudgetCents: $availableBudgetCents, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('indirectCostCents: $indirectCostCents, ')
          ..write('contingencyRate: $contingencyRate, ')
          ..write('taxRate: $taxRate, ')
          ..write('architecturalStyle: $architecturalStyle, ')
          ..write('finishLevel: $finishLevel, ')
          ..write('facadeMaterial: $facadeMaterial, ')
          ..write('roofType: $roofType, ')
          ..write('exteriorColor: $exteriorColor')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    name,
    description,
    projectType,
    province,
    city,
    landAreaM2,
    constructionAreaM2,
    floors,
    availableBudgetCents,
    status,
    createdAt,
    updatedAt,
    deletedAt,
    indirectCostCents,
    contingencyRate,
    taxRate,
    architecturalStyle,
    finishLevel,
    facadeMaterial,
    roofType,
    exteriorColor,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Project &&
          other.id == this.id &&
          other.name == this.name &&
          other.description == this.description &&
          other.projectType == this.projectType &&
          other.province == this.province &&
          other.city == this.city &&
          other.landAreaM2 == this.landAreaM2 &&
          other.constructionAreaM2 == this.constructionAreaM2 &&
          other.floors == this.floors &&
          other.availableBudgetCents == this.availableBudgetCents &&
          other.status == this.status &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.indirectCostCents == this.indirectCostCents &&
          other.contingencyRate == this.contingencyRate &&
          other.taxRate == this.taxRate &&
          other.architecturalStyle == this.architecturalStyle &&
          other.finishLevel == this.finishLevel &&
          other.facadeMaterial == this.facadeMaterial &&
          other.roofType == this.roofType &&
          other.exteriorColor == this.exteriorColor);
}

class ProjectsCompanion extends UpdateCompanion<Project> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> description;
  final Value<String> projectType;
  final Value<String> province;
  final Value<String> city;
  final Value<double> landAreaM2;
  final Value<double> constructionAreaM2;
  final Value<int> floors;
  final Value<int> availableBudgetCents;
  final Value<String> status;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> indirectCostCents;
  final Value<double> contingencyRate;
  final Value<double> taxRate;
  final Value<String> architecturalStyle;
  final Value<String> finishLevel;
  final Value<String> facadeMaterial;
  final Value<String> roofType;
  final Value<String> exteriorColor;
  final Value<int> rowid;
  const ProjectsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.projectType = const Value.absent(),
    this.province = const Value.absent(),
    this.city = const Value.absent(),
    this.landAreaM2 = const Value.absent(),
    this.constructionAreaM2 = const Value.absent(),
    this.floors = const Value.absent(),
    this.availableBudgetCents = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.indirectCostCents = const Value.absent(),
    this.contingencyRate = const Value.absent(),
    this.taxRate = const Value.absent(),
    this.architecturalStyle = const Value.absent(),
    this.finishLevel = const Value.absent(),
    this.facadeMaterial = const Value.absent(),
    this.roofType = const Value.absent(),
    this.exteriorColor = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProjectsCompanion.insert({
    required String id,
    required String name,
    this.description = const Value.absent(),
    required String projectType,
    this.province = const Value.absent(),
    this.city = const Value.absent(),
    this.landAreaM2 = const Value.absent(),
    this.constructionAreaM2 = const Value.absent(),
    this.floors = const Value.absent(),
    this.availableBudgetCents = const Value.absent(),
    this.status = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.indirectCostCents = const Value.absent(),
    this.contingencyRate = const Value.absent(),
    this.taxRate = const Value.absent(),
    this.architecturalStyle = const Value.absent(),
    this.finishLevel = const Value.absent(),
    this.facadeMaterial = const Value.absent(),
    this.roofType = const Value.absent(),
    this.exteriorColor = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       projectType = Value(projectType),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Project> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? projectType,
    Expression<String>? province,
    Expression<String>? city,
    Expression<double>? landAreaM2,
    Expression<double>? constructionAreaM2,
    Expression<int>? floors,
    Expression<int>? availableBudgetCents,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? indirectCostCents,
    Expression<double>? contingencyRate,
    Expression<double>? taxRate,
    Expression<String>? architecturalStyle,
    Expression<String>? finishLevel,
    Expression<String>? facadeMaterial,
    Expression<String>? roofType,
    Expression<String>? exteriorColor,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (projectType != null) 'project_type': projectType,
      if (province != null) 'province': province,
      if (city != null) 'city': city,
      if (landAreaM2 != null) 'land_area_m2': landAreaM2,
      if (constructionAreaM2 != null)
        'construction_area_m2': constructionAreaM2,
      if (floors != null) 'floors': floors,
      if (availableBudgetCents != null)
        'available_budget_cents': availableBudgetCents,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (indirectCostCents != null) 'indirect_cost_cents': indirectCostCents,
      if (contingencyRate != null) 'contingency_rate': contingencyRate,
      if (taxRate != null) 'tax_rate': taxRate,
      if (architecturalStyle != null) 'architectural_style': architecturalStyle,
      if (finishLevel != null) 'finish_level': finishLevel,
      if (facadeMaterial != null) 'facade_material': facadeMaterial,
      if (roofType != null) 'roof_type': roofType,
      if (exteriorColor != null) 'exterior_color': exteriorColor,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProjectsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? description,
    Value<String>? projectType,
    Value<String>? province,
    Value<String>? city,
    Value<double>? landAreaM2,
    Value<double>? constructionAreaM2,
    Value<int>? floors,
    Value<int>? availableBudgetCents,
    Value<String>? status,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? indirectCostCents,
    Value<double>? contingencyRate,
    Value<double>? taxRate,
    Value<String>? architecturalStyle,
    Value<String>? finishLevel,
    Value<String>? facadeMaterial,
    Value<String>? roofType,
    Value<String>? exteriorColor,
    Value<int>? rowid,
  }) {
    return ProjectsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      projectType: projectType ?? this.projectType,
      province: province ?? this.province,
      city: city ?? this.city,
      landAreaM2: landAreaM2 ?? this.landAreaM2,
      constructionAreaM2: constructionAreaM2 ?? this.constructionAreaM2,
      floors: floors ?? this.floors,
      availableBudgetCents: availableBudgetCents ?? this.availableBudgetCents,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      indirectCostCents: indirectCostCents ?? this.indirectCostCents,
      contingencyRate: contingencyRate ?? this.contingencyRate,
      taxRate: taxRate ?? this.taxRate,
      architecturalStyle: architecturalStyle ?? this.architecturalStyle,
      finishLevel: finishLevel ?? this.finishLevel,
      facadeMaterial: facadeMaterial ?? this.facadeMaterial,
      roofType: roofType ?? this.roofType,
      exteriorColor: exteriorColor ?? this.exteriorColor,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (projectType.present) {
      map['project_type'] = Variable<String>(projectType.value);
    }
    if (province.present) {
      map['province'] = Variable<String>(province.value);
    }
    if (city.present) {
      map['city'] = Variable<String>(city.value);
    }
    if (landAreaM2.present) {
      map['land_area_m2'] = Variable<double>(landAreaM2.value);
    }
    if (constructionAreaM2.present) {
      map['construction_area_m2'] = Variable<double>(constructionAreaM2.value);
    }
    if (floors.present) {
      map['floors'] = Variable<int>(floors.value);
    }
    if (availableBudgetCents.present) {
      map['available_budget_cents'] = Variable<int>(availableBudgetCents.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (indirectCostCents.present) {
      map['indirect_cost_cents'] = Variable<int>(indirectCostCents.value);
    }
    if (contingencyRate.present) {
      map['contingency_rate'] = Variable<double>(contingencyRate.value);
    }
    if (taxRate.present) {
      map['tax_rate'] = Variable<double>(taxRate.value);
    }
    if (architecturalStyle.present) {
      map['architectural_style'] = Variable<String>(architecturalStyle.value);
    }
    if (finishLevel.present) {
      map['finish_level'] = Variable<String>(finishLevel.value);
    }
    if (facadeMaterial.present) {
      map['facade_material'] = Variable<String>(facadeMaterial.value);
    }
    if (roofType.present) {
      map['roof_type'] = Variable<String>(roofType.value);
    }
    if (exteriorColor.present) {
      map['exterior_color'] = Variable<String>(exteriorColor.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProjectsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('projectType: $projectType, ')
          ..write('province: $province, ')
          ..write('city: $city, ')
          ..write('landAreaM2: $landAreaM2, ')
          ..write('constructionAreaM2: $constructionAreaM2, ')
          ..write('floors: $floors, ')
          ..write('availableBudgetCents: $availableBudgetCents, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('indirectCostCents: $indirectCostCents, ')
          ..write('contingencyRate: $contingencyRate, ')
          ..write('taxRate: $taxRate, ')
          ..write('architecturalStyle: $architecturalStyle, ')
          ..write('finishLevel: $finishLevel, ')
          ..write('facadeMaterial: $facadeMaterial, ')
          ..write('roofType: $roofType, ')
          ..write('exteriorColor: $exteriorColor, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BudgetItemsTable extends BudgetItems
    with TableInfo<$BudgetItemsTable, BudgetItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BudgetItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _projectIdMeta = const VerificationMeta(
    'projectId',
  );
  @override
  late final GeneratedColumn<String> projectId = GeneratedColumn<String>(
    'project_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES projects (id)',
    ),
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemTypeMeta = const VerificationMeta(
    'itemType',
  );
  @override
  late final GeneratedColumn<String> itemType = GeneratedColumn<String>(
    'item_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    additionalChecks: GeneratedColumn.checkTextLength(
      minTextLength: 1,
      maxTextLength: 160,
    ),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<double> quantity = GeneratedColumn<double>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitMeta = const VerificationMeta('unit');
  @override
  late final GeneratedColumn<String> unit = GeneratedColumn<String>(
    'unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('u'),
  );
  static const VerificationMeta _unitPriceCentsMeta = const VerificationMeta(
    'unitPriceCents',
  );
  @override
  late final GeneratedColumn<int> unitPriceCents = GeneratedColumn<int>(
    'unit_price_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _priceSourceMeta = const VerificationMeta(
    'priceSource',
  );
  @override
  late final GeneratedColumn<String> priceSource = GeneratedColumn<String>(
    'price_source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _isDemoPriceMeta = const VerificationMeta(
    'isDemoPrice',
  );
  @override
  late final GeneratedColumn<bool> isDemoPrice = GeneratedColumn<bool>(
    'is_demo_price',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_demo_price" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    projectId,
    category,
    itemType,
    description,
    quantity,
    unit,
    unitPriceCents,
    priceSource,
    isDemoPrice,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'budget_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<BudgetItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('project_id')) {
      context.handle(
        _projectIdMeta,
        projectId.isAcceptableOrUnknown(data['project_id']!, _projectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_projectIdMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('item_type')) {
      context.handle(
        _itemTypeMeta,
        itemType.isAcceptableOrUnknown(data['item_type']!, _itemTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_itemTypeMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('unit')) {
      context.handle(
        _unitMeta,
        unit.isAcceptableOrUnknown(data['unit']!, _unitMeta),
      );
    }
    if (data.containsKey('unit_price_cents')) {
      context.handle(
        _unitPriceCentsMeta,
        unitPriceCents.isAcceptableOrUnknown(
          data['unit_price_cents']!,
          _unitPriceCentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_unitPriceCentsMeta);
    }
    if (data.containsKey('price_source')) {
      context.handle(
        _priceSourceMeta,
        priceSource.isAcceptableOrUnknown(
          data['price_source']!,
          _priceSourceMeta,
        ),
      );
    }
    if (data.containsKey('is_demo_price')) {
      context.handle(
        _isDemoPriceMeta,
        isDemoPrice.isAcceptableOrUnknown(
          data['is_demo_price']!,
          _isDemoPriceMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BudgetItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BudgetItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      projectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_id'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      itemType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}item_type'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}quantity'],
      )!,
      unit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}unit'],
      )!,
      unitPriceCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unit_price_cents'],
      )!,
      priceSource: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}price_source'],
      )!,
      isDemoPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_demo_price'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $BudgetItemsTable createAlias(String alias) {
    return $BudgetItemsTable(attachedDatabase, alias);
  }
}

class BudgetItem extends DataClass implements Insertable<BudgetItem> {
  final String id;
  final String projectId;
  final String category;
  final String itemType;
  final String description;
  final double quantity;
  final String unit;
  final int unitPriceCents;
  final String priceSource;
  final bool isDemoPrice;
  final DateTime createdAt;
  final DateTime updatedAt;
  const BudgetItem({
    required this.id,
    required this.projectId,
    required this.category,
    required this.itemType,
    required this.description,
    required this.quantity,
    required this.unit,
    required this.unitPriceCents,
    required this.priceSource,
    required this.isDemoPrice,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['project_id'] = Variable<String>(projectId);
    map['category'] = Variable<String>(category);
    map['item_type'] = Variable<String>(itemType);
    map['description'] = Variable<String>(description);
    map['quantity'] = Variable<double>(quantity);
    map['unit'] = Variable<String>(unit);
    map['unit_price_cents'] = Variable<int>(unitPriceCents);
    map['price_source'] = Variable<String>(priceSource);
    map['is_demo_price'] = Variable<bool>(isDemoPrice);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  BudgetItemsCompanion toCompanion(bool nullToAbsent) {
    return BudgetItemsCompanion(
      id: Value(id),
      projectId: Value(projectId),
      category: Value(category),
      itemType: Value(itemType),
      description: Value(description),
      quantity: Value(quantity),
      unit: Value(unit),
      unitPriceCents: Value(unitPriceCents),
      priceSource: Value(priceSource),
      isDemoPrice: Value(isDemoPrice),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory BudgetItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BudgetItem(
      id: serializer.fromJson<String>(json['id']),
      projectId: serializer.fromJson<String>(json['projectId']),
      category: serializer.fromJson<String>(json['category']),
      itemType: serializer.fromJson<String>(json['itemType']),
      description: serializer.fromJson<String>(json['description']),
      quantity: serializer.fromJson<double>(json['quantity']),
      unit: serializer.fromJson<String>(json['unit']),
      unitPriceCents: serializer.fromJson<int>(json['unitPriceCents']),
      priceSource: serializer.fromJson<String>(json['priceSource']),
      isDemoPrice: serializer.fromJson<bool>(json['isDemoPrice']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'projectId': serializer.toJson<String>(projectId),
      'category': serializer.toJson<String>(category),
      'itemType': serializer.toJson<String>(itemType),
      'description': serializer.toJson<String>(description),
      'quantity': serializer.toJson<double>(quantity),
      'unit': serializer.toJson<String>(unit),
      'unitPriceCents': serializer.toJson<int>(unitPriceCents),
      'priceSource': serializer.toJson<String>(priceSource),
      'isDemoPrice': serializer.toJson<bool>(isDemoPrice),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  BudgetItem copyWith({
    String? id,
    String? projectId,
    String? category,
    String? itemType,
    String? description,
    double? quantity,
    String? unit,
    int? unitPriceCents,
    String? priceSource,
    bool? isDemoPrice,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => BudgetItem(
    id: id ?? this.id,
    projectId: projectId ?? this.projectId,
    category: category ?? this.category,
    itemType: itemType ?? this.itemType,
    description: description ?? this.description,
    quantity: quantity ?? this.quantity,
    unit: unit ?? this.unit,
    unitPriceCents: unitPriceCents ?? this.unitPriceCents,
    priceSource: priceSource ?? this.priceSource,
    isDemoPrice: isDemoPrice ?? this.isDemoPrice,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  BudgetItem copyWithCompanion(BudgetItemsCompanion data) {
    return BudgetItem(
      id: data.id.present ? data.id.value : this.id,
      projectId: data.projectId.present ? data.projectId.value : this.projectId,
      category: data.category.present ? data.category.value : this.category,
      itemType: data.itemType.present ? data.itemType.value : this.itemType,
      description: data.description.present
          ? data.description.value
          : this.description,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      unit: data.unit.present ? data.unit.value : this.unit,
      unitPriceCents: data.unitPriceCents.present
          ? data.unitPriceCents.value
          : this.unitPriceCents,
      priceSource: data.priceSource.present
          ? data.priceSource.value
          : this.priceSource,
      isDemoPrice: data.isDemoPrice.present
          ? data.isDemoPrice.value
          : this.isDemoPrice,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BudgetItem(')
          ..write('id: $id, ')
          ..write('projectId: $projectId, ')
          ..write('category: $category, ')
          ..write('itemType: $itemType, ')
          ..write('description: $description, ')
          ..write('quantity: $quantity, ')
          ..write('unit: $unit, ')
          ..write('unitPriceCents: $unitPriceCents, ')
          ..write('priceSource: $priceSource, ')
          ..write('isDemoPrice: $isDemoPrice, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    projectId,
    category,
    itemType,
    description,
    quantity,
    unit,
    unitPriceCents,
    priceSource,
    isDemoPrice,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BudgetItem &&
          other.id == this.id &&
          other.projectId == this.projectId &&
          other.category == this.category &&
          other.itemType == this.itemType &&
          other.description == this.description &&
          other.quantity == this.quantity &&
          other.unit == this.unit &&
          other.unitPriceCents == this.unitPriceCents &&
          other.priceSource == this.priceSource &&
          other.isDemoPrice == this.isDemoPrice &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class BudgetItemsCompanion extends UpdateCompanion<BudgetItem> {
  final Value<String> id;
  final Value<String> projectId;
  final Value<String> category;
  final Value<String> itemType;
  final Value<String> description;
  final Value<double> quantity;
  final Value<String> unit;
  final Value<int> unitPriceCents;
  final Value<String> priceSource;
  final Value<bool> isDemoPrice;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const BudgetItemsCompanion({
    this.id = const Value.absent(),
    this.projectId = const Value.absent(),
    this.category = const Value.absent(),
    this.itemType = const Value.absent(),
    this.description = const Value.absent(),
    this.quantity = const Value.absent(),
    this.unit = const Value.absent(),
    this.unitPriceCents = const Value.absent(),
    this.priceSource = const Value.absent(),
    this.isDemoPrice = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BudgetItemsCompanion.insert({
    required String id,
    required String projectId,
    required String category,
    required String itemType,
    required String description,
    required double quantity,
    this.unit = const Value.absent(),
    required int unitPriceCents,
    this.priceSource = const Value.absent(),
    this.isDemoPrice = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       projectId = Value(projectId),
       category = Value(category),
       itemType = Value(itemType),
       description = Value(description),
       quantity = Value(quantity),
       unitPriceCents = Value(unitPriceCents),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<BudgetItem> custom({
    Expression<String>? id,
    Expression<String>? projectId,
    Expression<String>? category,
    Expression<String>? itemType,
    Expression<String>? description,
    Expression<double>? quantity,
    Expression<String>? unit,
    Expression<int>? unitPriceCents,
    Expression<String>? priceSource,
    Expression<bool>? isDemoPrice,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (projectId != null) 'project_id': projectId,
      if (category != null) 'category': category,
      if (itemType != null) 'item_type': itemType,
      if (description != null) 'description': description,
      if (quantity != null) 'quantity': quantity,
      if (unit != null) 'unit': unit,
      if (unitPriceCents != null) 'unit_price_cents': unitPriceCents,
      if (priceSource != null) 'price_source': priceSource,
      if (isDemoPrice != null) 'is_demo_price': isDemoPrice,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BudgetItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? projectId,
    Value<String>? category,
    Value<String>? itemType,
    Value<String>? description,
    Value<double>? quantity,
    Value<String>? unit,
    Value<int>? unitPriceCents,
    Value<String>? priceSource,
    Value<bool>? isDemoPrice,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return BudgetItemsCompanion(
      id: id ?? this.id,
      projectId: projectId ?? this.projectId,
      category: category ?? this.category,
      itemType: itemType ?? this.itemType,
      description: description ?? this.description,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      unitPriceCents: unitPriceCents ?? this.unitPriceCents,
      priceSource: priceSource ?? this.priceSource,
      isDemoPrice: isDemoPrice ?? this.isDemoPrice,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (projectId.present) {
      map['project_id'] = Variable<String>(projectId.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (itemType.present) {
      map['item_type'] = Variable<String>(itemType.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<double>(quantity.value);
    }
    if (unit.present) {
      map['unit'] = Variable<String>(unit.value);
    }
    if (unitPriceCents.present) {
      map['unit_price_cents'] = Variable<int>(unitPriceCents.value);
    }
    if (priceSource.present) {
      map['price_source'] = Variable<String>(priceSource.value);
    }
    if (isDemoPrice.present) {
      map['is_demo_price'] = Variable<bool>(isDemoPrice.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BudgetItemsCompanion(')
          ..write('id: $id, ')
          ..write('projectId: $projectId, ')
          ..write('category: $category, ')
          ..write('itemType: $itemType, ')
          ..write('description: $description, ')
          ..write('quantity: $quantity, ')
          ..write('unit: $unit, ')
          ..write('unitPriceCents: $unitPriceCents, ')
          ..write('priceSource: $priceSource, ')
          ..write('isDemoPrice: $isDemoPrice, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProjectSpacesTable extends ProjectSpaces
    with TableInfo<$ProjectSpacesTable, ProjectSpace> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProjectSpacesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _projectIdMeta = const VerificationMeta(
    'projectId',
  );
  @override
  late final GeneratedColumn<String> projectId = GeneratedColumn<String>(
    'project_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES projects (id)',
    ),
  );
  static const VerificationMeta _spaceTypeMeta = const VerificationMeta(
    'spaceType',
  );
  @override
  late final GeneratedColumn<String> spaceType = GeneratedColumn<String>(
    'space_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [projectId, spaceType, quantity];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'project_spaces';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProjectSpace> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('project_id')) {
      context.handle(
        _projectIdMeta,
        projectId.isAcceptableOrUnknown(data['project_id']!, _projectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_projectIdMeta);
    }
    if (data.containsKey('space_type')) {
      context.handle(
        _spaceTypeMeta,
        spaceType.isAcceptableOrUnknown(data['space_type']!, _spaceTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_spaceTypeMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {projectId, spaceType};
  @override
  ProjectSpace map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProjectSpace(
      projectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_id'],
      )!,
      spaceType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}space_type'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
    );
  }

  @override
  $ProjectSpacesTable createAlias(String alias) {
    return $ProjectSpacesTable(attachedDatabase, alias);
  }
}

class ProjectSpace extends DataClass implements Insertable<ProjectSpace> {
  final String projectId;
  final String spaceType;
  final int quantity;
  const ProjectSpace({
    required this.projectId,
    required this.spaceType,
    required this.quantity,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['project_id'] = Variable<String>(projectId);
    map['space_type'] = Variable<String>(spaceType);
    map['quantity'] = Variable<int>(quantity);
    return map;
  }

  ProjectSpacesCompanion toCompanion(bool nullToAbsent) {
    return ProjectSpacesCompanion(
      projectId: Value(projectId),
      spaceType: Value(spaceType),
      quantity: Value(quantity),
    );
  }

  factory ProjectSpace.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProjectSpace(
      projectId: serializer.fromJson<String>(json['projectId']),
      spaceType: serializer.fromJson<String>(json['spaceType']),
      quantity: serializer.fromJson<int>(json['quantity']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'projectId': serializer.toJson<String>(projectId),
      'spaceType': serializer.toJson<String>(spaceType),
      'quantity': serializer.toJson<int>(quantity),
    };
  }

  ProjectSpace copyWith({
    String? projectId,
    String? spaceType,
    int? quantity,
  }) => ProjectSpace(
    projectId: projectId ?? this.projectId,
    spaceType: spaceType ?? this.spaceType,
    quantity: quantity ?? this.quantity,
  );
  ProjectSpace copyWithCompanion(ProjectSpacesCompanion data) {
    return ProjectSpace(
      projectId: data.projectId.present ? data.projectId.value : this.projectId,
      spaceType: data.spaceType.present ? data.spaceType.value : this.spaceType,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProjectSpace(')
          ..write('projectId: $projectId, ')
          ..write('spaceType: $spaceType, ')
          ..write('quantity: $quantity')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(projectId, spaceType, quantity);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProjectSpace &&
          other.projectId == this.projectId &&
          other.spaceType == this.spaceType &&
          other.quantity == this.quantity);
}

class ProjectSpacesCompanion extends UpdateCompanion<ProjectSpace> {
  final Value<String> projectId;
  final Value<String> spaceType;
  final Value<int> quantity;
  final Value<int> rowid;
  const ProjectSpacesCompanion({
    this.projectId = const Value.absent(),
    this.spaceType = const Value.absent(),
    this.quantity = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProjectSpacesCompanion.insert({
    required String projectId,
    required String spaceType,
    required int quantity,
    this.rowid = const Value.absent(),
  }) : projectId = Value(projectId),
       spaceType = Value(spaceType),
       quantity = Value(quantity);
  static Insertable<ProjectSpace> custom({
    Expression<String>? projectId,
    Expression<String>? spaceType,
    Expression<int>? quantity,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (projectId != null) 'project_id': projectId,
      if (spaceType != null) 'space_type': spaceType,
      if (quantity != null) 'quantity': quantity,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProjectSpacesCompanion copyWith({
    Value<String>? projectId,
    Value<String>? spaceType,
    Value<int>? quantity,
    Value<int>? rowid,
  }) {
    return ProjectSpacesCompanion(
      projectId: projectId ?? this.projectId,
      spaceType: spaceType ?? this.spaceType,
      quantity: quantity ?? this.quantity,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (projectId.present) {
      map['project_id'] = Variable<String>(projectId.value);
    }
    if (spaceType.present) {
      map['space_type'] = Variable<String>(spaceType.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProjectSpacesCompanion(')
          ..write('projectId: $projectId, ')
          ..write('spaceType: $spaceType, ')
          ..write('quantity: $quantity, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProjectImagesTable extends ProjectImages
    with TableInfo<$ProjectImagesTable, ProjectImage> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProjectImagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _projectIdMeta = const VerificationMeta(
    'projectId',
  );
  @override
  late final GeneratedColumn<String> projectId = GeneratedColumn<String>(
    'project_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES projects (id)',
    ),
  );
  static const VerificationMeta _fileNameMeta = const VerificationMeta(
    'fileName',
  );
  @override
  late final GeneratedColumn<String> fileName = GeneratedColumn<String>(
    'file_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _captionMeta = const VerificationMeta(
    'caption',
  );
  @override
  late final GeneratedColumn<String> caption = GeneratedColumn<String>(
    'caption',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _sizeBytesMeta = const VerificationMeta(
    'sizeBytes',
  );
  @override
  late final GeneratedColumn<int> sizeBytes = GeneratedColumn<int>(
    'size_bytes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    projectId,
    fileName,
    caption,
    sizeBytes,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'project_images';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProjectImage> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('project_id')) {
      context.handle(
        _projectIdMeta,
        projectId.isAcceptableOrUnknown(data['project_id']!, _projectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_projectIdMeta);
    }
    if (data.containsKey('file_name')) {
      context.handle(
        _fileNameMeta,
        fileName.isAcceptableOrUnknown(data['file_name']!, _fileNameMeta),
      );
    } else if (isInserting) {
      context.missing(_fileNameMeta);
    }
    if (data.containsKey('caption')) {
      context.handle(
        _captionMeta,
        caption.isAcceptableOrUnknown(data['caption']!, _captionMeta),
      );
    }
    if (data.containsKey('size_bytes')) {
      context.handle(
        _sizeBytesMeta,
        sizeBytes.isAcceptableOrUnknown(data['size_bytes']!, _sizeBytesMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProjectImage map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProjectImage(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      projectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_id'],
      )!,
      fileName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}file_name'],
      )!,
      caption: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}caption'],
      )!,
      sizeBytes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}size_bytes'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ProjectImagesTable createAlias(String alias) {
    return $ProjectImagesTable(attachedDatabase, alias);
  }
}

class ProjectImage extends DataClass implements Insertable<ProjectImage> {
  final String id;
  final String projectId;
  final String fileName;
  final String caption;
  final int sizeBytes;
  final DateTime createdAt;
  const ProjectImage({
    required this.id,
    required this.projectId,
    required this.fileName,
    required this.caption,
    required this.sizeBytes,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['project_id'] = Variable<String>(projectId);
    map['file_name'] = Variable<String>(fileName);
    map['caption'] = Variable<String>(caption);
    map['size_bytes'] = Variable<int>(sizeBytes);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ProjectImagesCompanion toCompanion(bool nullToAbsent) {
    return ProjectImagesCompanion(
      id: Value(id),
      projectId: Value(projectId),
      fileName: Value(fileName),
      caption: Value(caption),
      sizeBytes: Value(sizeBytes),
      createdAt: Value(createdAt),
    );
  }

  factory ProjectImage.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProjectImage(
      id: serializer.fromJson<String>(json['id']),
      projectId: serializer.fromJson<String>(json['projectId']),
      fileName: serializer.fromJson<String>(json['fileName']),
      caption: serializer.fromJson<String>(json['caption']),
      sizeBytes: serializer.fromJson<int>(json['sizeBytes']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'projectId': serializer.toJson<String>(projectId),
      'fileName': serializer.toJson<String>(fileName),
      'caption': serializer.toJson<String>(caption),
      'sizeBytes': serializer.toJson<int>(sizeBytes),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ProjectImage copyWith({
    String? id,
    String? projectId,
    String? fileName,
    String? caption,
    int? sizeBytes,
    DateTime? createdAt,
  }) => ProjectImage(
    id: id ?? this.id,
    projectId: projectId ?? this.projectId,
    fileName: fileName ?? this.fileName,
    caption: caption ?? this.caption,
    sizeBytes: sizeBytes ?? this.sizeBytes,
    createdAt: createdAt ?? this.createdAt,
  );
  ProjectImage copyWithCompanion(ProjectImagesCompanion data) {
    return ProjectImage(
      id: data.id.present ? data.id.value : this.id,
      projectId: data.projectId.present ? data.projectId.value : this.projectId,
      fileName: data.fileName.present ? data.fileName.value : this.fileName,
      caption: data.caption.present ? data.caption.value : this.caption,
      sizeBytes: data.sizeBytes.present ? data.sizeBytes.value : this.sizeBytes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProjectImage(')
          ..write('id: $id, ')
          ..write('projectId: $projectId, ')
          ..write('fileName: $fileName, ')
          ..write('caption: $caption, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, projectId, fileName, caption, sizeBytes, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProjectImage &&
          other.id == this.id &&
          other.projectId == this.projectId &&
          other.fileName == this.fileName &&
          other.caption == this.caption &&
          other.sizeBytes == this.sizeBytes &&
          other.createdAt == this.createdAt);
}

class ProjectImagesCompanion extends UpdateCompanion<ProjectImage> {
  final Value<String> id;
  final Value<String> projectId;
  final Value<String> fileName;
  final Value<String> caption;
  final Value<int> sizeBytes;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const ProjectImagesCompanion({
    this.id = const Value.absent(),
    this.projectId = const Value.absent(),
    this.fileName = const Value.absent(),
    this.caption = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProjectImagesCompanion.insert({
    required String id,
    required String projectId,
    required String fileName,
    this.caption = const Value.absent(),
    this.sizeBytes = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       projectId = Value(projectId),
       fileName = Value(fileName),
       createdAt = Value(createdAt);
  static Insertable<ProjectImage> custom({
    Expression<String>? id,
    Expression<String>? projectId,
    Expression<String>? fileName,
    Expression<String>? caption,
    Expression<int>? sizeBytes,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (projectId != null) 'project_id': projectId,
      if (fileName != null) 'file_name': fileName,
      if (caption != null) 'caption': caption,
      if (sizeBytes != null) 'size_bytes': sizeBytes,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProjectImagesCompanion copyWith({
    Value<String>? id,
    Value<String>? projectId,
    Value<String>? fileName,
    Value<String>? caption,
    Value<int>? sizeBytes,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return ProjectImagesCompanion(
      id: id ?? this.id,
      projectId: projectId ?? this.projectId,
      fileName: fileName ?? this.fileName,
      caption: caption ?? this.caption,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (projectId.present) {
      map['project_id'] = Variable<String>(projectId.value);
    }
    if (fileName.present) {
      map['file_name'] = Variable<String>(fileName.value);
    }
    if (caption.present) {
      map['caption'] = Variable<String>(caption.value);
    }
    if (sizeBytes.present) {
      map['size_bytes'] = Variable<int>(sizeBytes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProjectImagesCompanion(')
          ..write('id: $id, ')
          ..write('projectId: $projectId, ')
          ..write('fileName: $fileName, ')
          ..write('caption: $caption, ')
          ..write('sizeBytes: $sizeBytes, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AiDesignsTable extends AiDesigns
    with TableInfo<$AiDesignsTable, AiDesign> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AiDesignsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _projectIdMeta = const VerificationMeta(
    'projectId',
  );
  @override
  late final GeneratedColumn<String> projectId = GeneratedColumn<String>(
    'project_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES projects (id)',
    ),
  );
  static const VerificationMeta _userDescriptionMeta = const VerificationMeta(
    'userDescription',
  );
  @override
  late final GeneratedColumn<String> userDescription = GeneratedColumn<String>(
    'user_description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _promptMeta = const VerificationMeta('prompt');
  @override
  late final GeneratedColumn<String> prompt = GeneratedColumn<String>(
    'prompt',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _summaryMeta = const VerificationMeta(
    'summary',
  );
  @override
  late final GeneratedColumn<String> summary = GeneratedColumn<String>(
    'summary',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _architecturalStyleMeta =
      const VerificationMeta('architecturalStyle');
  @override
  late final GeneratedColumn<String> architecturalStyle =
      GeneratedColumn<String>(
        'architectural_style',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant(''),
      );
  static const VerificationMeta _isDemoMeta = const VerificationMeta('isDemo');
  @override
  late final GeneratedColumn<bool> isDemo = GeneratedColumn<bool>(
    'is_demo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_demo" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _imageFileNameMeta = const VerificationMeta(
    'imageFileName',
  );
  @override
  late final GeneratedColumn<String> imageFileName = GeneratedColumn<String>(
    'image_file_name',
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
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    projectId,
    userDescription,
    prompt,
    summary,
    architecturalStyle,
    isDemo,
    imageFileName,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'ai_designs';
  @override
  VerificationContext validateIntegrity(
    Insertable<AiDesign> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('project_id')) {
      context.handle(
        _projectIdMeta,
        projectId.isAcceptableOrUnknown(data['project_id']!, _projectIdMeta),
      );
    } else if (isInserting) {
      context.missing(_projectIdMeta);
    }
    if (data.containsKey('user_description')) {
      context.handle(
        _userDescriptionMeta,
        userDescription.isAcceptableOrUnknown(
          data['user_description']!,
          _userDescriptionMeta,
        ),
      );
    }
    if (data.containsKey('prompt')) {
      context.handle(
        _promptMeta,
        prompt.isAcceptableOrUnknown(data['prompt']!, _promptMeta),
      );
    } else if (isInserting) {
      context.missing(_promptMeta);
    }
    if (data.containsKey('summary')) {
      context.handle(
        _summaryMeta,
        summary.isAcceptableOrUnknown(data['summary']!, _summaryMeta),
      );
    }
    if (data.containsKey('architectural_style')) {
      context.handle(
        _architecturalStyleMeta,
        architecturalStyle.isAcceptableOrUnknown(
          data['architectural_style']!,
          _architecturalStyleMeta,
        ),
      );
    }
    if (data.containsKey('is_demo')) {
      context.handle(
        _isDemoMeta,
        isDemo.isAcceptableOrUnknown(data['is_demo']!, _isDemoMeta),
      );
    }
    if (data.containsKey('image_file_name')) {
      context.handle(
        _imageFileNameMeta,
        imageFileName.isAcceptableOrUnknown(
          data['image_file_name']!,
          _imageFileNameMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AiDesign map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AiDesign(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      projectId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}project_id'],
      )!,
      userDescription: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_description'],
      )!,
      prompt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prompt'],
      )!,
      summary: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}summary'],
      )!,
      architecturalStyle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}architectural_style'],
      )!,
      isDemo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_demo'],
      )!,
      imageFileName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_file_name'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $AiDesignsTable createAlias(String alias) {
    return $AiDesignsTable(attachedDatabase, alias);
  }
}

class AiDesign extends DataClass implements Insertable<AiDesign> {
  final String id;
  final String projectId;
  final String userDescription;
  final String prompt;
  final String summary;
  final String architecturalStyle;
  final bool isDemo;

  /// Imagen guardada en el teléfono (solo propuestas reales de IA).
  final String? imageFileName;
  final DateTime createdAt;
  const AiDesign({
    required this.id,
    required this.projectId,
    required this.userDescription,
    required this.prompt,
    required this.summary,
    required this.architecturalStyle,
    required this.isDemo,
    this.imageFileName,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['project_id'] = Variable<String>(projectId);
    map['user_description'] = Variable<String>(userDescription);
    map['prompt'] = Variable<String>(prompt);
    map['summary'] = Variable<String>(summary);
    map['architectural_style'] = Variable<String>(architecturalStyle);
    map['is_demo'] = Variable<bool>(isDemo);
    if (!nullToAbsent || imageFileName != null) {
      map['image_file_name'] = Variable<String>(imageFileName);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  AiDesignsCompanion toCompanion(bool nullToAbsent) {
    return AiDesignsCompanion(
      id: Value(id),
      projectId: Value(projectId),
      userDescription: Value(userDescription),
      prompt: Value(prompt),
      summary: Value(summary),
      architecturalStyle: Value(architecturalStyle),
      isDemo: Value(isDemo),
      imageFileName: imageFileName == null && nullToAbsent
          ? const Value.absent()
          : Value(imageFileName),
      createdAt: Value(createdAt),
    );
  }

  factory AiDesign.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AiDesign(
      id: serializer.fromJson<String>(json['id']),
      projectId: serializer.fromJson<String>(json['projectId']),
      userDescription: serializer.fromJson<String>(json['userDescription']),
      prompt: serializer.fromJson<String>(json['prompt']),
      summary: serializer.fromJson<String>(json['summary']),
      architecturalStyle: serializer.fromJson<String>(
        json['architecturalStyle'],
      ),
      isDemo: serializer.fromJson<bool>(json['isDemo']),
      imageFileName: serializer.fromJson<String?>(json['imageFileName']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'projectId': serializer.toJson<String>(projectId),
      'userDescription': serializer.toJson<String>(userDescription),
      'prompt': serializer.toJson<String>(prompt),
      'summary': serializer.toJson<String>(summary),
      'architecturalStyle': serializer.toJson<String>(architecturalStyle),
      'isDemo': serializer.toJson<bool>(isDemo),
      'imageFileName': serializer.toJson<String?>(imageFileName),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  AiDesign copyWith({
    String? id,
    String? projectId,
    String? userDescription,
    String? prompt,
    String? summary,
    String? architecturalStyle,
    bool? isDemo,
    Value<String?> imageFileName = const Value.absent(),
    DateTime? createdAt,
  }) => AiDesign(
    id: id ?? this.id,
    projectId: projectId ?? this.projectId,
    userDescription: userDescription ?? this.userDescription,
    prompt: prompt ?? this.prompt,
    summary: summary ?? this.summary,
    architecturalStyle: architecturalStyle ?? this.architecturalStyle,
    isDemo: isDemo ?? this.isDemo,
    imageFileName: imageFileName.present
        ? imageFileName.value
        : this.imageFileName,
    createdAt: createdAt ?? this.createdAt,
  );
  AiDesign copyWithCompanion(AiDesignsCompanion data) {
    return AiDesign(
      id: data.id.present ? data.id.value : this.id,
      projectId: data.projectId.present ? data.projectId.value : this.projectId,
      userDescription: data.userDescription.present
          ? data.userDescription.value
          : this.userDescription,
      prompt: data.prompt.present ? data.prompt.value : this.prompt,
      summary: data.summary.present ? data.summary.value : this.summary,
      architecturalStyle: data.architecturalStyle.present
          ? data.architecturalStyle.value
          : this.architecturalStyle,
      isDemo: data.isDemo.present ? data.isDemo.value : this.isDemo,
      imageFileName: data.imageFileName.present
          ? data.imageFileName.value
          : this.imageFileName,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AiDesign(')
          ..write('id: $id, ')
          ..write('projectId: $projectId, ')
          ..write('userDescription: $userDescription, ')
          ..write('prompt: $prompt, ')
          ..write('summary: $summary, ')
          ..write('architecturalStyle: $architecturalStyle, ')
          ..write('isDemo: $isDemo, ')
          ..write('imageFileName: $imageFileName, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    projectId,
    userDescription,
    prompt,
    summary,
    architecturalStyle,
    isDemo,
    imageFileName,
    createdAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AiDesign &&
          other.id == this.id &&
          other.projectId == this.projectId &&
          other.userDescription == this.userDescription &&
          other.prompt == this.prompt &&
          other.summary == this.summary &&
          other.architecturalStyle == this.architecturalStyle &&
          other.isDemo == this.isDemo &&
          other.imageFileName == this.imageFileName &&
          other.createdAt == this.createdAt);
}

class AiDesignsCompanion extends UpdateCompanion<AiDesign> {
  final Value<String> id;
  final Value<String> projectId;
  final Value<String> userDescription;
  final Value<String> prompt;
  final Value<String> summary;
  final Value<String> architecturalStyle;
  final Value<bool> isDemo;
  final Value<String?> imageFileName;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const AiDesignsCompanion({
    this.id = const Value.absent(),
    this.projectId = const Value.absent(),
    this.userDescription = const Value.absent(),
    this.prompt = const Value.absent(),
    this.summary = const Value.absent(),
    this.architecturalStyle = const Value.absent(),
    this.isDemo = const Value.absent(),
    this.imageFileName = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AiDesignsCompanion.insert({
    required String id,
    required String projectId,
    this.userDescription = const Value.absent(),
    required String prompt,
    this.summary = const Value.absent(),
    this.architecturalStyle = const Value.absent(),
    this.isDemo = const Value.absent(),
    this.imageFileName = const Value.absent(),
    required DateTime createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       projectId = Value(projectId),
       prompt = Value(prompt),
       createdAt = Value(createdAt);
  static Insertable<AiDesign> custom({
    Expression<String>? id,
    Expression<String>? projectId,
    Expression<String>? userDescription,
    Expression<String>? prompt,
    Expression<String>? summary,
    Expression<String>? architecturalStyle,
    Expression<bool>? isDemo,
    Expression<String>? imageFileName,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (projectId != null) 'project_id': projectId,
      if (userDescription != null) 'user_description': userDescription,
      if (prompt != null) 'prompt': prompt,
      if (summary != null) 'summary': summary,
      if (architecturalStyle != null) 'architectural_style': architecturalStyle,
      if (isDemo != null) 'is_demo': isDemo,
      if (imageFileName != null) 'image_file_name': imageFileName,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AiDesignsCompanion copyWith({
    Value<String>? id,
    Value<String>? projectId,
    Value<String>? userDescription,
    Value<String>? prompt,
    Value<String>? summary,
    Value<String>? architecturalStyle,
    Value<bool>? isDemo,
    Value<String?>? imageFileName,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return AiDesignsCompanion(
      id: id ?? this.id,
      projectId: projectId ?? this.projectId,
      userDescription: userDescription ?? this.userDescription,
      prompt: prompt ?? this.prompt,
      summary: summary ?? this.summary,
      architecturalStyle: architecturalStyle ?? this.architecturalStyle,
      isDemo: isDemo ?? this.isDemo,
      imageFileName: imageFileName ?? this.imageFileName,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (projectId.present) {
      map['project_id'] = Variable<String>(projectId.value);
    }
    if (userDescription.present) {
      map['user_description'] = Variable<String>(userDescription.value);
    }
    if (prompt.present) {
      map['prompt'] = Variable<String>(prompt.value);
    }
    if (summary.present) {
      map['summary'] = Variable<String>(summary.value);
    }
    if (architecturalStyle.present) {
      map['architectural_style'] = Variable<String>(architecturalStyle.value);
    }
    if (isDemo.present) {
      map['is_demo'] = Variable<bool>(isDemo.value);
    }
    if (imageFileName.present) {
      map['image_file_name'] = Variable<String>(imageFileName.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AiDesignsCompanion(')
          ..write('id: $id, ')
          ..write('projectId: $projectId, ')
          ..write('userDescription: $userDescription, ')
          ..write('prompt: $prompt, ')
          ..write('summary: $summary, ')
          ..write('architecturalStyle: $architecturalStyle, ')
          ..write('isDemo: $isDemo, ')
          ..write('imageFileName: $imageFileName, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ProjectsTable projects = $ProjectsTable(this);
  late final $BudgetItemsTable budgetItems = $BudgetItemsTable(this);
  late final $ProjectSpacesTable projectSpaces = $ProjectSpacesTable(this);
  late final $ProjectImagesTable projectImages = $ProjectImagesTable(this);
  late final $AiDesignsTable aiDesigns = $AiDesignsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    projects,
    budgetItems,
    projectSpaces,
    projectImages,
    aiDesigns,
  ];
}

typedef $$ProjectsTableCreateCompanionBuilder = ProjectsCompanion Function({
  required String id,
  required String name,
  Value<String> description,
  required String projectType,
  Value<String> province,
  Value<String> city,
  Value<double> landAreaM2,
  Value<double> constructionAreaM2,
  Value<int> floors,
  Value<int> availableBudgetCents,
  Value<String> status,
  required DateTime createdAt,
  required DateTime updatedAt,
  Value<DateTime?> deletedAt,
  Value<int> indirectCostCents,
  Value<double> contingencyRate,
  Value<double> taxRate,
  Value<String> architecturalStyle,
  Value<String> finishLevel,
  Value<String> facadeMaterial,
  Value<String> roofType,
  Value<String> exteriorColor,
  Value<int> rowid,
});
typedef $$ProjectsTableUpdateCompanionBuilder = ProjectsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> description,
  Value<String> projectType,
  Value<String> province,
  Value<String> city,
  Value<double> landAreaM2,
  Value<double> constructionAreaM2,
  Value<int> floors,
  Value<int> availableBudgetCents,
  Value<String> status,
  Value<DateTime> createdAt,
  Value<DateTime> updatedAt,
  Value<DateTime?> deletedAt,
  Value<int> indirectCostCents,
  Value<double> contingencyRate,
  Value<double> taxRate,
  Value<String> architecturalStyle,
  Value<String> finishLevel,
  Value<String> facadeMaterial,
  Value<String> roofType,
  Value<String> exteriorColor,
  Value<int> rowid,
});

final class $$ProjectsTableReferences
    extends BaseReferences<_$AppDatabase, $ProjectsTable, Project> {
  $$ProjectsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$BudgetItemsTable, List<BudgetItem>>
  _budgetItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.budgetItems,
    aliasName: 'projects__id__budget_items__project_id',
  );

  $$BudgetItemsTableProcessedTableManager get budgetItemsRefs {
    final manager = $$BudgetItemsTableTableManager(
      $_db,
      $_db.budgetItems,
    ).filter((f) => f.projectId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_budgetItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ProjectSpacesTable, List<ProjectSpace>>
  _projectSpacesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.projectSpaces,
    aliasName: 'projects__id__project_spaces__project_id',
  );

  $$ProjectSpacesTableProcessedTableManager get projectSpacesRefs {
    final manager = $$ProjectSpacesTableTableManager(
      $_db,
      $_db.projectSpaces,
    ).filter((f) => f.projectId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_projectSpacesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ProjectImagesTable, List<ProjectImage>>
  _projectImagesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.projectImages,
    aliasName: 'projects__id__project_images__project_id',
  );

  $$ProjectImagesTableProcessedTableManager get projectImagesRefs {
    final manager = $$ProjectImagesTableTableManager(
      $_db,
      $_db.projectImages,
    ).filter((f) => f.projectId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_projectImagesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$AiDesignsTable, List<AiDesign>>
  _aiDesignsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.aiDesigns,
    aliasName: 'projects__id__ai_designs__project_id',
  );

  $$AiDesignsTableProcessedTableManager get aiDesignsRefs {
    final manager = $$AiDesignsTableTableManager(
      $_db,
      $_db.aiDesigns,
    ).filter((f) => f.projectId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_aiDesignsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProjectsTableFilterComposer
    extends Composer<_$AppDatabase, $ProjectsTable> {
  $$ProjectsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get projectType => $composableBuilder(
    column: $table.projectType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get province => $composableBuilder(
    column: $table.province,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get city => $composableBuilder(
    column: $table.city,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get landAreaM2 => $composableBuilder(
    column: $table.landAreaM2,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get constructionAreaM2 => $composableBuilder(
    column: $table.constructionAreaM2,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get floors => $composableBuilder(
    column: $table.floors,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get availableBudgetCents => $composableBuilder(
    column: $table.availableBudgetCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get indirectCostCents => $composableBuilder(
    column: $table.indirectCostCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get contingencyRate => $composableBuilder(
    column: $table.contingencyRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get taxRate => $composableBuilder(
    column: $table.taxRate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get architecturalStyle => $composableBuilder(
    column: $table.architecturalStyle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get finishLevel => $composableBuilder(
    column: $table.finishLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get facadeMaterial => $composableBuilder(
    column: $table.facadeMaterial,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get roofType => $composableBuilder(
    column: $table.roofType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exteriorColor => $composableBuilder(
    column: $table.exteriorColor,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> budgetItemsRefs(
    Expression<bool> Function($$BudgetItemsTableFilterComposer f) f,
  ) {
    final $$BudgetItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.budgetItems,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BudgetItemsTableFilterComposer(
            $db: $db,
            $table: $db.budgetItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> projectSpacesRefs(
    Expression<bool> Function($$ProjectSpacesTableFilterComposer f) f,
  ) {
    final $$ProjectSpacesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projectSpaces,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectSpacesTableFilterComposer(
            $db: $db,
            $table: $db.projectSpaces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> projectImagesRefs(
    Expression<bool> Function($$ProjectImagesTableFilterComposer f) f,
  ) {
    final $$ProjectImagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projectImages,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectImagesTableFilterComposer(
            $db: $db,
            $table: $db.projectImages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> aiDesignsRefs(
    Expression<bool> Function($$AiDesignsTableFilterComposer f) f,
  ) {
    final $$AiDesignsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.aiDesigns,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AiDesignsTableFilterComposer(
            $db: $db,
            $table: $db.aiDesigns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProjectsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProjectsTable> {
  $$ProjectsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get projectType => $composableBuilder(
    column: $table.projectType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get province => $composableBuilder(
    column: $table.province,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get city => $composableBuilder(
    column: $table.city,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get landAreaM2 => $composableBuilder(
    column: $table.landAreaM2,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get constructionAreaM2 => $composableBuilder(
    column: $table.constructionAreaM2,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get floors => $composableBuilder(
    column: $table.floors,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get availableBudgetCents => $composableBuilder(
    column: $table.availableBudgetCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get indirectCostCents => $composableBuilder(
    column: $table.indirectCostCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get contingencyRate => $composableBuilder(
    column: $table.contingencyRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get taxRate => $composableBuilder(
    column: $table.taxRate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get architecturalStyle => $composableBuilder(
    column: $table.architecturalStyle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get finishLevel => $composableBuilder(
    column: $table.finishLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get facadeMaterial => $composableBuilder(
    column: $table.facadeMaterial,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get roofType => $composableBuilder(
    column: $table.roofType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exteriorColor => $composableBuilder(
    column: $table.exteriorColor,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProjectsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProjectsTable> {
  $$ProjectsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get projectType => $composableBuilder(
    column: $table.projectType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get province =>
      $composableBuilder(column: $table.province, builder: (column) => column);

  GeneratedColumn<String> get city =>
      $composableBuilder(column: $table.city, builder: (column) => column);

  GeneratedColumn<double> get landAreaM2 => $composableBuilder(
    column: $table.landAreaM2,
    builder: (column) => column,
  );

  GeneratedColumn<double> get constructionAreaM2 => $composableBuilder(
    column: $table.constructionAreaM2,
    builder: (column) => column,
  );

  GeneratedColumn<int> get floors =>
      $composableBuilder(column: $table.floors, builder: (column) => column);

  GeneratedColumn<int> get availableBudgetCents => $composableBuilder(
    column: $table.availableBudgetCents,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<int> get indirectCostCents => $composableBuilder(
    column: $table.indirectCostCents,
    builder: (column) => column,
  );

  GeneratedColumn<double> get contingencyRate => $composableBuilder(
    column: $table.contingencyRate,
    builder: (column) => column,
  );

  GeneratedColumn<double> get taxRate =>
      $composableBuilder(column: $table.taxRate, builder: (column) => column);

  GeneratedColumn<String> get architecturalStyle => $composableBuilder(
    column: $table.architecturalStyle,
    builder: (column) => column,
  );

  GeneratedColumn<String> get finishLevel => $composableBuilder(
    column: $table.finishLevel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get facadeMaterial => $composableBuilder(
    column: $table.facadeMaterial,
    builder: (column) => column,
  );

  GeneratedColumn<String> get roofType =>
      $composableBuilder(column: $table.roofType, builder: (column) => column);

  GeneratedColumn<String> get exteriorColor => $composableBuilder(
    column: $table.exteriorColor,
    builder: (column) => column,
  );

  Expression<T> budgetItemsRefs<T extends Object>(
    Expression<T> Function($$BudgetItemsTableAnnotationComposer a) f,
  ) {
    final $$BudgetItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.budgetItems,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BudgetItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.budgetItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> projectSpacesRefs<T extends Object>(
    Expression<T> Function($$ProjectSpacesTableAnnotationComposer a) f,
  ) {
    final $$ProjectSpacesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projectSpaces,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectSpacesTableAnnotationComposer(
            $db: $db,
            $table: $db.projectSpaces,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> projectImagesRefs<T extends Object>(
    Expression<T> Function($$ProjectImagesTableAnnotationComposer a) f,
  ) {
    final $$ProjectImagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.projectImages,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectImagesTableAnnotationComposer(
            $db: $db,
            $table: $db.projectImages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> aiDesignsRefs<T extends Object>(
    Expression<T> Function($$AiDesignsTableAnnotationComposer a) f,
  ) {
    final $$AiDesignsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.aiDesigns,
      getReferencedColumn: (t) => t.projectId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AiDesignsTableAnnotationComposer(
            $db: $db,
            $table: $db.aiDesigns,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProjectsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProjectsTable,
          Project,
          $$ProjectsTableFilterComposer,
          $$ProjectsTableOrderingComposer,
          $$ProjectsTableAnnotationComposer,
          $$ProjectsTableCreateCompanionBuilder,
          $$ProjectsTableUpdateCompanionBuilder,
          (Project, $$ProjectsTableReferences),
          Project,
          PrefetchHooks Function({
            bool budgetItemsRefs,
            bool projectSpacesRefs,
            bool projectImagesRefs,
            bool aiDesignsRefs,
          })
        > {
  $$ProjectsTableTableManager(_$AppDatabase db, $ProjectsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProjectsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProjectsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProjectsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> projectType = const Value.absent(),
                Value<String> province = const Value.absent(),
                Value<String> city = const Value.absent(),
                Value<double> landAreaM2 = const Value.absent(),
                Value<double> constructionAreaM2 = const Value.absent(),
                Value<int> floors = const Value.absent(),
                Value<int> availableBudgetCents = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> indirectCostCents = const Value.absent(),
                Value<double> contingencyRate = const Value.absent(),
                Value<double> taxRate = const Value.absent(),
                Value<String> architecturalStyle = const Value.absent(),
                Value<String> finishLevel = const Value.absent(),
                Value<String> facadeMaterial = const Value.absent(),
                Value<String> roofType = const Value.absent(),
                Value<String> exteriorColor = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProjectsCompanion(
                id: id,
                name: name,
                description: description,
                projectType: projectType,
                province: province,
                city: city,
                landAreaM2: landAreaM2,
                constructionAreaM2: constructionAreaM2,
                floors: floors,
                availableBudgetCents: availableBudgetCents,
                status: status,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                indirectCostCents: indirectCostCents,
                contingencyRate: contingencyRate,
                taxRate: taxRate,
                architecturalStyle: architecturalStyle,
                finishLevel: finishLevel,
                facadeMaterial: facadeMaterial,
                roofType: roofType,
                exteriorColor: exteriorColor,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<String> description = const Value.absent(),
                required String projectType,
                Value<String> province = const Value.absent(),
                Value<String> city = const Value.absent(),
                Value<double> landAreaM2 = const Value.absent(),
                Value<double> constructionAreaM2 = const Value.absent(),
                Value<int> floors = const Value.absent(),
                Value<int> availableBudgetCents = const Value.absent(),
                Value<String> status = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> indirectCostCents = const Value.absent(),
                Value<double> contingencyRate = const Value.absent(),
                Value<double> taxRate = const Value.absent(),
                Value<String> architecturalStyle = const Value.absent(),
                Value<String> finishLevel = const Value.absent(),
                Value<String> facadeMaterial = const Value.absent(),
                Value<String> roofType = const Value.absent(),
                Value<String> exteriorColor = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProjectsCompanion.insert(
                id: id,
                name: name,
                description: description,
                projectType: projectType,
                province: province,
                city: city,
                landAreaM2: landAreaM2,
                constructionAreaM2: constructionAreaM2,
                floors: floors,
                availableBudgetCents: availableBudgetCents,
                status: status,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                indirectCostCents: indirectCostCents,
                contingencyRate: contingencyRate,
                taxRate: taxRate,
                architecturalStyle: architecturalStyle,
                finishLevel: finishLevel,
                facadeMaterial: facadeMaterial,
                roofType: roofType,
                exteriorColor: exteriorColor,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProjectsTable, Project>(table),
                  $$ProjectsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                budgetItemsRefs = false,
                projectSpacesRefs = false,
                projectImagesRefs = false,
                aiDesignsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (budgetItemsRefs) db.budgetItems,
                    if (projectSpacesRefs) db.projectSpaces,
                    if (projectImagesRefs) db.projectImages,
                    if (aiDesignsRefs) db.aiDesigns,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (budgetItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          Project,
                          $ProjectsTable,
                          BudgetItem,
                          $BudgetItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProjectsTableReferences
                              ._budgetItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProjectsTableReferences(
                                db,
                                table,
                                p0,
                              ).budgetItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'project_id',
                          typedResults: items,
                        ),
                      if (projectSpacesRefs)
                        await $_getPrefetchedDataByColumns<
                          Project,
                          $ProjectsTable,
                          ProjectSpace,
                          $ProjectSpacesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProjectsTableReferences
                              ._projectSpacesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProjectsTableReferences(
                                db,
                                table,
                                p0,
                              ).projectSpacesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'project_id',
                          typedResults: items,
                        ),
                      if (projectImagesRefs)
                        await $_getPrefetchedDataByColumns<
                          Project,
                          $ProjectsTable,
                          ProjectImage,
                          $ProjectImagesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProjectsTableReferences
                              ._projectImagesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProjectsTableReferences(
                                db,
                                table,
                                p0,
                              ).projectImagesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'project_id',
                          typedResults: items,
                        ),
                      if (aiDesignsRefs)
                        await $_getPrefetchedDataByColumns<
                          Project,
                          $ProjectsTable,
                          AiDesign,
                          $AiDesignsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProjectsTableReferences
                              ._aiDesignsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProjectsTableReferences(
                                db,
                                table,
                                p0,
                              ).aiDesignsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'project_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ProjectsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProjectsTable,
      Project,
      $$ProjectsTableFilterComposer,
      $$ProjectsTableOrderingComposer,
      $$ProjectsTableAnnotationComposer,
      $$ProjectsTableCreateCompanionBuilder,
      $$ProjectsTableUpdateCompanionBuilder,
      (Project, $$ProjectsTableReferences),
      Project,
      PrefetchHooks Function({
        bool budgetItemsRefs,
        bool projectSpacesRefs,
        bool projectImagesRefs,
        bool aiDesignsRefs,
      })
    >;
typedef $$BudgetItemsTableCreateCompanionBuilder =
    BudgetItemsCompanion Function({
      required String id,
      required String projectId,
      required String category,
      required String itemType,
      required String description,
      required double quantity,
      Value<String> unit,
      required int unitPriceCents,
      Value<String> priceSource,
      Value<bool> isDemoPrice,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$BudgetItemsTableUpdateCompanionBuilder =
    BudgetItemsCompanion Function({
      Value<String> id,
      Value<String> projectId,
      Value<String> category,
      Value<String> itemType,
      Value<String> description,
      Value<double> quantity,
      Value<String> unit,
      Value<int> unitPriceCents,
      Value<String> priceSource,
      Value<bool> isDemoPrice,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$BudgetItemsTableReferences
    extends BaseReferences<_$AppDatabase, $BudgetItemsTable, BudgetItem> {
  $$BudgetItemsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProjectsTable _projectIdTable(_$AppDatabase db) =>
      db.projects.createAlias('budget_items__project_id__projects__id');

  $$ProjectsTableProcessedTableManager get projectId {
    final $_column = $_itemColumn<String>('project_id')!;

    final manager = $$ProjectsTableTableManager(
      $_db,
      $_db.projects,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_projectIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$BudgetItemsTableFilterComposer
    extends Composer<_$AppDatabase, $BudgetItemsTable> {
  $$BudgetItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get itemType => $composableBuilder(
    column: $table.itemType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get unitPriceCents => $composableBuilder(
    column: $table.unitPriceCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get priceSource => $composableBuilder(
    column: $table.priceSource,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDemoPrice => $composableBuilder(
    column: $table.isDemoPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProjectsTableFilterComposer get projectId {
    final $$ProjectsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableFilterComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BudgetItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $BudgetItemsTable> {
  $$BudgetItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get itemType => $composableBuilder(
    column: $table.itemType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get unit => $composableBuilder(
    column: $table.unit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get unitPriceCents => $composableBuilder(
    column: $table.unitPriceCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get priceSource => $composableBuilder(
    column: $table.priceSource,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDemoPrice => $composableBuilder(
    column: $table.isDemoPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProjectsTableOrderingComposer get projectId {
    final $$ProjectsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableOrderingComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BudgetItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BudgetItemsTable> {
  $$BudgetItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get itemType =>
      $composableBuilder(column: $table.itemType, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<double> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<String> get unit =>
      $composableBuilder(column: $table.unit, builder: (column) => column);

  GeneratedColumn<int> get unitPriceCents => $composableBuilder(
    column: $table.unitPriceCents,
    builder: (column) => column,
  );

  GeneratedColumn<String> get priceSource => $composableBuilder(
    column: $table.priceSource,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDemoPrice => $composableBuilder(
    column: $table.isDemoPrice,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ProjectsTableAnnotationComposer get projectId {
    final $$ProjectsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableAnnotationComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BudgetItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BudgetItemsTable,
          BudgetItem,
          $$BudgetItemsTableFilterComposer,
          $$BudgetItemsTableOrderingComposer,
          $$BudgetItemsTableAnnotationComposer,
          $$BudgetItemsTableCreateCompanionBuilder,
          $$BudgetItemsTableUpdateCompanionBuilder,
          (BudgetItem, $$BudgetItemsTableReferences),
          BudgetItem,
          PrefetchHooks Function({bool projectId})
        > {
  $$BudgetItemsTableTableManager(_$AppDatabase db, $BudgetItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BudgetItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BudgetItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BudgetItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> projectId = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> itemType = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<double> quantity = const Value.absent(),
                Value<String> unit = const Value.absent(),
                Value<int> unitPriceCents = const Value.absent(),
                Value<String> priceSource = const Value.absent(),
                Value<bool> isDemoPrice = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BudgetItemsCompanion(
                id: id,
                projectId: projectId,
                category: category,
                itemType: itemType,
                description: description,
                quantity: quantity,
                unit: unit,
                unitPriceCents: unitPriceCents,
                priceSource: priceSource,
                isDemoPrice: isDemoPrice,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String projectId,
                required String category,
                required String itemType,
                required String description,
                required double quantity,
                Value<String> unit = const Value.absent(),
                required int unitPriceCents,
                Value<String> priceSource = const Value.absent(),
                Value<bool> isDemoPrice = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => BudgetItemsCompanion.insert(
                id: id,
                projectId: projectId,
                category: category,
                itemType: itemType,
                description: description,
                quantity: quantity,
                unit: unit,
                unitPriceCents: unitPriceCents,
                priceSource: priceSource,
                isDemoPrice: isDemoPrice,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BudgetItemsTable, BudgetItem>(table),
                  $$BudgetItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({projectId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (projectId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.projectId,
                        referencedTable: $$BudgetItemsTableReferences
                            ._projectIdTable(db),
                        referencedColumn: $$BudgetItemsTableReferences
                            ._projectIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$BudgetItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BudgetItemsTable,
      BudgetItem,
      $$BudgetItemsTableFilterComposer,
      $$BudgetItemsTableOrderingComposer,
      $$BudgetItemsTableAnnotationComposer,
      $$BudgetItemsTableCreateCompanionBuilder,
      $$BudgetItemsTableUpdateCompanionBuilder,
      (BudgetItem, $$BudgetItemsTableReferences),
      BudgetItem,
      PrefetchHooks Function({bool projectId})
    >;
typedef $$ProjectSpacesTableCreateCompanionBuilder =
    ProjectSpacesCompanion Function({
      required String projectId,
      required String spaceType,
      required int quantity,
      Value<int> rowid,
    });
typedef $$ProjectSpacesTableUpdateCompanionBuilder =
    ProjectSpacesCompanion Function({
      Value<String> projectId,
      Value<String> spaceType,
      Value<int> quantity,
      Value<int> rowid,
    });

final class $$ProjectSpacesTableReferences
    extends BaseReferences<_$AppDatabase, $ProjectSpacesTable, ProjectSpace> {
  $$ProjectSpacesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProjectsTable _projectIdTable(_$AppDatabase db) =>
      db.projects.createAlias('project_spaces__project_id__projects__id');

  $$ProjectsTableProcessedTableManager get projectId {
    final $_column = $_itemColumn<String>('project_id')!;

    final manager = $$ProjectsTableTableManager(
      $_db,
      $_db.projects,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_projectIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProjectSpacesTableFilterComposer
    extends Composer<_$AppDatabase, $ProjectSpacesTable> {
  $$ProjectSpacesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get spaceType => $composableBuilder(
    column: $table.spaceType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  $$ProjectsTableFilterComposer get projectId {
    final $$ProjectsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableFilterComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectSpacesTableOrderingComposer
    extends Composer<_$AppDatabase, $ProjectSpacesTable> {
  $$ProjectSpacesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get spaceType => $composableBuilder(
    column: $table.spaceType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProjectsTableOrderingComposer get projectId {
    final $$ProjectsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableOrderingComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectSpacesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProjectSpacesTable> {
  $$ProjectSpacesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get spaceType =>
      $composableBuilder(column: $table.spaceType, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  $$ProjectsTableAnnotationComposer get projectId {
    final $$ProjectsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableAnnotationComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectSpacesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProjectSpacesTable,
          ProjectSpace,
          $$ProjectSpacesTableFilterComposer,
          $$ProjectSpacesTableOrderingComposer,
          $$ProjectSpacesTableAnnotationComposer,
          $$ProjectSpacesTableCreateCompanionBuilder,
          $$ProjectSpacesTableUpdateCompanionBuilder,
          (ProjectSpace, $$ProjectSpacesTableReferences),
          ProjectSpace,
          PrefetchHooks Function({bool projectId})
        > {
  $$ProjectSpacesTableTableManager(_$AppDatabase db, $ProjectSpacesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProjectSpacesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProjectSpacesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProjectSpacesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> projectId = const Value.absent(),
                Value<String> spaceType = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProjectSpacesCompanion(
                projectId: projectId,
                spaceType: spaceType,
                quantity: quantity,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String projectId,
                required String spaceType,
                required int quantity,
                Value<int> rowid = const Value.absent(),
              }) => ProjectSpacesCompanion.insert(
                projectId: projectId,
                spaceType: spaceType,
                quantity: quantity,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProjectSpacesTable, ProjectSpace>(table),
                  $$ProjectSpacesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({projectId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (projectId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.projectId,
                        referencedTable: $$ProjectSpacesTableReferences
                            ._projectIdTable(db),
                        referencedColumn: $$ProjectSpacesTableReferences
                            ._projectIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ProjectSpacesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProjectSpacesTable,
      ProjectSpace,
      $$ProjectSpacesTableFilterComposer,
      $$ProjectSpacesTableOrderingComposer,
      $$ProjectSpacesTableAnnotationComposer,
      $$ProjectSpacesTableCreateCompanionBuilder,
      $$ProjectSpacesTableUpdateCompanionBuilder,
      (ProjectSpace, $$ProjectSpacesTableReferences),
      ProjectSpace,
      PrefetchHooks Function({bool projectId})
    >;
typedef $$ProjectImagesTableCreateCompanionBuilder =
    ProjectImagesCompanion Function({
      required String id,
      required String projectId,
      required String fileName,
      Value<String> caption,
      Value<int> sizeBytes,
      required DateTime createdAt,
      Value<int> rowid,
    });
typedef $$ProjectImagesTableUpdateCompanionBuilder =
    ProjectImagesCompanion Function({
      Value<String> id,
      Value<String> projectId,
      Value<String> fileName,
      Value<String> caption,
      Value<int> sizeBytes,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

final class $$ProjectImagesTableReferences
    extends BaseReferences<_$AppDatabase, $ProjectImagesTable, ProjectImage> {
  $$ProjectImagesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProjectsTable _projectIdTable(_$AppDatabase db) =>
      db.projects.createAlias('project_images__project_id__projects__id');

  $$ProjectsTableProcessedTableManager get projectId {
    final $_column = $_itemColumn<String>('project_id')!;

    final manager = $$ProjectsTableTableManager(
      $_db,
      $_db.projects,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_projectIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProjectImagesTableFilterComposer
    extends Composer<_$AppDatabase, $ProjectImagesTable> {
  $$ProjectImagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get caption => $composableBuilder(
    column: $table.caption,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProjectsTableFilterComposer get projectId {
    final $$ProjectsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableFilterComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectImagesTableOrderingComposer
    extends Composer<_$AppDatabase, $ProjectImagesTable> {
  $$ProjectImagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fileName => $composableBuilder(
    column: $table.fileName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get caption => $composableBuilder(
    column: $table.caption,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sizeBytes => $composableBuilder(
    column: $table.sizeBytes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProjectsTableOrderingComposer get projectId {
    final $$ProjectsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableOrderingComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectImagesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProjectImagesTable> {
  $$ProjectImagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fileName =>
      $composableBuilder(column: $table.fileName, builder: (column) => column);

  GeneratedColumn<String> get caption =>
      $composableBuilder(column: $table.caption, builder: (column) => column);

  GeneratedColumn<int> get sizeBytes =>
      $composableBuilder(column: $table.sizeBytes, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$ProjectsTableAnnotationComposer get projectId {
    final $$ProjectsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableAnnotationComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProjectImagesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProjectImagesTable,
          ProjectImage,
          $$ProjectImagesTableFilterComposer,
          $$ProjectImagesTableOrderingComposer,
          $$ProjectImagesTableAnnotationComposer,
          $$ProjectImagesTableCreateCompanionBuilder,
          $$ProjectImagesTableUpdateCompanionBuilder,
          (ProjectImage, $$ProjectImagesTableReferences),
          ProjectImage,
          PrefetchHooks Function({bool projectId})
        > {
  $$ProjectImagesTableTableManager(_$AppDatabase db, $ProjectImagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProjectImagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProjectImagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProjectImagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> projectId = const Value.absent(),
                Value<String> fileName = const Value.absent(),
                Value<String> caption = const Value.absent(),
                Value<int> sizeBytes = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProjectImagesCompanion(
                id: id,
                projectId: projectId,
                fileName: fileName,
                caption: caption,
                sizeBytes: sizeBytes,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String projectId,
                required String fileName,
                Value<String> caption = const Value.absent(),
                Value<int> sizeBytes = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => ProjectImagesCompanion.insert(
                id: id,
                projectId: projectId,
                fileName: fileName,
                caption: caption,
                sizeBytes: sizeBytes,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProjectImagesTable, ProjectImage>(table),
                  $$ProjectImagesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({projectId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (projectId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.projectId,
                        referencedTable: $$ProjectImagesTableReferences
                            ._projectIdTable(db),
                        referencedColumn: $$ProjectImagesTableReferences
                            ._projectIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ProjectImagesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProjectImagesTable,
      ProjectImage,
      $$ProjectImagesTableFilterComposer,
      $$ProjectImagesTableOrderingComposer,
      $$ProjectImagesTableAnnotationComposer,
      $$ProjectImagesTableCreateCompanionBuilder,
      $$ProjectImagesTableUpdateCompanionBuilder,
      (ProjectImage, $$ProjectImagesTableReferences),
      ProjectImage,
      PrefetchHooks Function({bool projectId})
    >;
typedef $$AiDesignsTableCreateCompanionBuilder = AiDesignsCompanion Function({
  required String id,
  required String projectId,
  Value<String> userDescription,
  required String prompt,
  Value<String> summary,
  Value<String> architecturalStyle,
  Value<bool> isDemo,
  Value<String?> imageFileName,
  required DateTime createdAt,
  Value<int> rowid,
});
typedef $$AiDesignsTableUpdateCompanionBuilder = AiDesignsCompanion Function({
  Value<String> id,
  Value<String> projectId,
  Value<String> userDescription,
  Value<String> prompt,
  Value<String> summary,
  Value<String> architecturalStyle,
  Value<bool> isDemo,
  Value<String?> imageFileName,
  Value<DateTime> createdAt,
  Value<int> rowid,
});

final class $$AiDesignsTableReferences
    extends BaseReferences<_$AppDatabase, $AiDesignsTable, AiDesign> {
  $$AiDesignsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProjectsTable _projectIdTable(_$AppDatabase db) =>
      db.projects.createAlias('ai_designs__project_id__projects__id');

  $$ProjectsTableProcessedTableManager get projectId {
    final $_column = $_itemColumn<String>('project_id')!;

    final manager = $$ProjectsTableTableManager(
      $_db,
      $_db.projects,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_projectIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AiDesignsTableFilterComposer
    extends Composer<_$AppDatabase, $AiDesignsTable> {
  $$AiDesignsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userDescription => $composableBuilder(
    column: $table.userDescription,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get prompt => $composableBuilder(
    column: $table.prompt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get architecturalStyle => $composableBuilder(
    column: $table.architecturalStyle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDemo => $composableBuilder(
    column: $table.isDemo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imageFileName => $composableBuilder(
    column: $table.imageFileName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProjectsTableFilterComposer get projectId {
    final $$ProjectsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableFilterComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AiDesignsTableOrderingComposer
    extends Composer<_$AppDatabase, $AiDesignsTable> {
  $$AiDesignsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userDescription => $composableBuilder(
    column: $table.userDescription,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get prompt => $composableBuilder(
    column: $table.prompt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get summary => $composableBuilder(
    column: $table.summary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get architecturalStyle => $composableBuilder(
    column: $table.architecturalStyle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDemo => $composableBuilder(
    column: $table.isDemo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imageFileName => $composableBuilder(
    column: $table.imageFileName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProjectsTableOrderingComposer get projectId {
    final $$ProjectsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableOrderingComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AiDesignsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AiDesignsTable> {
  $$AiDesignsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userDescription => $composableBuilder(
    column: $table.userDescription,
    builder: (column) => column,
  );

  GeneratedColumn<String> get prompt =>
      $composableBuilder(column: $table.prompt, builder: (column) => column);

  GeneratedColumn<String> get summary =>
      $composableBuilder(column: $table.summary, builder: (column) => column);

  GeneratedColumn<String> get architecturalStyle => $composableBuilder(
    column: $table.architecturalStyle,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDemo =>
      $composableBuilder(column: $table.isDemo, builder: (column) => column);

  GeneratedColumn<String> get imageFileName => $composableBuilder(
    column: $table.imageFileName,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$ProjectsTableAnnotationComposer get projectId {
    final $$ProjectsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.projectId,
      referencedTable: $db.projects,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProjectsTableAnnotationComposer(
            $db: $db,
            $table: $db.projects,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AiDesignsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AiDesignsTable,
          AiDesign,
          $$AiDesignsTableFilterComposer,
          $$AiDesignsTableOrderingComposer,
          $$AiDesignsTableAnnotationComposer,
          $$AiDesignsTableCreateCompanionBuilder,
          $$AiDesignsTableUpdateCompanionBuilder,
          (AiDesign, $$AiDesignsTableReferences),
          AiDesign,
          PrefetchHooks Function({bool projectId})
        > {
  $$AiDesignsTableTableManager(_$AppDatabase db, $AiDesignsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AiDesignsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AiDesignsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AiDesignsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> projectId = const Value.absent(),
                Value<String> userDescription = const Value.absent(),
                Value<String> prompt = const Value.absent(),
                Value<String> summary = const Value.absent(),
                Value<String> architecturalStyle = const Value.absent(),
                Value<bool> isDemo = const Value.absent(),
                Value<String?> imageFileName = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AiDesignsCompanion(
                id: id,
                projectId: projectId,
                userDescription: userDescription,
                prompt: prompt,
                summary: summary,
                architecturalStyle: architecturalStyle,
                isDemo: isDemo,
                imageFileName: imageFileName,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String projectId,
                Value<String> userDescription = const Value.absent(),
                required String prompt,
                Value<String> summary = const Value.absent(),
                Value<String> architecturalStyle = const Value.absent(),
                Value<bool> isDemo = const Value.absent(),
                Value<String?> imageFileName = const Value.absent(),
                required DateTime createdAt,
                Value<int> rowid = const Value.absent(),
              }) => AiDesignsCompanion.insert(
                id: id,
                projectId: projectId,
                userDescription: userDescription,
                prompt: prompt,
                summary: summary,
                architecturalStyle: architecturalStyle,
                isDemo: isDemo,
                imageFileName: imageFileName,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AiDesignsTable, AiDesign>(table),
                  $$AiDesignsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({projectId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (projectId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.projectId,
                        referencedTable: $$AiDesignsTableReferences
                            ._projectIdTable(db),
                        referencedColumn: $$AiDesignsTableReferences
                            ._projectIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$AiDesignsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AiDesignsTable,
      AiDesign,
      $$AiDesignsTableFilterComposer,
      $$AiDesignsTableOrderingComposer,
      $$AiDesignsTableAnnotationComposer,
      $$AiDesignsTableCreateCompanionBuilder,
      $$AiDesignsTableUpdateCompanionBuilder,
      (AiDesign, $$AiDesignsTableReferences),
      AiDesign,
      PrefetchHooks Function({bool projectId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ProjectsTableTableManager get projects =>
      $$ProjectsTableTableManager(_db, _db.projects);
  $$BudgetItemsTableTableManager get budgetItems =>
      $$BudgetItemsTableTableManager(_db, _db.budgetItems);
  $$ProjectSpacesTableTableManager get projectSpaces =>
      $$ProjectSpacesTableTableManager(_db, _db.projectSpaces);
  $$ProjectImagesTableTableManager get projectImages =>
      $$ProjectImagesTableTableManager(_db, _db.projectImages);
  $$AiDesignsTableTableManager get aiDesigns =>
      $$AiDesignsTableTableManager(_db, _db.aiDesigns);
}
