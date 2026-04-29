// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $RequestsTableTable extends RequestsTable
    with TableInfo<$RequestsTableTable, RequestsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RequestsTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _customerIdMeta = const VerificationMeta(
    'customerId',
  );
  @override
  late final GeneratedColumn<int> customerId = GeneratedColumn<int>(
    'customer_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _customerNameMeta = const VerificationMeta(
    'customerName',
  );
  @override
  late final GeneratedColumn<String> customerName = GeneratedColumn<String>(
    'customer_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _customerFamilyMeta = const VerificationMeta(
    'customerFamily',
  );
  @override
  late final GeneratedColumn<String> customerFamily = GeneratedColumn<String>(
    'customer_family',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _areaIdMeta = const VerificationMeta('areaId');
  @override
  late final GeneratedColumn<int> areaId = GeneratedColumn<int>(
    'area_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _areaNameMeta = const VerificationMeta(
    'areaName',
  );
  @override
  late final GeneratedColumn<String> areaName = GeneratedColumn<String>(
    'area_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mobileMeta = const VerificationMeta('mobile');
  @override
  late final GeneratedColumn<String> mobile = GeneratedColumn<String>(
    'mobile',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mobile2Meta = const VerificationMeta(
    'mobile2',
  );
  @override
  late final GeneratedColumn<String> mobile2 = GeneratedColumn<String>(
    'mobile2',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _getDateMeta = const VerificationMeta(
    'getDate',
  );
  @override
  late final GeneratedColumn<String> getDate = GeneratedColumn<String>(
    'get_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _backDateMeta = const VerificationMeta(
    'backDate',
  );
  @override
  late final GeneratedColumn<String> backDate = GeneratedColumn<String>(
    'back_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _needsSyncMeta = const VerificationMeta(
    'needsSync',
  );
  @override
  late final GeneratedColumn<bool> needsSync = GeneratedColumn<bool>(
    'needs_sync',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("needs_sync" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _syncOperationMeta = const VerificationMeta(
    'syncOperation',
  );
  @override
  late final GeneratedColumn<String> syncOperation = GeneratedColumn<String>(
    'sync_operation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('none'),
  );
  static const VerificationMeta _syncTimestampMeta = const VerificationMeta(
    'syncTimestamp',
  );
  @override
  late final GeneratedColumn<int> syncTimestamp = GeneratedColumn<int>(
    'sync_timestamp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    customerId,
    customerName,
    customerFamily,
    areaId,
    areaName,
    address,
    mobile,
    mobile2,
    getDate,
    backDate,
    description,
    status,
    needsSync,
    syncOperation,
    syncTimestamp,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'requests';
  @override
  VerificationContext validateIntegrity(
    Insertable<RequestsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('customer_id')) {
      context.handle(
        _customerIdMeta,
        customerId.isAcceptableOrUnknown(data['customer_id']!, _customerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_customerIdMeta);
    }
    if (data.containsKey('customer_name')) {
      context.handle(
        _customerNameMeta,
        customerName.isAcceptableOrUnknown(
          data['customer_name']!,
          _customerNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_customerNameMeta);
    }
    if (data.containsKey('customer_family')) {
      context.handle(
        _customerFamilyMeta,
        customerFamily.isAcceptableOrUnknown(
          data['customer_family']!,
          _customerFamilyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_customerFamilyMeta);
    }
    if (data.containsKey('area_id')) {
      context.handle(
        _areaIdMeta,
        areaId.isAcceptableOrUnknown(data['area_id']!, _areaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_areaIdMeta);
    }
    if (data.containsKey('area_name')) {
      context.handle(
        _areaNameMeta,
        areaName.isAcceptableOrUnknown(data['area_name']!, _areaNameMeta),
      );
    } else if (isInserting) {
      context.missing(_areaNameMeta);
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    } else if (isInserting) {
      context.missing(_addressMeta);
    }
    if (data.containsKey('mobile')) {
      context.handle(
        _mobileMeta,
        mobile.isAcceptableOrUnknown(data['mobile']!, _mobileMeta),
      );
    } else if (isInserting) {
      context.missing(_mobileMeta);
    }
    if (data.containsKey('mobile2')) {
      context.handle(
        _mobile2Meta,
        mobile2.isAcceptableOrUnknown(data['mobile2']!, _mobile2Meta),
      );
    }
    if (data.containsKey('get_date')) {
      context.handle(
        _getDateMeta,
        getDate.isAcceptableOrUnknown(data['get_date']!, _getDateMeta),
      );
    } else if (isInserting) {
      context.missing(_getDateMeta);
    }
    if (data.containsKey('back_date')) {
      context.handle(
        _backDateMeta,
        backDate.isAcceptableOrUnknown(data['back_date']!, _backDateMeta),
      );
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
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('needs_sync')) {
      context.handle(
        _needsSyncMeta,
        needsSync.isAcceptableOrUnknown(data['needs_sync']!, _needsSyncMeta),
      );
    }
    if (data.containsKey('sync_operation')) {
      context.handle(
        _syncOperationMeta,
        syncOperation.isAcceptableOrUnknown(
          data['sync_operation']!,
          _syncOperationMeta,
        ),
      );
    }
    if (data.containsKey('sync_timestamp')) {
      context.handle(
        _syncTimestampMeta,
        syncTimestamp.isAcceptableOrUnknown(
          data['sync_timestamp']!,
          _syncTimestampMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  RequestsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RequestsTableData(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      customerId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}customer_id'],
          )!,
      customerName:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}customer_name'],
          )!,
      customerFamily:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}customer_family'],
          )!,
      areaId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}area_id'],
          )!,
      areaName:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}area_name'],
          )!,
      address:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}address'],
          )!,
      mobile:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}mobile'],
          )!,
      mobile2: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mobile2'],
      ),
      getDate:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}get_date'],
          )!,
      backDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}back_date'],
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      status:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}status'],
          )!,
      needsSync:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}needs_sync'],
          )!,
      syncOperation:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}sync_operation'],
          )!,
      syncTimestamp:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}sync_timestamp'],
          )!,
    );
  }

  @override
  $RequestsTableTable createAlias(String alias) {
    return $RequestsTableTable(attachedDatabase, alias);
  }
}

class RequestsTableData extends DataClass
    implements Insertable<RequestsTableData> {
  final int id;
  final int customerId;
  final String customerName;
  final String customerFamily;
  final int areaId;
  final String areaName;
  final String address;
  final String mobile;
  final String? mobile2;
  final String getDate;
  final String? backDate;
  final String? description;
  final String status;
  final bool needsSync;
  final String syncOperation;
  final int syncTimestamp;
  const RequestsTableData({
    required this.id,
    required this.customerId,
    required this.customerName,
    required this.customerFamily,
    required this.areaId,
    required this.areaName,
    required this.address,
    required this.mobile,
    this.mobile2,
    required this.getDate,
    this.backDate,
    this.description,
    required this.status,
    required this.needsSync,
    required this.syncOperation,
    required this.syncTimestamp,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['customer_id'] = Variable<int>(customerId);
    map['customer_name'] = Variable<String>(customerName);
    map['customer_family'] = Variable<String>(customerFamily);
    map['area_id'] = Variable<int>(areaId);
    map['area_name'] = Variable<String>(areaName);
    map['address'] = Variable<String>(address);
    map['mobile'] = Variable<String>(mobile);
    if (!nullToAbsent || mobile2 != null) {
      map['mobile2'] = Variable<String>(mobile2);
    }
    map['get_date'] = Variable<String>(getDate);
    if (!nullToAbsent || backDate != null) {
      map['back_date'] = Variable<String>(backDate);
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['status'] = Variable<String>(status);
    map['needs_sync'] = Variable<bool>(needsSync);
    map['sync_operation'] = Variable<String>(syncOperation);
    map['sync_timestamp'] = Variable<int>(syncTimestamp);
    return map;
  }

  RequestsTableCompanion toCompanion(bool nullToAbsent) {
    return RequestsTableCompanion(
      id: Value(id),
      customerId: Value(customerId),
      customerName: Value(customerName),
      customerFamily: Value(customerFamily),
      areaId: Value(areaId),
      areaName: Value(areaName),
      address: Value(address),
      mobile: Value(mobile),
      mobile2:
          mobile2 == null && nullToAbsent
              ? const Value.absent()
              : Value(mobile2),
      getDate: Value(getDate),
      backDate:
          backDate == null && nullToAbsent
              ? const Value.absent()
              : Value(backDate),
      description:
          description == null && nullToAbsent
              ? const Value.absent()
              : Value(description),
      status: Value(status),
      needsSync: Value(needsSync),
      syncOperation: Value(syncOperation),
      syncTimestamp: Value(syncTimestamp),
    );
  }

  factory RequestsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RequestsTableData(
      id: serializer.fromJson<int>(json['id']),
      customerId: serializer.fromJson<int>(json['customerId']),
      customerName: serializer.fromJson<String>(json['customerName']),
      customerFamily: serializer.fromJson<String>(json['customerFamily']),
      areaId: serializer.fromJson<int>(json['areaId']),
      areaName: serializer.fromJson<String>(json['areaName']),
      address: serializer.fromJson<String>(json['address']),
      mobile: serializer.fromJson<String>(json['mobile']),
      mobile2: serializer.fromJson<String?>(json['mobile2']),
      getDate: serializer.fromJson<String>(json['getDate']),
      backDate: serializer.fromJson<String?>(json['backDate']),
      description: serializer.fromJson<String?>(json['description']),
      status: serializer.fromJson<String>(json['status']),
      needsSync: serializer.fromJson<bool>(json['needsSync']),
      syncOperation: serializer.fromJson<String>(json['syncOperation']),
      syncTimestamp: serializer.fromJson<int>(json['syncTimestamp']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'customerId': serializer.toJson<int>(customerId),
      'customerName': serializer.toJson<String>(customerName),
      'customerFamily': serializer.toJson<String>(customerFamily),
      'areaId': serializer.toJson<int>(areaId),
      'areaName': serializer.toJson<String>(areaName),
      'address': serializer.toJson<String>(address),
      'mobile': serializer.toJson<String>(mobile),
      'mobile2': serializer.toJson<String?>(mobile2),
      'getDate': serializer.toJson<String>(getDate),
      'backDate': serializer.toJson<String?>(backDate),
      'description': serializer.toJson<String?>(description),
      'status': serializer.toJson<String>(status),
      'needsSync': serializer.toJson<bool>(needsSync),
      'syncOperation': serializer.toJson<String>(syncOperation),
      'syncTimestamp': serializer.toJson<int>(syncTimestamp),
    };
  }

  RequestsTableData copyWith({
    int? id,
    int? customerId,
    String? customerName,
    String? customerFamily,
    int? areaId,
    String? areaName,
    String? address,
    String? mobile,
    Value<String?> mobile2 = const Value.absent(),
    String? getDate,
    Value<String?> backDate = const Value.absent(),
    Value<String?> description = const Value.absent(),
    String? status,
    bool? needsSync,
    String? syncOperation,
    int? syncTimestamp,
  }) => RequestsTableData(
    id: id ?? this.id,
    customerId: customerId ?? this.customerId,
    customerName: customerName ?? this.customerName,
    customerFamily: customerFamily ?? this.customerFamily,
    areaId: areaId ?? this.areaId,
    areaName: areaName ?? this.areaName,
    address: address ?? this.address,
    mobile: mobile ?? this.mobile,
    mobile2: mobile2.present ? mobile2.value : this.mobile2,
    getDate: getDate ?? this.getDate,
    backDate: backDate.present ? backDate.value : this.backDate,
    description: description.present ? description.value : this.description,
    status: status ?? this.status,
    needsSync: needsSync ?? this.needsSync,
    syncOperation: syncOperation ?? this.syncOperation,
    syncTimestamp: syncTimestamp ?? this.syncTimestamp,
  );
  RequestsTableData copyWithCompanion(RequestsTableCompanion data) {
    return RequestsTableData(
      id: data.id.present ? data.id.value : this.id,
      customerId:
          data.customerId.present ? data.customerId.value : this.customerId,
      customerName:
          data.customerName.present
              ? data.customerName.value
              : this.customerName,
      customerFamily:
          data.customerFamily.present
              ? data.customerFamily.value
              : this.customerFamily,
      areaId: data.areaId.present ? data.areaId.value : this.areaId,
      areaName: data.areaName.present ? data.areaName.value : this.areaName,
      address: data.address.present ? data.address.value : this.address,
      mobile: data.mobile.present ? data.mobile.value : this.mobile,
      mobile2: data.mobile2.present ? data.mobile2.value : this.mobile2,
      getDate: data.getDate.present ? data.getDate.value : this.getDate,
      backDate: data.backDate.present ? data.backDate.value : this.backDate,
      description:
          data.description.present ? data.description.value : this.description,
      status: data.status.present ? data.status.value : this.status,
      needsSync: data.needsSync.present ? data.needsSync.value : this.needsSync,
      syncOperation:
          data.syncOperation.present
              ? data.syncOperation.value
              : this.syncOperation,
      syncTimestamp:
          data.syncTimestamp.present
              ? data.syncTimestamp.value
              : this.syncTimestamp,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RequestsTableData(')
          ..write('id: $id, ')
          ..write('customerId: $customerId, ')
          ..write('customerName: $customerName, ')
          ..write('customerFamily: $customerFamily, ')
          ..write('areaId: $areaId, ')
          ..write('areaName: $areaName, ')
          ..write('address: $address, ')
          ..write('mobile: $mobile, ')
          ..write('mobile2: $mobile2, ')
          ..write('getDate: $getDate, ')
          ..write('backDate: $backDate, ')
          ..write('description: $description, ')
          ..write('status: $status, ')
          ..write('needsSync: $needsSync, ')
          ..write('syncOperation: $syncOperation, ')
          ..write('syncTimestamp: $syncTimestamp')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    customerId,
    customerName,
    customerFamily,
    areaId,
    areaName,
    address,
    mobile,
    mobile2,
    getDate,
    backDate,
    description,
    status,
    needsSync,
    syncOperation,
    syncTimestamp,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RequestsTableData &&
          other.id == this.id &&
          other.customerId == this.customerId &&
          other.customerName == this.customerName &&
          other.customerFamily == this.customerFamily &&
          other.areaId == this.areaId &&
          other.areaName == this.areaName &&
          other.address == this.address &&
          other.mobile == this.mobile &&
          other.mobile2 == this.mobile2 &&
          other.getDate == this.getDate &&
          other.backDate == this.backDate &&
          other.description == this.description &&
          other.status == this.status &&
          other.needsSync == this.needsSync &&
          other.syncOperation == this.syncOperation &&
          other.syncTimestamp == this.syncTimestamp);
}

class RequestsTableCompanion extends UpdateCompanion<RequestsTableData> {
  final Value<int> id;
  final Value<int> customerId;
  final Value<String> customerName;
  final Value<String> customerFamily;
  final Value<int> areaId;
  final Value<String> areaName;
  final Value<String> address;
  final Value<String> mobile;
  final Value<String?> mobile2;
  final Value<String> getDate;
  final Value<String?> backDate;
  final Value<String?> description;
  final Value<String> status;
  final Value<bool> needsSync;
  final Value<String> syncOperation;
  final Value<int> syncTimestamp;
  const RequestsTableCompanion({
    this.id = const Value.absent(),
    this.customerId = const Value.absent(),
    this.customerName = const Value.absent(),
    this.customerFamily = const Value.absent(),
    this.areaId = const Value.absent(),
    this.areaName = const Value.absent(),
    this.address = const Value.absent(),
    this.mobile = const Value.absent(),
    this.mobile2 = const Value.absent(),
    this.getDate = const Value.absent(),
    this.backDate = const Value.absent(),
    this.description = const Value.absent(),
    this.status = const Value.absent(),
    this.needsSync = const Value.absent(),
    this.syncOperation = const Value.absent(),
    this.syncTimestamp = const Value.absent(),
  });
  RequestsTableCompanion.insert({
    this.id = const Value.absent(),
    required int customerId,
    required String customerName,
    required String customerFamily,
    required int areaId,
    required String areaName,
    required String address,
    required String mobile,
    this.mobile2 = const Value.absent(),
    required String getDate,
    this.backDate = const Value.absent(),
    this.description = const Value.absent(),
    required String status,
    this.needsSync = const Value.absent(),
    this.syncOperation = const Value.absent(),
    this.syncTimestamp = const Value.absent(),
  }) : customerId = Value(customerId),
       customerName = Value(customerName),
       customerFamily = Value(customerFamily),
       areaId = Value(areaId),
       areaName = Value(areaName),
       address = Value(address),
       mobile = Value(mobile),
       getDate = Value(getDate),
       status = Value(status);
  static Insertable<RequestsTableData> custom({
    Expression<int>? id,
    Expression<int>? customerId,
    Expression<String>? customerName,
    Expression<String>? customerFamily,
    Expression<int>? areaId,
    Expression<String>? areaName,
    Expression<String>? address,
    Expression<String>? mobile,
    Expression<String>? mobile2,
    Expression<String>? getDate,
    Expression<String>? backDate,
    Expression<String>? description,
    Expression<String>? status,
    Expression<bool>? needsSync,
    Expression<String>? syncOperation,
    Expression<int>? syncTimestamp,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (customerId != null) 'customer_id': customerId,
      if (customerName != null) 'customer_name': customerName,
      if (customerFamily != null) 'customer_family': customerFamily,
      if (areaId != null) 'area_id': areaId,
      if (areaName != null) 'area_name': areaName,
      if (address != null) 'address': address,
      if (mobile != null) 'mobile': mobile,
      if (mobile2 != null) 'mobile2': mobile2,
      if (getDate != null) 'get_date': getDate,
      if (backDate != null) 'back_date': backDate,
      if (description != null) 'description': description,
      if (status != null) 'status': status,
      if (needsSync != null) 'needs_sync': needsSync,
      if (syncOperation != null) 'sync_operation': syncOperation,
      if (syncTimestamp != null) 'sync_timestamp': syncTimestamp,
    });
  }

  RequestsTableCompanion copyWith({
    Value<int>? id,
    Value<int>? customerId,
    Value<String>? customerName,
    Value<String>? customerFamily,
    Value<int>? areaId,
    Value<String>? areaName,
    Value<String>? address,
    Value<String>? mobile,
    Value<String?>? mobile2,
    Value<String>? getDate,
    Value<String?>? backDate,
    Value<String?>? description,
    Value<String>? status,
    Value<bool>? needsSync,
    Value<String>? syncOperation,
    Value<int>? syncTimestamp,
  }) {
    return RequestsTableCompanion(
      id: id ?? this.id,
      customerId: customerId ?? this.customerId,
      customerName: customerName ?? this.customerName,
      customerFamily: customerFamily ?? this.customerFamily,
      areaId: areaId ?? this.areaId,
      areaName: areaName ?? this.areaName,
      address: address ?? this.address,
      mobile: mobile ?? this.mobile,
      mobile2: mobile2 ?? this.mobile2,
      getDate: getDate ?? this.getDate,
      backDate: backDate ?? this.backDate,
      description: description ?? this.description,
      status: status ?? this.status,
      needsSync: needsSync ?? this.needsSync,
      syncOperation: syncOperation ?? this.syncOperation,
      syncTimestamp: syncTimestamp ?? this.syncTimestamp,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (customerId.present) {
      map['customer_id'] = Variable<int>(customerId.value);
    }
    if (customerName.present) {
      map['customer_name'] = Variable<String>(customerName.value);
    }
    if (customerFamily.present) {
      map['customer_family'] = Variable<String>(customerFamily.value);
    }
    if (areaId.present) {
      map['area_id'] = Variable<int>(areaId.value);
    }
    if (areaName.present) {
      map['area_name'] = Variable<String>(areaName.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (mobile.present) {
      map['mobile'] = Variable<String>(mobile.value);
    }
    if (mobile2.present) {
      map['mobile2'] = Variable<String>(mobile2.value);
    }
    if (getDate.present) {
      map['get_date'] = Variable<String>(getDate.value);
    }
    if (backDate.present) {
      map['back_date'] = Variable<String>(backDate.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (needsSync.present) {
      map['needs_sync'] = Variable<bool>(needsSync.value);
    }
    if (syncOperation.present) {
      map['sync_operation'] = Variable<String>(syncOperation.value);
    }
    if (syncTimestamp.present) {
      map['sync_timestamp'] = Variable<int>(syncTimestamp.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RequestsTableCompanion(')
          ..write('id: $id, ')
          ..write('customerId: $customerId, ')
          ..write('customerName: $customerName, ')
          ..write('customerFamily: $customerFamily, ')
          ..write('areaId: $areaId, ')
          ..write('areaName: $areaName, ')
          ..write('address: $address, ')
          ..write('mobile: $mobile, ')
          ..write('mobile2: $mobile2, ')
          ..write('getDate: $getDate, ')
          ..write('backDate: $backDate, ')
          ..write('description: $description, ')
          ..write('status: $status, ')
          ..write('needsSync: $needsSync, ')
          ..write('syncOperation: $syncOperation, ')
          ..write('syncTimestamp: $syncTimestamp')
          ..write(')'))
        .toString();
  }
}

class $OrdersTableTable extends OrdersTable
    with TableInfo<$OrdersTableTable, OrdersTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OrdersTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _customerMeta = const VerificationMeta(
    'customer',
  );
  @override
  late final GeneratedColumn<String> customer = GeneratedColumn<String>(
    'customer',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _getDateMeta = const VerificationMeta(
    'getDate',
  );
  @override
  late final GeneratedColumn<String> getDate = GeneratedColumn<String>(
    'get_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _backDateMeta = const VerificationMeta(
    'backDate',
  );
  @override
  late final GeneratedColumn<String> backDate = GeneratedColumn<String>(
    'back_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _inDriverMeta = const VerificationMeta(
    'inDriver',
  );
  @override
  late final GeneratedColumn<String> inDriver = GeneratedColumn<String>(
    'in_driver',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _outDriverMeta = const VerificationMeta(
    'outDriver',
  );
  @override
  late final GeneratedColumn<String> outDriver = GeneratedColumn<String>(
    'out_driver',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusIdMeta = const VerificationMeta(
    'statusId',
  );
  @override
  late final GeneratedColumn<int> statusId = GeneratedColumn<int>(
    'status_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusNameMeta = const VerificationMeta(
    'statusName',
  );
  @override
  late final GeneratedColumn<String> statusName = GeneratedColumn<String>(
    'status_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payStatusMeta = const VerificationMeta(
    'payStatus',
  );
  @override
  late final GeneratedColumn<bool> payStatus = GeneratedColumn<bool>(
    'pay_status',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pay_status" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _areaIdMeta = const VerificationMeta('areaId');
  @override
  late final GeneratedColumn<int> areaId = GeneratedColumn<int>(
    'area_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _areaNameMeta = const VerificationMeta(
    'areaName',
  );
  @override
  late final GeneratedColumn<String> areaName = GeneratedColumn<String>(
    'area_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('new'),
  );
  static const VerificationMeta _needsSyncMeta = const VerificationMeta(
    'needsSync',
  );
  @override
  late final GeneratedColumn<bool> needsSync = GeneratedColumn<bool>(
    'needs_sync',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("needs_sync" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _syncOperationMeta = const VerificationMeta(
    'syncOperation',
  );
  @override
  late final GeneratedColumn<String> syncOperation = GeneratedColumn<String>(
    'sync_operation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('none'),
  );
  static const VerificationMeta _syncTimestampMeta = const VerificationMeta(
    'syncTimestamp',
  );
  @override
  late final GeneratedColumn<int> syncTimestamp = GeneratedColumn<int>(
    'sync_timestamp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    customer,
    address,
    getDate,
    backDate,
    inDriver,
    outDriver,
    statusId,
    statusName,
    payStatus,
    areaId,
    areaName,
    source,
    needsSync,
    syncOperation,
    syncTimestamp,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'orders';
  @override
  VerificationContext validateIntegrity(
    Insertable<OrdersTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('customer')) {
      context.handle(
        _customerMeta,
        customer.isAcceptableOrUnknown(data['customer']!, _customerMeta),
      );
    } else if (isInserting) {
      context.missing(_customerMeta);
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    } else if (isInserting) {
      context.missing(_addressMeta);
    }
    if (data.containsKey('get_date')) {
      context.handle(
        _getDateMeta,
        getDate.isAcceptableOrUnknown(data['get_date']!, _getDateMeta),
      );
    } else if (isInserting) {
      context.missing(_getDateMeta);
    }
    if (data.containsKey('back_date')) {
      context.handle(
        _backDateMeta,
        backDate.isAcceptableOrUnknown(data['back_date']!, _backDateMeta),
      );
    }
    if (data.containsKey('in_driver')) {
      context.handle(
        _inDriverMeta,
        inDriver.isAcceptableOrUnknown(data['in_driver']!, _inDriverMeta),
      );
    }
    if (data.containsKey('out_driver')) {
      context.handle(
        _outDriverMeta,
        outDriver.isAcceptableOrUnknown(data['out_driver']!, _outDriverMeta),
      );
    }
    if (data.containsKey('status_id')) {
      context.handle(
        _statusIdMeta,
        statusId.isAcceptableOrUnknown(data['status_id']!, _statusIdMeta),
      );
    } else if (isInserting) {
      context.missing(_statusIdMeta);
    }
    if (data.containsKey('status_name')) {
      context.handle(
        _statusNameMeta,
        statusName.isAcceptableOrUnknown(data['status_name']!, _statusNameMeta),
      );
    } else if (isInserting) {
      context.missing(_statusNameMeta);
    }
    if (data.containsKey('pay_status')) {
      context.handle(
        _payStatusMeta,
        payStatus.isAcceptableOrUnknown(data['pay_status']!, _payStatusMeta),
      );
    }
    if (data.containsKey('area_id')) {
      context.handle(
        _areaIdMeta,
        areaId.isAcceptableOrUnknown(data['area_id']!, _areaIdMeta),
      );
    }
    if (data.containsKey('area_name')) {
      context.handle(
        _areaNameMeta,
        areaName.isAcceptableOrUnknown(data['area_name']!, _areaNameMeta),
      );
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    }
    if (data.containsKey('needs_sync')) {
      context.handle(
        _needsSyncMeta,
        needsSync.isAcceptableOrUnknown(data['needs_sync']!, _needsSyncMeta),
      );
    }
    if (data.containsKey('sync_operation')) {
      context.handle(
        _syncOperationMeta,
        syncOperation.isAcceptableOrUnknown(
          data['sync_operation']!,
          _syncOperationMeta,
        ),
      );
    }
    if (data.containsKey('sync_timestamp')) {
      context.handle(
        _syncTimestampMeta,
        syncTimestamp.isAcceptableOrUnknown(
          data['sync_timestamp']!,
          _syncTimestampMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OrdersTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OrdersTableData(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      customer:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}customer'],
          )!,
      address:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}address'],
          )!,
      getDate:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}get_date'],
          )!,
      backDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}back_date'],
      ),
      inDriver: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}in_driver'],
      ),
      outDriver: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}out_driver'],
      ),
      statusId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}status_id'],
          )!,
      statusName:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}status_name'],
          )!,
      payStatus:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}pay_status'],
          )!,
      areaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}area_id'],
      ),
      areaName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}area_name'],
      ),
      source:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}source'],
          )!,
      needsSync:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}needs_sync'],
          )!,
      syncOperation:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}sync_operation'],
          )!,
      syncTimestamp:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}sync_timestamp'],
          )!,
    );
  }

  @override
  $OrdersTableTable createAlias(String alias) {
    return $OrdersTableTable(attachedDatabase, alias);
  }
}

class OrdersTableData extends DataClass implements Insertable<OrdersTableData> {
  final int id;
  final String customer;
  final String address;
  final String getDate;
  final String? backDate;
  final String? inDriver;
  final String? outDriver;
  final int statusId;
  final String statusName;
  final bool payStatus;
  final int? areaId;
  final String? areaName;
  final String source;
  final bool needsSync;
  final String syncOperation;
  final int syncTimestamp;
  const OrdersTableData({
    required this.id,
    required this.customer,
    required this.address,
    required this.getDate,
    this.backDate,
    this.inDriver,
    this.outDriver,
    required this.statusId,
    required this.statusName,
    required this.payStatus,
    this.areaId,
    this.areaName,
    required this.source,
    required this.needsSync,
    required this.syncOperation,
    required this.syncTimestamp,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['customer'] = Variable<String>(customer);
    map['address'] = Variable<String>(address);
    map['get_date'] = Variable<String>(getDate);
    if (!nullToAbsent || backDate != null) {
      map['back_date'] = Variable<String>(backDate);
    }
    if (!nullToAbsent || inDriver != null) {
      map['in_driver'] = Variable<String>(inDriver);
    }
    if (!nullToAbsent || outDriver != null) {
      map['out_driver'] = Variable<String>(outDriver);
    }
    map['status_id'] = Variable<int>(statusId);
    map['status_name'] = Variable<String>(statusName);
    map['pay_status'] = Variable<bool>(payStatus);
    if (!nullToAbsent || areaId != null) {
      map['area_id'] = Variable<int>(areaId);
    }
    if (!nullToAbsent || areaName != null) {
      map['area_name'] = Variable<String>(areaName);
    }
    map['source'] = Variable<String>(source);
    map['needs_sync'] = Variable<bool>(needsSync);
    map['sync_operation'] = Variable<String>(syncOperation);
    map['sync_timestamp'] = Variable<int>(syncTimestamp);
    return map;
  }

  OrdersTableCompanion toCompanion(bool nullToAbsent) {
    return OrdersTableCompanion(
      id: Value(id),
      customer: Value(customer),
      address: Value(address),
      getDate: Value(getDate),
      backDate:
          backDate == null && nullToAbsent
              ? const Value.absent()
              : Value(backDate),
      inDriver:
          inDriver == null && nullToAbsent
              ? const Value.absent()
              : Value(inDriver),
      outDriver:
          outDriver == null && nullToAbsent
              ? const Value.absent()
              : Value(outDriver),
      statusId: Value(statusId),
      statusName: Value(statusName),
      payStatus: Value(payStatus),
      areaId:
          areaId == null && nullToAbsent ? const Value.absent() : Value(areaId),
      areaName:
          areaName == null && nullToAbsent
              ? const Value.absent()
              : Value(areaName),
      source: Value(source),
      needsSync: Value(needsSync),
      syncOperation: Value(syncOperation),
      syncTimestamp: Value(syncTimestamp),
    );
  }

  factory OrdersTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OrdersTableData(
      id: serializer.fromJson<int>(json['id']),
      customer: serializer.fromJson<String>(json['customer']),
      address: serializer.fromJson<String>(json['address']),
      getDate: serializer.fromJson<String>(json['getDate']),
      backDate: serializer.fromJson<String?>(json['backDate']),
      inDriver: serializer.fromJson<String?>(json['inDriver']),
      outDriver: serializer.fromJson<String?>(json['outDriver']),
      statusId: serializer.fromJson<int>(json['statusId']),
      statusName: serializer.fromJson<String>(json['statusName']),
      payStatus: serializer.fromJson<bool>(json['payStatus']),
      areaId: serializer.fromJson<int?>(json['areaId']),
      areaName: serializer.fromJson<String?>(json['areaName']),
      source: serializer.fromJson<String>(json['source']),
      needsSync: serializer.fromJson<bool>(json['needsSync']),
      syncOperation: serializer.fromJson<String>(json['syncOperation']),
      syncTimestamp: serializer.fromJson<int>(json['syncTimestamp']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'customer': serializer.toJson<String>(customer),
      'address': serializer.toJson<String>(address),
      'getDate': serializer.toJson<String>(getDate),
      'backDate': serializer.toJson<String?>(backDate),
      'inDriver': serializer.toJson<String?>(inDriver),
      'outDriver': serializer.toJson<String?>(outDriver),
      'statusId': serializer.toJson<int>(statusId),
      'statusName': serializer.toJson<String>(statusName),
      'payStatus': serializer.toJson<bool>(payStatus),
      'areaId': serializer.toJson<int?>(areaId),
      'areaName': serializer.toJson<String?>(areaName),
      'source': serializer.toJson<String>(source),
      'needsSync': serializer.toJson<bool>(needsSync),
      'syncOperation': serializer.toJson<String>(syncOperation),
      'syncTimestamp': serializer.toJson<int>(syncTimestamp),
    };
  }

  OrdersTableData copyWith({
    int? id,
    String? customer,
    String? address,
    String? getDate,
    Value<String?> backDate = const Value.absent(),
    Value<String?> inDriver = const Value.absent(),
    Value<String?> outDriver = const Value.absent(),
    int? statusId,
    String? statusName,
    bool? payStatus,
    Value<int?> areaId = const Value.absent(),
    Value<String?> areaName = const Value.absent(),
    String? source,
    bool? needsSync,
    String? syncOperation,
    int? syncTimestamp,
  }) => OrdersTableData(
    id: id ?? this.id,
    customer: customer ?? this.customer,
    address: address ?? this.address,
    getDate: getDate ?? this.getDate,
    backDate: backDate.present ? backDate.value : this.backDate,
    inDriver: inDriver.present ? inDriver.value : this.inDriver,
    outDriver: outDriver.present ? outDriver.value : this.outDriver,
    statusId: statusId ?? this.statusId,
    statusName: statusName ?? this.statusName,
    payStatus: payStatus ?? this.payStatus,
    areaId: areaId.present ? areaId.value : this.areaId,
    areaName: areaName.present ? areaName.value : this.areaName,
    source: source ?? this.source,
    needsSync: needsSync ?? this.needsSync,
    syncOperation: syncOperation ?? this.syncOperation,
    syncTimestamp: syncTimestamp ?? this.syncTimestamp,
  );
  OrdersTableData copyWithCompanion(OrdersTableCompanion data) {
    return OrdersTableData(
      id: data.id.present ? data.id.value : this.id,
      customer: data.customer.present ? data.customer.value : this.customer,
      address: data.address.present ? data.address.value : this.address,
      getDate: data.getDate.present ? data.getDate.value : this.getDate,
      backDate: data.backDate.present ? data.backDate.value : this.backDate,
      inDriver: data.inDriver.present ? data.inDriver.value : this.inDriver,
      outDriver: data.outDriver.present ? data.outDriver.value : this.outDriver,
      statusId: data.statusId.present ? data.statusId.value : this.statusId,
      statusName:
          data.statusName.present ? data.statusName.value : this.statusName,
      payStatus: data.payStatus.present ? data.payStatus.value : this.payStatus,
      areaId: data.areaId.present ? data.areaId.value : this.areaId,
      areaName: data.areaName.present ? data.areaName.value : this.areaName,
      source: data.source.present ? data.source.value : this.source,
      needsSync: data.needsSync.present ? data.needsSync.value : this.needsSync,
      syncOperation:
          data.syncOperation.present
              ? data.syncOperation.value
              : this.syncOperation,
      syncTimestamp:
          data.syncTimestamp.present
              ? data.syncTimestamp.value
              : this.syncTimestamp,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OrdersTableData(')
          ..write('id: $id, ')
          ..write('customer: $customer, ')
          ..write('address: $address, ')
          ..write('getDate: $getDate, ')
          ..write('backDate: $backDate, ')
          ..write('inDriver: $inDriver, ')
          ..write('outDriver: $outDriver, ')
          ..write('statusId: $statusId, ')
          ..write('statusName: $statusName, ')
          ..write('payStatus: $payStatus, ')
          ..write('areaId: $areaId, ')
          ..write('areaName: $areaName, ')
          ..write('source: $source, ')
          ..write('needsSync: $needsSync, ')
          ..write('syncOperation: $syncOperation, ')
          ..write('syncTimestamp: $syncTimestamp')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    customer,
    address,
    getDate,
    backDate,
    inDriver,
    outDriver,
    statusId,
    statusName,
    payStatus,
    areaId,
    areaName,
    source,
    needsSync,
    syncOperation,
    syncTimestamp,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OrdersTableData &&
          other.id == this.id &&
          other.customer == this.customer &&
          other.address == this.address &&
          other.getDate == this.getDate &&
          other.backDate == this.backDate &&
          other.inDriver == this.inDriver &&
          other.outDriver == this.outDriver &&
          other.statusId == this.statusId &&
          other.statusName == this.statusName &&
          other.payStatus == this.payStatus &&
          other.areaId == this.areaId &&
          other.areaName == this.areaName &&
          other.source == this.source &&
          other.needsSync == this.needsSync &&
          other.syncOperation == this.syncOperation &&
          other.syncTimestamp == this.syncTimestamp);
}

class OrdersTableCompanion extends UpdateCompanion<OrdersTableData> {
  final Value<int> id;
  final Value<String> customer;
  final Value<String> address;
  final Value<String> getDate;
  final Value<String?> backDate;
  final Value<String?> inDriver;
  final Value<String?> outDriver;
  final Value<int> statusId;
  final Value<String> statusName;
  final Value<bool> payStatus;
  final Value<int?> areaId;
  final Value<String?> areaName;
  final Value<String> source;
  final Value<bool> needsSync;
  final Value<String> syncOperation;
  final Value<int> syncTimestamp;
  const OrdersTableCompanion({
    this.id = const Value.absent(),
    this.customer = const Value.absent(),
    this.address = const Value.absent(),
    this.getDate = const Value.absent(),
    this.backDate = const Value.absent(),
    this.inDriver = const Value.absent(),
    this.outDriver = const Value.absent(),
    this.statusId = const Value.absent(),
    this.statusName = const Value.absent(),
    this.payStatus = const Value.absent(),
    this.areaId = const Value.absent(),
    this.areaName = const Value.absent(),
    this.source = const Value.absent(),
    this.needsSync = const Value.absent(),
    this.syncOperation = const Value.absent(),
    this.syncTimestamp = const Value.absent(),
  });
  OrdersTableCompanion.insert({
    this.id = const Value.absent(),
    required String customer,
    required String address,
    required String getDate,
    this.backDate = const Value.absent(),
    this.inDriver = const Value.absent(),
    this.outDriver = const Value.absent(),
    required int statusId,
    required String statusName,
    this.payStatus = const Value.absent(),
    this.areaId = const Value.absent(),
    this.areaName = const Value.absent(),
    this.source = const Value.absent(),
    this.needsSync = const Value.absent(),
    this.syncOperation = const Value.absent(),
    this.syncTimestamp = const Value.absent(),
  }) : customer = Value(customer),
       address = Value(address),
       getDate = Value(getDate),
       statusId = Value(statusId),
       statusName = Value(statusName);
  static Insertable<OrdersTableData> custom({
    Expression<int>? id,
    Expression<String>? customer,
    Expression<String>? address,
    Expression<String>? getDate,
    Expression<String>? backDate,
    Expression<String>? inDriver,
    Expression<String>? outDriver,
    Expression<int>? statusId,
    Expression<String>? statusName,
    Expression<bool>? payStatus,
    Expression<int>? areaId,
    Expression<String>? areaName,
    Expression<String>? source,
    Expression<bool>? needsSync,
    Expression<String>? syncOperation,
    Expression<int>? syncTimestamp,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (customer != null) 'customer': customer,
      if (address != null) 'address': address,
      if (getDate != null) 'get_date': getDate,
      if (backDate != null) 'back_date': backDate,
      if (inDriver != null) 'in_driver': inDriver,
      if (outDriver != null) 'out_driver': outDriver,
      if (statusId != null) 'status_id': statusId,
      if (statusName != null) 'status_name': statusName,
      if (payStatus != null) 'pay_status': payStatus,
      if (areaId != null) 'area_id': areaId,
      if (areaName != null) 'area_name': areaName,
      if (source != null) 'source': source,
      if (needsSync != null) 'needs_sync': needsSync,
      if (syncOperation != null) 'sync_operation': syncOperation,
      if (syncTimestamp != null) 'sync_timestamp': syncTimestamp,
    });
  }

  OrdersTableCompanion copyWith({
    Value<int>? id,
    Value<String>? customer,
    Value<String>? address,
    Value<String>? getDate,
    Value<String?>? backDate,
    Value<String?>? inDriver,
    Value<String?>? outDriver,
    Value<int>? statusId,
    Value<String>? statusName,
    Value<bool>? payStatus,
    Value<int?>? areaId,
    Value<String?>? areaName,
    Value<String>? source,
    Value<bool>? needsSync,
    Value<String>? syncOperation,
    Value<int>? syncTimestamp,
  }) {
    return OrdersTableCompanion(
      id: id ?? this.id,
      customer: customer ?? this.customer,
      address: address ?? this.address,
      getDate: getDate ?? this.getDate,
      backDate: backDate ?? this.backDate,
      inDriver: inDriver ?? this.inDriver,
      outDriver: outDriver ?? this.outDriver,
      statusId: statusId ?? this.statusId,
      statusName: statusName ?? this.statusName,
      payStatus: payStatus ?? this.payStatus,
      areaId: areaId ?? this.areaId,
      areaName: areaName ?? this.areaName,
      source: source ?? this.source,
      needsSync: needsSync ?? this.needsSync,
      syncOperation: syncOperation ?? this.syncOperation,
      syncTimestamp: syncTimestamp ?? this.syncTimestamp,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (customer.present) {
      map['customer'] = Variable<String>(customer.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (getDate.present) {
      map['get_date'] = Variable<String>(getDate.value);
    }
    if (backDate.present) {
      map['back_date'] = Variable<String>(backDate.value);
    }
    if (inDriver.present) {
      map['in_driver'] = Variable<String>(inDriver.value);
    }
    if (outDriver.present) {
      map['out_driver'] = Variable<String>(outDriver.value);
    }
    if (statusId.present) {
      map['status_id'] = Variable<int>(statusId.value);
    }
    if (statusName.present) {
      map['status_name'] = Variable<String>(statusName.value);
    }
    if (payStatus.present) {
      map['pay_status'] = Variable<bool>(payStatus.value);
    }
    if (areaId.present) {
      map['area_id'] = Variable<int>(areaId.value);
    }
    if (areaName.present) {
      map['area_name'] = Variable<String>(areaName.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (needsSync.present) {
      map['needs_sync'] = Variable<bool>(needsSync.value);
    }
    if (syncOperation.present) {
      map['sync_operation'] = Variable<String>(syncOperation.value);
    }
    if (syncTimestamp.present) {
      map['sync_timestamp'] = Variable<int>(syncTimestamp.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OrdersTableCompanion(')
          ..write('id: $id, ')
          ..write('customer: $customer, ')
          ..write('address: $address, ')
          ..write('getDate: $getDate, ')
          ..write('backDate: $backDate, ')
          ..write('inDriver: $inDriver, ')
          ..write('outDriver: $outDriver, ')
          ..write('statusId: $statusId, ')
          ..write('statusName: $statusName, ')
          ..write('payStatus: $payStatus, ')
          ..write('areaId: $areaId, ')
          ..write('areaName: $areaName, ')
          ..write('source: $source, ')
          ..write('needsSync: $needsSync, ')
          ..write('syncOperation: $syncOperation, ')
          ..write('syncTimestamp: $syncTimestamp')
          ..write(')'))
        .toString();
  }
}

class $AreasTableTable extends AreasTable
    with TableInfo<$AreasTableTable, AreasTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AreasTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _parentIdMeta = const VerificationMeta(
    'parentId',
  );
  @override
  late final GeneratedColumn<int> parentId = GeneratedColumn<int>(
    'parent_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _parentNameMeta = const VerificationMeta(
    'parentName',
  );
  @override
  late final GeneratedColumn<String> parentName = GeneratedColumn<String>(
    'parent_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _needsSyncMeta = const VerificationMeta(
    'needsSync',
  );
  @override
  late final GeneratedColumn<bool> needsSync = GeneratedColumn<bool>(
    'needs_sync',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("needs_sync" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _syncOperationMeta = const VerificationMeta(
    'syncOperation',
  );
  @override
  late final GeneratedColumn<String> syncOperation = GeneratedColumn<String>(
    'sync_operation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('none'),
  );
  static const VerificationMeta _syncTimestampMeta = const VerificationMeta(
    'syncTimestamp',
  );
  @override
  late final GeneratedColumn<int> syncTimestamp = GeneratedColumn<int>(
    'sync_timestamp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    parentId,
    parentName,
    needsSync,
    syncOperation,
    syncTimestamp,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'areas';
  @override
  VerificationContext validateIntegrity(
    Insertable<AreasTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('parent_id')) {
      context.handle(
        _parentIdMeta,
        parentId.isAcceptableOrUnknown(data['parent_id']!, _parentIdMeta),
      );
    }
    if (data.containsKey('parent_name')) {
      context.handle(
        _parentNameMeta,
        parentName.isAcceptableOrUnknown(data['parent_name']!, _parentNameMeta),
      );
    }
    if (data.containsKey('needs_sync')) {
      context.handle(
        _needsSyncMeta,
        needsSync.isAcceptableOrUnknown(data['needs_sync']!, _needsSyncMeta),
      );
    }
    if (data.containsKey('sync_operation')) {
      context.handle(
        _syncOperationMeta,
        syncOperation.isAcceptableOrUnknown(
          data['sync_operation']!,
          _syncOperationMeta,
        ),
      );
    }
    if (data.containsKey('sync_timestamp')) {
      context.handle(
        _syncTimestampMeta,
        syncTimestamp.isAcceptableOrUnknown(
          data['sync_timestamp']!,
          _syncTimestampMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AreasTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AreasTableData(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      name:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}name'],
          )!,
      parentId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}parent_id'],
      ),
      parentName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parent_name'],
      ),
      needsSync:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}needs_sync'],
          )!,
      syncOperation:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}sync_operation'],
          )!,
      syncTimestamp:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}sync_timestamp'],
          )!,
    );
  }

  @override
  $AreasTableTable createAlias(String alias) {
    return $AreasTableTable(attachedDatabase, alias);
  }
}

class AreasTableData extends DataClass implements Insertable<AreasTableData> {
  final int id;
  final String name;
  final int? parentId;
  final String? parentName;
  final bool needsSync;
  final String syncOperation;
  final int syncTimestamp;
  const AreasTableData({
    required this.id,
    required this.name,
    this.parentId,
    this.parentName,
    required this.needsSync,
    required this.syncOperation,
    required this.syncTimestamp,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || parentId != null) {
      map['parent_id'] = Variable<int>(parentId);
    }
    if (!nullToAbsent || parentName != null) {
      map['parent_name'] = Variable<String>(parentName);
    }
    map['needs_sync'] = Variable<bool>(needsSync);
    map['sync_operation'] = Variable<String>(syncOperation);
    map['sync_timestamp'] = Variable<int>(syncTimestamp);
    return map;
  }

  AreasTableCompanion toCompanion(bool nullToAbsent) {
    return AreasTableCompanion(
      id: Value(id),
      name: Value(name),
      parentId:
          parentId == null && nullToAbsent
              ? const Value.absent()
              : Value(parentId),
      parentName:
          parentName == null && nullToAbsent
              ? const Value.absent()
              : Value(parentName),
      needsSync: Value(needsSync),
      syncOperation: Value(syncOperation),
      syncTimestamp: Value(syncTimestamp),
    );
  }

  factory AreasTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AreasTableData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      parentId: serializer.fromJson<int?>(json['parentId']),
      parentName: serializer.fromJson<String?>(json['parentName']),
      needsSync: serializer.fromJson<bool>(json['needsSync']),
      syncOperation: serializer.fromJson<String>(json['syncOperation']),
      syncTimestamp: serializer.fromJson<int>(json['syncTimestamp']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'parentId': serializer.toJson<int?>(parentId),
      'parentName': serializer.toJson<String?>(parentName),
      'needsSync': serializer.toJson<bool>(needsSync),
      'syncOperation': serializer.toJson<String>(syncOperation),
      'syncTimestamp': serializer.toJson<int>(syncTimestamp),
    };
  }

  AreasTableData copyWith({
    int? id,
    String? name,
    Value<int?> parentId = const Value.absent(),
    Value<String?> parentName = const Value.absent(),
    bool? needsSync,
    String? syncOperation,
    int? syncTimestamp,
  }) => AreasTableData(
    id: id ?? this.id,
    name: name ?? this.name,
    parentId: parentId.present ? parentId.value : this.parentId,
    parentName: parentName.present ? parentName.value : this.parentName,
    needsSync: needsSync ?? this.needsSync,
    syncOperation: syncOperation ?? this.syncOperation,
    syncTimestamp: syncTimestamp ?? this.syncTimestamp,
  );
  AreasTableData copyWithCompanion(AreasTableCompanion data) {
    return AreasTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      parentId: data.parentId.present ? data.parentId.value : this.parentId,
      parentName:
          data.parentName.present ? data.parentName.value : this.parentName,
      needsSync: data.needsSync.present ? data.needsSync.value : this.needsSync,
      syncOperation:
          data.syncOperation.present
              ? data.syncOperation.value
              : this.syncOperation,
      syncTimestamp:
          data.syncTimestamp.present
              ? data.syncTimestamp.value
              : this.syncTimestamp,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AreasTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('parentId: $parentId, ')
          ..write('parentName: $parentName, ')
          ..write('needsSync: $needsSync, ')
          ..write('syncOperation: $syncOperation, ')
          ..write('syncTimestamp: $syncTimestamp')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    parentId,
    parentName,
    needsSync,
    syncOperation,
    syncTimestamp,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AreasTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.parentId == this.parentId &&
          other.parentName == this.parentName &&
          other.needsSync == this.needsSync &&
          other.syncOperation == this.syncOperation &&
          other.syncTimestamp == this.syncTimestamp);
}

class AreasTableCompanion extends UpdateCompanion<AreasTableData> {
  final Value<int> id;
  final Value<String> name;
  final Value<int?> parentId;
  final Value<String?> parentName;
  final Value<bool> needsSync;
  final Value<String> syncOperation;
  final Value<int> syncTimestamp;
  const AreasTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.parentId = const Value.absent(),
    this.parentName = const Value.absent(),
    this.needsSync = const Value.absent(),
    this.syncOperation = const Value.absent(),
    this.syncTimestamp = const Value.absent(),
  });
  AreasTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    this.parentId = const Value.absent(),
    this.parentName = const Value.absent(),
    this.needsSync = const Value.absent(),
    this.syncOperation = const Value.absent(),
    this.syncTimestamp = const Value.absent(),
  }) : name = Value(name);
  static Insertable<AreasTableData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? parentId,
    Expression<String>? parentName,
    Expression<bool>? needsSync,
    Expression<String>? syncOperation,
    Expression<int>? syncTimestamp,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (parentId != null) 'parent_id': parentId,
      if (parentName != null) 'parent_name': parentName,
      if (needsSync != null) 'needs_sync': needsSync,
      if (syncOperation != null) 'sync_operation': syncOperation,
      if (syncTimestamp != null) 'sync_timestamp': syncTimestamp,
    });
  }

  AreasTableCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int?>? parentId,
    Value<String?>? parentName,
    Value<bool>? needsSync,
    Value<String>? syncOperation,
    Value<int>? syncTimestamp,
  }) {
    return AreasTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      parentId: parentId ?? this.parentId,
      parentName: parentName ?? this.parentName,
      needsSync: needsSync ?? this.needsSync,
      syncOperation: syncOperation ?? this.syncOperation,
      syncTimestamp: syncTimestamp ?? this.syncTimestamp,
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
    if (parentId.present) {
      map['parent_id'] = Variable<int>(parentId.value);
    }
    if (parentName.present) {
      map['parent_name'] = Variable<String>(parentName.value);
    }
    if (needsSync.present) {
      map['needs_sync'] = Variable<bool>(needsSync.value);
    }
    if (syncOperation.present) {
      map['sync_operation'] = Variable<String>(syncOperation.value);
    }
    if (syncTimestamp.present) {
      map['sync_timestamp'] = Variable<int>(syncTimestamp.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AreasTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('parentId: $parentId, ')
          ..write('parentName: $parentName, ')
          ..write('needsSync: $needsSync, ')
          ..write('syncOperation: $syncOperation, ')
          ..write('syncTimestamp: $syncTimestamp')
          ..write(')'))
        .toString();
  }
}

class $ServicesTableTable extends ServicesTable
    with TableInfo<$ServicesTableTable, ServicesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ServicesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<int> price = GeneratedColumn<int>(
    'price',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _inputModeMeta = const VerificationMeta(
    'inputMode',
  );
  @override
  late final GeneratedColumn<String> inputMode = GeneratedColumn<String>(
    'input_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('count'),
  );
  static const VerificationMeta _needsSyncMeta = const VerificationMeta(
    'needsSync',
  );
  @override
  late final GeneratedColumn<bool> needsSync = GeneratedColumn<bool>(
    'needs_sync',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("needs_sync" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _syncOperationMeta = const VerificationMeta(
    'syncOperation',
  );
  @override
  late final GeneratedColumn<String> syncOperation = GeneratedColumn<String>(
    'sync_operation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('none'),
  );
  static const VerificationMeta _syncTimestampMeta = const VerificationMeta(
    'syncTimestamp',
  );
  @override
  late final GeneratedColumn<int> syncTimestamp = GeneratedColumn<int>(
    'sync_timestamp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    price,
    inputMode,
    needsSync,
    syncOperation,
    syncTimestamp,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'services';
  @override
  VerificationContext validateIntegrity(
    Insertable<ServicesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('price')) {
      context.handle(
        _priceMeta,
        price.isAcceptableOrUnknown(data['price']!, _priceMeta),
      );
    } else if (isInserting) {
      context.missing(_priceMeta);
    }
    if (data.containsKey('input_mode')) {
      context.handle(
        _inputModeMeta,
        inputMode.isAcceptableOrUnknown(data['input_mode']!, _inputModeMeta),
      );
    }
    if (data.containsKey('needs_sync')) {
      context.handle(
        _needsSyncMeta,
        needsSync.isAcceptableOrUnknown(data['needs_sync']!, _needsSyncMeta),
      );
    }
    if (data.containsKey('sync_operation')) {
      context.handle(
        _syncOperationMeta,
        syncOperation.isAcceptableOrUnknown(
          data['sync_operation']!,
          _syncOperationMeta,
        ),
      );
    }
    if (data.containsKey('sync_timestamp')) {
      context.handle(
        _syncTimestampMeta,
        syncTimestamp.isAcceptableOrUnknown(
          data['sync_timestamp']!,
          _syncTimestampMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ServicesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ServicesTableData(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      name:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}name'],
          )!,
      price:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}price'],
          )!,
      inputMode:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}input_mode'],
          )!,
      needsSync:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}needs_sync'],
          )!,
      syncOperation:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}sync_operation'],
          )!,
      syncTimestamp:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}sync_timestamp'],
          )!,
    );
  }

  @override
  $ServicesTableTable createAlias(String alias) {
    return $ServicesTableTable(attachedDatabase, alias);
  }
}

class ServicesTableData extends DataClass
    implements Insertable<ServicesTableData> {
  final int id;
  final String name;
  final int price;
  final String inputMode;
  final bool needsSync;
  final String syncOperation;
  final int syncTimestamp;
  const ServicesTableData({
    required this.id,
    required this.name,
    required this.price,
    required this.inputMode,
    required this.needsSync,
    required this.syncOperation,
    required this.syncTimestamp,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['price'] = Variable<int>(price);
    map['input_mode'] = Variable<String>(inputMode);
    map['needs_sync'] = Variable<bool>(needsSync);
    map['sync_operation'] = Variable<String>(syncOperation);
    map['sync_timestamp'] = Variable<int>(syncTimestamp);
    return map;
  }

  ServicesTableCompanion toCompanion(bool nullToAbsent) {
    return ServicesTableCompanion(
      id: Value(id),
      name: Value(name),
      price: Value(price),
      inputMode: Value(inputMode),
      needsSync: Value(needsSync),
      syncOperation: Value(syncOperation),
      syncTimestamp: Value(syncTimestamp),
    );
  }

  factory ServicesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ServicesTableData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      price: serializer.fromJson<int>(json['price']),
      inputMode: serializer.fromJson<String>(json['inputMode']),
      needsSync: serializer.fromJson<bool>(json['needsSync']),
      syncOperation: serializer.fromJson<String>(json['syncOperation']),
      syncTimestamp: serializer.fromJson<int>(json['syncTimestamp']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'price': serializer.toJson<int>(price),
      'inputMode': serializer.toJson<String>(inputMode),
      'needsSync': serializer.toJson<bool>(needsSync),
      'syncOperation': serializer.toJson<String>(syncOperation),
      'syncTimestamp': serializer.toJson<int>(syncTimestamp),
    };
  }

  ServicesTableData copyWith({
    int? id,
    String? name,
    int? price,
    String? inputMode,
    bool? needsSync,
    String? syncOperation,
    int? syncTimestamp,
  }) => ServicesTableData(
    id: id ?? this.id,
    name: name ?? this.name,
    price: price ?? this.price,
    inputMode: inputMode ?? this.inputMode,
    needsSync: needsSync ?? this.needsSync,
    syncOperation: syncOperation ?? this.syncOperation,
    syncTimestamp: syncTimestamp ?? this.syncTimestamp,
  );
  ServicesTableData copyWithCompanion(ServicesTableCompanion data) {
    return ServicesTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      price: data.price.present ? data.price.value : this.price,
      inputMode: data.inputMode.present ? data.inputMode.value : this.inputMode,
      needsSync: data.needsSync.present ? data.needsSync.value : this.needsSync,
      syncOperation:
          data.syncOperation.present
              ? data.syncOperation.value
              : this.syncOperation,
      syncTimestamp:
          data.syncTimestamp.present
              ? data.syncTimestamp.value
              : this.syncTimestamp,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ServicesTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('price: $price, ')
          ..write('inputMode: $inputMode, ')
          ..write('needsSync: $needsSync, ')
          ..write('syncOperation: $syncOperation, ')
          ..write('syncTimestamp: $syncTimestamp')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    price,
    inputMode,
    needsSync,
    syncOperation,
    syncTimestamp,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ServicesTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.price == this.price &&
          other.inputMode == this.inputMode &&
          other.needsSync == this.needsSync &&
          other.syncOperation == this.syncOperation &&
          other.syncTimestamp == this.syncTimestamp);
}

class ServicesTableCompanion extends UpdateCompanion<ServicesTableData> {
  final Value<int> id;
  final Value<String> name;
  final Value<int> price;
  final Value<String> inputMode;
  final Value<bool> needsSync;
  final Value<String> syncOperation;
  final Value<int> syncTimestamp;
  const ServicesTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.price = const Value.absent(),
    this.inputMode = const Value.absent(),
    this.needsSync = const Value.absent(),
    this.syncOperation = const Value.absent(),
    this.syncTimestamp = const Value.absent(),
  });
  ServicesTableCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required int price,
    this.inputMode = const Value.absent(),
    this.needsSync = const Value.absent(),
    this.syncOperation = const Value.absent(),
    this.syncTimestamp = const Value.absent(),
  }) : name = Value(name),
       price = Value(price);
  static Insertable<ServicesTableData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<int>? price,
    Expression<String>? inputMode,
    Expression<bool>? needsSync,
    Expression<String>? syncOperation,
    Expression<int>? syncTimestamp,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (price != null) 'price': price,
      if (inputMode != null) 'input_mode': inputMode,
      if (needsSync != null) 'needs_sync': needsSync,
      if (syncOperation != null) 'sync_operation': syncOperation,
      if (syncTimestamp != null) 'sync_timestamp': syncTimestamp,
    });
  }

  ServicesTableCompanion copyWith({
    Value<int>? id,
    Value<String>? name,
    Value<int>? price,
    Value<String>? inputMode,
    Value<bool>? needsSync,
    Value<String>? syncOperation,
    Value<int>? syncTimestamp,
  }) {
    return ServicesTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      inputMode: inputMode ?? this.inputMode,
      needsSync: needsSync ?? this.needsSync,
      syncOperation: syncOperation ?? this.syncOperation,
      syncTimestamp: syncTimestamp ?? this.syncTimestamp,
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
    if (price.present) {
      map['price'] = Variable<int>(price.value);
    }
    if (inputMode.present) {
      map['input_mode'] = Variable<String>(inputMode.value);
    }
    if (needsSync.present) {
      map['needs_sync'] = Variable<bool>(needsSync.value);
    }
    if (syncOperation.present) {
      map['sync_operation'] = Variable<String>(syncOperation.value);
    }
    if (syncTimestamp.present) {
      map['sync_timestamp'] = Variable<int>(syncTimestamp.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ServicesTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('price: $price, ')
          ..write('inputMode: $inputMode, ')
          ..write('needsSync: $needsSync, ')
          ..write('syncOperation: $syncOperation, ')
          ..write('syncTimestamp: $syncTimestamp')
          ..write(')'))
        .toString();
  }
}

class $OrderServicesTableTable extends OrderServicesTable
    with TableInfo<$OrderServicesTableTable, OrderServicesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OrderServicesTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _orderIdMeta = const VerificationMeta(
    'orderId',
  );
  @override
  late final GeneratedColumn<int> orderId = GeneratedColumn<int>(
    'order_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _serviceIdMeta = const VerificationMeta(
    'serviceId',
  );
  @override
  late final GeneratedColumn<int> serviceId = GeneratedColumn<int>(
    'service_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _countMeta = const VerificationMeta('count');
  @override
  late final GeneratedColumn<int> count = GeneratedColumn<int>(
    'count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _serviceNameMeta = const VerificationMeta(
    'serviceName',
  );
  @override
  late final GeneratedColumn<String> serviceName = GeneratedColumn<String>(
    'service_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    orderId,
    serviceId,
    count,
    description,
    serviceName,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'order_services_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<OrderServicesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('order_id')) {
      context.handle(
        _orderIdMeta,
        orderId.isAcceptableOrUnknown(data['order_id']!, _orderIdMeta),
      );
    } else if (isInserting) {
      context.missing(_orderIdMeta);
    }
    if (data.containsKey('service_id')) {
      context.handle(
        _serviceIdMeta,
        serviceId.isAcceptableOrUnknown(data['service_id']!, _serviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_serviceIdMeta);
    }
    if (data.containsKey('count')) {
      context.handle(
        _countMeta,
        count.isAcceptableOrUnknown(data['count']!, _countMeta),
      );
    } else if (isInserting) {
      context.missing(_countMeta);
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
    if (data.containsKey('service_name')) {
      context.handle(
        _serviceNameMeta,
        serviceName.isAcceptableOrUnknown(
          data['service_name']!,
          _serviceNameMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OrderServicesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OrderServicesTableData(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      orderId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}order_id'],
          )!,
      serviceId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}service_id'],
          )!,
      count:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}count'],
          )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      serviceName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}service_name'],
      ),
    );
  }

  @override
  $OrderServicesTableTable createAlias(String alias) {
    return $OrderServicesTableTable(attachedDatabase, alias);
  }
}

class OrderServicesTableData extends DataClass
    implements Insertable<OrderServicesTableData> {
  final int id;
  final int orderId;
  final int serviceId;
  final int count;
  final String? description;
  final String? serviceName;
  const OrderServicesTableData({
    required this.id,
    required this.orderId,
    required this.serviceId,
    required this.count,
    this.description,
    this.serviceName,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['order_id'] = Variable<int>(orderId);
    map['service_id'] = Variable<int>(serviceId);
    map['count'] = Variable<int>(count);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || serviceName != null) {
      map['service_name'] = Variable<String>(serviceName);
    }
    return map;
  }

  OrderServicesTableCompanion toCompanion(bool nullToAbsent) {
    return OrderServicesTableCompanion(
      id: Value(id),
      orderId: Value(orderId),
      serviceId: Value(serviceId),
      count: Value(count),
      description:
          description == null && nullToAbsent
              ? const Value.absent()
              : Value(description),
      serviceName:
          serviceName == null && nullToAbsent
              ? const Value.absent()
              : Value(serviceName),
    );
  }

  factory OrderServicesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OrderServicesTableData(
      id: serializer.fromJson<int>(json['id']),
      orderId: serializer.fromJson<int>(json['orderId']),
      serviceId: serializer.fromJson<int>(json['serviceId']),
      count: serializer.fromJson<int>(json['count']),
      description: serializer.fromJson<String?>(json['description']),
      serviceName: serializer.fromJson<String?>(json['serviceName']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'orderId': serializer.toJson<int>(orderId),
      'serviceId': serializer.toJson<int>(serviceId),
      'count': serializer.toJson<int>(count),
      'description': serializer.toJson<String?>(description),
      'serviceName': serializer.toJson<String?>(serviceName),
    };
  }

  OrderServicesTableData copyWith({
    int? id,
    int? orderId,
    int? serviceId,
    int? count,
    Value<String?> description = const Value.absent(),
    Value<String?> serviceName = const Value.absent(),
  }) => OrderServicesTableData(
    id: id ?? this.id,
    orderId: orderId ?? this.orderId,
    serviceId: serviceId ?? this.serviceId,
    count: count ?? this.count,
    description: description.present ? description.value : this.description,
    serviceName: serviceName.present ? serviceName.value : this.serviceName,
  );
  OrderServicesTableData copyWithCompanion(OrderServicesTableCompanion data) {
    return OrderServicesTableData(
      id: data.id.present ? data.id.value : this.id,
      orderId: data.orderId.present ? data.orderId.value : this.orderId,
      serviceId: data.serviceId.present ? data.serviceId.value : this.serviceId,
      count: data.count.present ? data.count.value : this.count,
      description:
          data.description.present ? data.description.value : this.description,
      serviceName:
          data.serviceName.present ? data.serviceName.value : this.serviceName,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OrderServicesTableData(')
          ..write('id: $id, ')
          ..write('orderId: $orderId, ')
          ..write('serviceId: $serviceId, ')
          ..write('count: $count, ')
          ..write('description: $description, ')
          ..write('serviceName: $serviceName')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, orderId, serviceId, count, description, serviceName);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OrderServicesTableData &&
          other.id == this.id &&
          other.orderId == this.orderId &&
          other.serviceId == this.serviceId &&
          other.count == this.count &&
          other.description == this.description &&
          other.serviceName == this.serviceName);
}

class OrderServicesTableCompanion
    extends UpdateCompanion<OrderServicesTableData> {
  final Value<int> id;
  final Value<int> orderId;
  final Value<int> serviceId;
  final Value<int> count;
  final Value<String?> description;
  final Value<String?> serviceName;
  const OrderServicesTableCompanion({
    this.id = const Value.absent(),
    this.orderId = const Value.absent(),
    this.serviceId = const Value.absent(),
    this.count = const Value.absent(),
    this.description = const Value.absent(),
    this.serviceName = const Value.absent(),
  });
  OrderServicesTableCompanion.insert({
    this.id = const Value.absent(),
    required int orderId,
    required int serviceId,
    required int count,
    this.description = const Value.absent(),
    this.serviceName = const Value.absent(),
  }) : orderId = Value(orderId),
       serviceId = Value(serviceId),
       count = Value(count);
  static Insertable<OrderServicesTableData> custom({
    Expression<int>? id,
    Expression<int>? orderId,
    Expression<int>? serviceId,
    Expression<int>? count,
    Expression<String>? description,
    Expression<String>? serviceName,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (orderId != null) 'order_id': orderId,
      if (serviceId != null) 'service_id': serviceId,
      if (count != null) 'count': count,
      if (description != null) 'description': description,
      if (serviceName != null) 'service_name': serviceName,
    });
  }

  OrderServicesTableCompanion copyWith({
    Value<int>? id,
    Value<int>? orderId,
    Value<int>? serviceId,
    Value<int>? count,
    Value<String?>? description,
    Value<String?>? serviceName,
  }) {
    return OrderServicesTableCompanion(
      id: id ?? this.id,
      orderId: orderId ?? this.orderId,
      serviceId: serviceId ?? this.serviceId,
      count: count ?? this.count,
      description: description ?? this.description,
      serviceName: serviceName ?? this.serviceName,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (orderId.present) {
      map['order_id'] = Variable<int>(orderId.value);
    }
    if (serviceId.present) {
      map['service_id'] = Variable<int>(serviceId.value);
    }
    if (count.present) {
      map['count'] = Variable<int>(count.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (serviceName.present) {
      map['service_name'] = Variable<String>(serviceName.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OrderServicesTableCompanion(')
          ..write('id: $id, ')
          ..write('orderId: $orderId, ')
          ..write('serviceId: $serviceId, ')
          ..write('count: $count, ')
          ..write('description: $description, ')
          ..write('serviceName: $serviceName')
          ..write(')'))
        .toString();
  }
}

class $OfflineOrdersTableTable extends OfflineOrdersTable
    with TableInfo<$OfflineOrdersTableTable, OfflineOrdersTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OfflineOrdersTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _customerNameMeta = const VerificationMeta(
    'customerName',
  );
  @override
  late final GeneratedColumn<String> customerName = GeneratedColumn<String>(
    'customer_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _customerFamilyMeta = const VerificationMeta(
    'customerFamily',
  );
  @override
  late final GeneratedColumn<String> customerFamily = GeneratedColumn<String>(
    'customer_family',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _customerMobileMeta = const VerificationMeta(
    'customerMobile',
  );
  @override
  late final GeneratedColumn<String> customerMobile = GeneratedColumn<String>(
    'customer_mobile',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _customerMobile2Meta = const VerificationMeta(
    'customerMobile2',
  );
  @override
  late final GeneratedColumn<String> customerMobile2 = GeneratedColumn<String>(
    'customer_mobile2',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _areaIdMeta = const VerificationMeta('areaId');
  @override
  late final GeneratedColumn<int> areaId = GeneratedColumn<int>(
    'area_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _areaNameMeta = const VerificationMeta(
    'areaName',
  );
  @override
  late final GeneratedColumn<String> areaName = GeneratedColumn<String>(
    'area_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _receiveDateMeta = const VerificationMeta(
    'receiveDate',
  );
  @override
  late final GeneratedColumn<String> receiveDate = GeneratedColumn<String>(
    'receive_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payStatusMeta = const VerificationMeta(
    'payStatus',
  );
  @override
  late final GeneratedColumn<bool> payStatus = GeneratedColumn<bool>(
    'pay_status',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pay_status" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<String> latitude = GeneratedColumn<String>(
    'latitude',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<String> longitude = GeneratedColumn<String>(
    'longitude',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _shippingCostMeta = const VerificationMeta(
    'shippingCost',
  );
  @override
  late final GeneratedColumn<int> shippingCost = GeneratedColumn<int>(
    'shipping_cost',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _discountMeta = const VerificationMeta(
    'discount',
  );
  @override
  late final GeneratedColumn<int> discount = GeneratedColumn<int>(
    'discount',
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
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _requestIdMeta = const VerificationMeta(
    'requestId',
  );
  @override
  late final GeneratedColumn<String> requestId = GeneratedColumn<String>(
    'request_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _serverOrderIdMeta = const VerificationMeta(
    'serverOrderId',
  );
  @override
  late final GeneratedColumn<int> serverOrderId = GeneratedColumn<int>(
    'server_order_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _totalPriceMeta = const VerificationMeta(
    'totalPrice',
  );
  @override
  late final GeneratedColumn<int> totalPrice = GeneratedColumn<int>(
    'total_price',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _payPriceMeta = const VerificationMeta(
    'payPrice',
  );
  @override
  late final GeneratedColumn<int> payPrice = GeneratedColumn<int>(
    'pay_price',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _transPriceMeta = const VerificationMeta(
    'transPrice',
  );
  @override
  late final GeneratedColumn<int> transPrice = GeneratedColumn<int>(
    'trans_price',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _serverStatusMeta = const VerificationMeta(
    'serverStatus',
  );
  @override
  late final GeneratedColumn<String> serverStatus = GeneratedColumn<String>(
    'server_status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _serverStatusIdMeta = const VerificationMeta(
    'serverStatusId',
  );
  @override
  late final GeneratedColumn<int> serverStatusId = GeneratedColumn<int>(
    'server_status_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncedAtMeta = const VerificationMeta(
    'syncedAt',
  );
  @override
  late final GeneratedColumn<String> syncedAt = GeneratedColumn<String>(
    'synced_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isSyncedMeta = const VerificationMeta(
    'isSynced',
  );
  @override
  late final GeneratedColumn<bool> isSynced = GeneratedColumn<bool>(
    'is_synced',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_synced" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    customerName,
    customerFamily,
    customerMobile,
    customerMobile2,
    address,
    areaId,
    areaName,
    receiveDate,
    payStatus,
    latitude,
    longitude,
    shippingCost,
    discount,
    createdAt,
    requestId,
    serverOrderId,
    totalPrice,
    payPrice,
    transPrice,
    serverStatus,
    serverStatusId,
    syncedAt,
    isSynced,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'offline_orders';
  @override
  VerificationContext validateIntegrity(
    Insertable<OfflineOrdersTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('customer_name')) {
      context.handle(
        _customerNameMeta,
        customerName.isAcceptableOrUnknown(
          data['customer_name']!,
          _customerNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_customerNameMeta);
    }
    if (data.containsKey('customer_family')) {
      context.handle(
        _customerFamilyMeta,
        customerFamily.isAcceptableOrUnknown(
          data['customer_family']!,
          _customerFamilyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_customerFamilyMeta);
    }
    if (data.containsKey('customer_mobile')) {
      context.handle(
        _customerMobileMeta,
        customerMobile.isAcceptableOrUnknown(
          data['customer_mobile']!,
          _customerMobileMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_customerMobileMeta);
    }
    if (data.containsKey('customer_mobile2')) {
      context.handle(
        _customerMobile2Meta,
        customerMobile2.isAcceptableOrUnknown(
          data['customer_mobile2']!,
          _customerMobile2Meta,
        ),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    } else if (isInserting) {
      context.missing(_addressMeta);
    }
    if (data.containsKey('area_id')) {
      context.handle(
        _areaIdMeta,
        areaId.isAcceptableOrUnknown(data['area_id']!, _areaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_areaIdMeta);
    }
    if (data.containsKey('area_name')) {
      context.handle(
        _areaNameMeta,
        areaName.isAcceptableOrUnknown(data['area_name']!, _areaNameMeta),
      );
    }
    if (data.containsKey('receive_date')) {
      context.handle(
        _receiveDateMeta,
        receiveDate.isAcceptableOrUnknown(
          data['receive_date']!,
          _receiveDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_receiveDateMeta);
    }
    if (data.containsKey('pay_status')) {
      context.handle(
        _payStatusMeta,
        payStatus.isAcceptableOrUnknown(data['pay_status']!, _payStatusMeta),
      );
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    }
    if (data.containsKey('shipping_cost')) {
      context.handle(
        _shippingCostMeta,
        shippingCost.isAcceptableOrUnknown(
          data['shipping_cost']!,
          _shippingCostMeta,
        ),
      );
    }
    if (data.containsKey('discount')) {
      context.handle(
        _discountMeta,
        discount.isAcceptableOrUnknown(data['discount']!, _discountMeta),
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
    if (data.containsKey('request_id')) {
      context.handle(
        _requestIdMeta,
        requestId.isAcceptableOrUnknown(data['request_id']!, _requestIdMeta),
      );
    }
    if (data.containsKey('server_order_id')) {
      context.handle(
        _serverOrderIdMeta,
        serverOrderId.isAcceptableOrUnknown(
          data['server_order_id']!,
          _serverOrderIdMeta,
        ),
      );
    }
    if (data.containsKey('total_price')) {
      context.handle(
        _totalPriceMeta,
        totalPrice.isAcceptableOrUnknown(data['total_price']!, _totalPriceMeta),
      );
    }
    if (data.containsKey('pay_price')) {
      context.handle(
        _payPriceMeta,
        payPrice.isAcceptableOrUnknown(data['pay_price']!, _payPriceMeta),
      );
    }
    if (data.containsKey('trans_price')) {
      context.handle(
        _transPriceMeta,
        transPrice.isAcceptableOrUnknown(data['trans_price']!, _transPriceMeta),
      );
    }
    if (data.containsKey('server_status')) {
      context.handle(
        _serverStatusMeta,
        serverStatus.isAcceptableOrUnknown(
          data['server_status']!,
          _serverStatusMeta,
        ),
      );
    }
    if (data.containsKey('server_status_id')) {
      context.handle(
        _serverStatusIdMeta,
        serverStatusId.isAcceptableOrUnknown(
          data['server_status_id']!,
          _serverStatusIdMeta,
        ),
      );
    }
    if (data.containsKey('synced_at')) {
      context.handle(
        _syncedAtMeta,
        syncedAt.isAcceptableOrUnknown(data['synced_at']!, _syncedAtMeta),
      );
    }
    if (data.containsKey('is_synced')) {
      context.handle(
        _isSyncedMeta,
        isSynced.isAcceptableOrUnknown(data['is_synced']!, _isSyncedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OfflineOrdersTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OfflineOrdersTableData(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      customerName:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}customer_name'],
          )!,
      customerFamily:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}customer_family'],
          )!,
      customerMobile:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}customer_mobile'],
          )!,
      customerMobile2: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}customer_mobile2'],
      ),
      address:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}address'],
          )!,
      areaId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}area_id'],
          )!,
      areaName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}area_name'],
      ),
      receiveDate:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}receive_date'],
          )!,
      payStatus:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}pay_status'],
          )!,
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}latitude'],
      ),
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}longitude'],
      ),
      shippingCost:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}shipping_cost'],
          )!,
      discount:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}discount'],
          )!,
      createdAt:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}created_at'],
          )!,
      requestId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}request_id'],
      ),
      serverOrderId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_order_id'],
      ),
      totalPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_price'],
      ),
      payPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pay_price'],
      ),
      transPrice: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}trans_price'],
      ),
      serverStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}server_status'],
      ),
      serverStatusId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}server_status_id'],
      ),
      syncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}synced_at'],
      ),
      isSynced:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}is_synced'],
          )!,
    );
  }

  @override
  $OfflineOrdersTableTable createAlias(String alias) {
    return $OfflineOrdersTableTable(attachedDatabase, alias);
  }
}

class OfflineOrdersTableData extends DataClass
    implements Insertable<OfflineOrdersTableData> {
  final int id;
  final String customerName;
  final String customerFamily;
  final String customerMobile;
  final String? customerMobile2;
  final String address;
  final int areaId;
  final String? areaName;
  final String receiveDate;
  final bool payStatus;
  final String? latitude;
  final String? longitude;
  final int shippingCost;
  final int discount;
  final String createdAt;
  final String? requestId;
  final int? serverOrderId;
  final int? totalPrice;
  final int? payPrice;
  final int? transPrice;
  final String? serverStatus;
  final int? serverStatusId;
  final String? syncedAt;
  final bool isSynced;
  const OfflineOrdersTableData({
    required this.id,
    required this.customerName,
    required this.customerFamily,
    required this.customerMobile,
    this.customerMobile2,
    required this.address,
    required this.areaId,
    this.areaName,
    required this.receiveDate,
    required this.payStatus,
    this.latitude,
    this.longitude,
    required this.shippingCost,
    required this.discount,
    required this.createdAt,
    this.requestId,
    this.serverOrderId,
    this.totalPrice,
    this.payPrice,
    this.transPrice,
    this.serverStatus,
    this.serverStatusId,
    this.syncedAt,
    required this.isSynced,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['customer_name'] = Variable<String>(customerName);
    map['customer_family'] = Variable<String>(customerFamily);
    map['customer_mobile'] = Variable<String>(customerMobile);
    if (!nullToAbsent || customerMobile2 != null) {
      map['customer_mobile2'] = Variable<String>(customerMobile2);
    }
    map['address'] = Variable<String>(address);
    map['area_id'] = Variable<int>(areaId);
    if (!nullToAbsent || areaName != null) {
      map['area_name'] = Variable<String>(areaName);
    }
    map['receive_date'] = Variable<String>(receiveDate);
    map['pay_status'] = Variable<bool>(payStatus);
    if (!nullToAbsent || latitude != null) {
      map['latitude'] = Variable<String>(latitude);
    }
    if (!nullToAbsent || longitude != null) {
      map['longitude'] = Variable<String>(longitude);
    }
    map['shipping_cost'] = Variable<int>(shippingCost);
    map['discount'] = Variable<int>(discount);
    map['created_at'] = Variable<String>(createdAt);
    if (!nullToAbsent || requestId != null) {
      map['request_id'] = Variable<String>(requestId);
    }
    if (!nullToAbsent || serverOrderId != null) {
      map['server_order_id'] = Variable<int>(serverOrderId);
    }
    if (!nullToAbsent || totalPrice != null) {
      map['total_price'] = Variable<int>(totalPrice);
    }
    if (!nullToAbsent || payPrice != null) {
      map['pay_price'] = Variable<int>(payPrice);
    }
    if (!nullToAbsent || transPrice != null) {
      map['trans_price'] = Variable<int>(transPrice);
    }
    if (!nullToAbsent || serverStatus != null) {
      map['server_status'] = Variable<String>(serverStatus);
    }
    if (!nullToAbsent || serverStatusId != null) {
      map['server_status_id'] = Variable<int>(serverStatusId);
    }
    if (!nullToAbsent || syncedAt != null) {
      map['synced_at'] = Variable<String>(syncedAt);
    }
    map['is_synced'] = Variable<bool>(isSynced);
    return map;
  }

  OfflineOrdersTableCompanion toCompanion(bool nullToAbsent) {
    return OfflineOrdersTableCompanion(
      id: Value(id),
      customerName: Value(customerName),
      customerFamily: Value(customerFamily),
      customerMobile: Value(customerMobile),
      customerMobile2:
          customerMobile2 == null && nullToAbsent
              ? const Value.absent()
              : Value(customerMobile2),
      address: Value(address),
      areaId: Value(areaId),
      areaName:
          areaName == null && nullToAbsent
              ? const Value.absent()
              : Value(areaName),
      receiveDate: Value(receiveDate),
      payStatus: Value(payStatus),
      latitude:
          latitude == null && nullToAbsent
              ? const Value.absent()
              : Value(latitude),
      longitude:
          longitude == null && nullToAbsent
              ? const Value.absent()
              : Value(longitude),
      shippingCost: Value(shippingCost),
      discount: Value(discount),
      createdAt: Value(createdAt),
      requestId:
          requestId == null && nullToAbsent
              ? const Value.absent()
              : Value(requestId),
      serverOrderId:
          serverOrderId == null && nullToAbsent
              ? const Value.absent()
              : Value(serverOrderId),
      totalPrice:
          totalPrice == null && nullToAbsent
              ? const Value.absent()
              : Value(totalPrice),
      payPrice:
          payPrice == null && nullToAbsent
              ? const Value.absent()
              : Value(payPrice),
      transPrice:
          transPrice == null && nullToAbsent
              ? const Value.absent()
              : Value(transPrice),
      serverStatus:
          serverStatus == null && nullToAbsent
              ? const Value.absent()
              : Value(serverStatus),
      serverStatusId:
          serverStatusId == null && nullToAbsent
              ? const Value.absent()
              : Value(serverStatusId),
      syncedAt:
          syncedAt == null && nullToAbsent
              ? const Value.absent()
              : Value(syncedAt),
      isSynced: Value(isSynced),
    );
  }

  factory OfflineOrdersTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OfflineOrdersTableData(
      id: serializer.fromJson<int>(json['id']),
      customerName: serializer.fromJson<String>(json['customerName']),
      customerFamily: serializer.fromJson<String>(json['customerFamily']),
      customerMobile: serializer.fromJson<String>(json['customerMobile']),
      customerMobile2: serializer.fromJson<String?>(json['customerMobile2']),
      address: serializer.fromJson<String>(json['address']),
      areaId: serializer.fromJson<int>(json['areaId']),
      areaName: serializer.fromJson<String?>(json['areaName']),
      receiveDate: serializer.fromJson<String>(json['receiveDate']),
      payStatus: serializer.fromJson<bool>(json['payStatus']),
      latitude: serializer.fromJson<String?>(json['latitude']),
      longitude: serializer.fromJson<String?>(json['longitude']),
      shippingCost: serializer.fromJson<int>(json['shippingCost']),
      discount: serializer.fromJson<int>(json['discount']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      requestId: serializer.fromJson<String?>(json['requestId']),
      serverOrderId: serializer.fromJson<int?>(json['serverOrderId']),
      totalPrice: serializer.fromJson<int?>(json['totalPrice']),
      payPrice: serializer.fromJson<int?>(json['payPrice']),
      transPrice: serializer.fromJson<int?>(json['transPrice']),
      serverStatus: serializer.fromJson<String?>(json['serverStatus']),
      serverStatusId: serializer.fromJson<int?>(json['serverStatusId']),
      syncedAt: serializer.fromJson<String?>(json['syncedAt']),
      isSynced: serializer.fromJson<bool>(json['isSynced']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'customerName': serializer.toJson<String>(customerName),
      'customerFamily': serializer.toJson<String>(customerFamily),
      'customerMobile': serializer.toJson<String>(customerMobile),
      'customerMobile2': serializer.toJson<String?>(customerMobile2),
      'address': serializer.toJson<String>(address),
      'areaId': serializer.toJson<int>(areaId),
      'areaName': serializer.toJson<String?>(areaName),
      'receiveDate': serializer.toJson<String>(receiveDate),
      'payStatus': serializer.toJson<bool>(payStatus),
      'latitude': serializer.toJson<String?>(latitude),
      'longitude': serializer.toJson<String?>(longitude),
      'shippingCost': serializer.toJson<int>(shippingCost),
      'discount': serializer.toJson<int>(discount),
      'createdAt': serializer.toJson<String>(createdAt),
      'requestId': serializer.toJson<String?>(requestId),
      'serverOrderId': serializer.toJson<int?>(serverOrderId),
      'totalPrice': serializer.toJson<int?>(totalPrice),
      'payPrice': serializer.toJson<int?>(payPrice),
      'transPrice': serializer.toJson<int?>(transPrice),
      'serverStatus': serializer.toJson<String?>(serverStatus),
      'serverStatusId': serializer.toJson<int?>(serverStatusId),
      'syncedAt': serializer.toJson<String?>(syncedAt),
      'isSynced': serializer.toJson<bool>(isSynced),
    };
  }

  OfflineOrdersTableData copyWith({
    int? id,
    String? customerName,
    String? customerFamily,
    String? customerMobile,
    Value<String?> customerMobile2 = const Value.absent(),
    String? address,
    int? areaId,
    Value<String?> areaName = const Value.absent(),
    String? receiveDate,
    bool? payStatus,
    Value<String?> latitude = const Value.absent(),
    Value<String?> longitude = const Value.absent(),
    int? shippingCost,
    int? discount,
    String? createdAt,
    Value<String?> requestId = const Value.absent(),
    Value<int?> serverOrderId = const Value.absent(),
    Value<int?> totalPrice = const Value.absent(),
    Value<int?> payPrice = const Value.absent(),
    Value<int?> transPrice = const Value.absent(),
    Value<String?> serverStatus = const Value.absent(),
    Value<int?> serverStatusId = const Value.absent(),
    Value<String?> syncedAt = const Value.absent(),
    bool? isSynced,
  }) => OfflineOrdersTableData(
    id: id ?? this.id,
    customerName: customerName ?? this.customerName,
    customerFamily: customerFamily ?? this.customerFamily,
    customerMobile: customerMobile ?? this.customerMobile,
    customerMobile2:
        customerMobile2.present ? customerMobile2.value : this.customerMobile2,
    address: address ?? this.address,
    areaId: areaId ?? this.areaId,
    areaName: areaName.present ? areaName.value : this.areaName,
    receiveDate: receiveDate ?? this.receiveDate,
    payStatus: payStatus ?? this.payStatus,
    latitude: latitude.present ? latitude.value : this.latitude,
    longitude: longitude.present ? longitude.value : this.longitude,
    shippingCost: shippingCost ?? this.shippingCost,
    discount: discount ?? this.discount,
    createdAt: createdAt ?? this.createdAt,
    requestId: requestId.present ? requestId.value : this.requestId,
    serverOrderId:
        serverOrderId.present ? serverOrderId.value : this.serverOrderId,
    totalPrice: totalPrice.present ? totalPrice.value : this.totalPrice,
    payPrice: payPrice.present ? payPrice.value : this.payPrice,
    transPrice: transPrice.present ? transPrice.value : this.transPrice,
    serverStatus: serverStatus.present ? serverStatus.value : this.serverStatus,
    serverStatusId:
        serverStatusId.present ? serverStatusId.value : this.serverStatusId,
    syncedAt: syncedAt.present ? syncedAt.value : this.syncedAt,
    isSynced: isSynced ?? this.isSynced,
  );
  OfflineOrdersTableData copyWithCompanion(OfflineOrdersTableCompanion data) {
    return OfflineOrdersTableData(
      id: data.id.present ? data.id.value : this.id,
      customerName:
          data.customerName.present
              ? data.customerName.value
              : this.customerName,
      customerFamily:
          data.customerFamily.present
              ? data.customerFamily.value
              : this.customerFamily,
      customerMobile:
          data.customerMobile.present
              ? data.customerMobile.value
              : this.customerMobile,
      customerMobile2:
          data.customerMobile2.present
              ? data.customerMobile2.value
              : this.customerMobile2,
      address: data.address.present ? data.address.value : this.address,
      areaId: data.areaId.present ? data.areaId.value : this.areaId,
      areaName: data.areaName.present ? data.areaName.value : this.areaName,
      receiveDate:
          data.receiveDate.present ? data.receiveDate.value : this.receiveDate,
      payStatus: data.payStatus.present ? data.payStatus.value : this.payStatus,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      shippingCost:
          data.shippingCost.present
              ? data.shippingCost.value
              : this.shippingCost,
      discount: data.discount.present ? data.discount.value : this.discount,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      requestId: data.requestId.present ? data.requestId.value : this.requestId,
      serverOrderId:
          data.serverOrderId.present
              ? data.serverOrderId.value
              : this.serverOrderId,
      totalPrice:
          data.totalPrice.present ? data.totalPrice.value : this.totalPrice,
      payPrice: data.payPrice.present ? data.payPrice.value : this.payPrice,
      transPrice:
          data.transPrice.present ? data.transPrice.value : this.transPrice,
      serverStatus:
          data.serverStatus.present
              ? data.serverStatus.value
              : this.serverStatus,
      serverStatusId:
          data.serverStatusId.present
              ? data.serverStatusId.value
              : this.serverStatusId,
      syncedAt: data.syncedAt.present ? data.syncedAt.value : this.syncedAt,
      isSynced: data.isSynced.present ? data.isSynced.value : this.isSynced,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OfflineOrdersTableData(')
          ..write('id: $id, ')
          ..write('customerName: $customerName, ')
          ..write('customerFamily: $customerFamily, ')
          ..write('customerMobile: $customerMobile, ')
          ..write('customerMobile2: $customerMobile2, ')
          ..write('address: $address, ')
          ..write('areaId: $areaId, ')
          ..write('areaName: $areaName, ')
          ..write('receiveDate: $receiveDate, ')
          ..write('payStatus: $payStatus, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('shippingCost: $shippingCost, ')
          ..write('discount: $discount, ')
          ..write('createdAt: $createdAt, ')
          ..write('requestId: $requestId, ')
          ..write('serverOrderId: $serverOrderId, ')
          ..write('totalPrice: $totalPrice, ')
          ..write('payPrice: $payPrice, ')
          ..write('transPrice: $transPrice, ')
          ..write('serverStatus: $serverStatus, ')
          ..write('serverStatusId: $serverStatusId, ')
          ..write('syncedAt: $syncedAt, ')
          ..write('isSynced: $isSynced')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    customerName,
    customerFamily,
    customerMobile,
    customerMobile2,
    address,
    areaId,
    areaName,
    receiveDate,
    payStatus,
    latitude,
    longitude,
    shippingCost,
    discount,
    createdAt,
    requestId,
    serverOrderId,
    totalPrice,
    payPrice,
    transPrice,
    serverStatus,
    serverStatusId,
    syncedAt,
    isSynced,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OfflineOrdersTableData &&
          other.id == this.id &&
          other.customerName == this.customerName &&
          other.customerFamily == this.customerFamily &&
          other.customerMobile == this.customerMobile &&
          other.customerMobile2 == this.customerMobile2 &&
          other.address == this.address &&
          other.areaId == this.areaId &&
          other.areaName == this.areaName &&
          other.receiveDate == this.receiveDate &&
          other.payStatus == this.payStatus &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.shippingCost == this.shippingCost &&
          other.discount == this.discount &&
          other.createdAt == this.createdAt &&
          other.requestId == this.requestId &&
          other.serverOrderId == this.serverOrderId &&
          other.totalPrice == this.totalPrice &&
          other.payPrice == this.payPrice &&
          other.transPrice == this.transPrice &&
          other.serverStatus == this.serverStatus &&
          other.serverStatusId == this.serverStatusId &&
          other.syncedAt == this.syncedAt &&
          other.isSynced == this.isSynced);
}

class OfflineOrdersTableCompanion
    extends UpdateCompanion<OfflineOrdersTableData> {
  final Value<int> id;
  final Value<String> customerName;
  final Value<String> customerFamily;
  final Value<String> customerMobile;
  final Value<String?> customerMobile2;
  final Value<String> address;
  final Value<int> areaId;
  final Value<String?> areaName;
  final Value<String> receiveDate;
  final Value<bool> payStatus;
  final Value<String?> latitude;
  final Value<String?> longitude;
  final Value<int> shippingCost;
  final Value<int> discount;
  final Value<String> createdAt;
  final Value<String?> requestId;
  final Value<int?> serverOrderId;
  final Value<int?> totalPrice;
  final Value<int?> payPrice;
  final Value<int?> transPrice;
  final Value<String?> serverStatus;
  final Value<int?> serverStatusId;
  final Value<String?> syncedAt;
  final Value<bool> isSynced;
  const OfflineOrdersTableCompanion({
    this.id = const Value.absent(),
    this.customerName = const Value.absent(),
    this.customerFamily = const Value.absent(),
    this.customerMobile = const Value.absent(),
    this.customerMobile2 = const Value.absent(),
    this.address = const Value.absent(),
    this.areaId = const Value.absent(),
    this.areaName = const Value.absent(),
    this.receiveDate = const Value.absent(),
    this.payStatus = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.shippingCost = const Value.absent(),
    this.discount = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.requestId = const Value.absent(),
    this.serverOrderId = const Value.absent(),
    this.totalPrice = const Value.absent(),
    this.payPrice = const Value.absent(),
    this.transPrice = const Value.absent(),
    this.serverStatus = const Value.absent(),
    this.serverStatusId = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.isSynced = const Value.absent(),
  });
  OfflineOrdersTableCompanion.insert({
    this.id = const Value.absent(),
    required String customerName,
    required String customerFamily,
    required String customerMobile,
    this.customerMobile2 = const Value.absent(),
    required String address,
    required int areaId,
    this.areaName = const Value.absent(),
    required String receiveDate,
    this.payStatus = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.shippingCost = const Value.absent(),
    this.discount = const Value.absent(),
    required String createdAt,
    this.requestId = const Value.absent(),
    this.serverOrderId = const Value.absent(),
    this.totalPrice = const Value.absent(),
    this.payPrice = const Value.absent(),
    this.transPrice = const Value.absent(),
    this.serverStatus = const Value.absent(),
    this.serverStatusId = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.isSynced = const Value.absent(),
  }) : customerName = Value(customerName),
       customerFamily = Value(customerFamily),
       customerMobile = Value(customerMobile),
       address = Value(address),
       areaId = Value(areaId),
       receiveDate = Value(receiveDate),
       createdAt = Value(createdAt);
  static Insertable<OfflineOrdersTableData> custom({
    Expression<int>? id,
    Expression<String>? customerName,
    Expression<String>? customerFamily,
    Expression<String>? customerMobile,
    Expression<String>? customerMobile2,
    Expression<String>? address,
    Expression<int>? areaId,
    Expression<String>? areaName,
    Expression<String>? receiveDate,
    Expression<bool>? payStatus,
    Expression<String>? latitude,
    Expression<String>? longitude,
    Expression<int>? shippingCost,
    Expression<int>? discount,
    Expression<String>? createdAt,
    Expression<String>? requestId,
    Expression<int>? serverOrderId,
    Expression<int>? totalPrice,
    Expression<int>? payPrice,
    Expression<int>? transPrice,
    Expression<String>? serverStatus,
    Expression<int>? serverStatusId,
    Expression<String>? syncedAt,
    Expression<bool>? isSynced,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (customerName != null) 'customer_name': customerName,
      if (customerFamily != null) 'customer_family': customerFamily,
      if (customerMobile != null) 'customer_mobile': customerMobile,
      if (customerMobile2 != null) 'customer_mobile2': customerMobile2,
      if (address != null) 'address': address,
      if (areaId != null) 'area_id': areaId,
      if (areaName != null) 'area_name': areaName,
      if (receiveDate != null) 'receive_date': receiveDate,
      if (payStatus != null) 'pay_status': payStatus,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (shippingCost != null) 'shipping_cost': shippingCost,
      if (discount != null) 'discount': discount,
      if (createdAt != null) 'created_at': createdAt,
      if (requestId != null) 'request_id': requestId,
      if (serverOrderId != null) 'server_order_id': serverOrderId,
      if (totalPrice != null) 'total_price': totalPrice,
      if (payPrice != null) 'pay_price': payPrice,
      if (transPrice != null) 'trans_price': transPrice,
      if (serverStatus != null) 'server_status': serverStatus,
      if (serverStatusId != null) 'server_status_id': serverStatusId,
      if (syncedAt != null) 'synced_at': syncedAt,
      if (isSynced != null) 'is_synced': isSynced,
    });
  }

  OfflineOrdersTableCompanion copyWith({
    Value<int>? id,
    Value<String>? customerName,
    Value<String>? customerFamily,
    Value<String>? customerMobile,
    Value<String?>? customerMobile2,
    Value<String>? address,
    Value<int>? areaId,
    Value<String?>? areaName,
    Value<String>? receiveDate,
    Value<bool>? payStatus,
    Value<String?>? latitude,
    Value<String?>? longitude,
    Value<int>? shippingCost,
    Value<int>? discount,
    Value<String>? createdAt,
    Value<String?>? requestId,
    Value<int?>? serverOrderId,
    Value<int?>? totalPrice,
    Value<int?>? payPrice,
    Value<int?>? transPrice,
    Value<String?>? serverStatus,
    Value<int?>? serverStatusId,
    Value<String?>? syncedAt,
    Value<bool>? isSynced,
  }) {
    return OfflineOrdersTableCompanion(
      id: id ?? this.id,
      customerName: customerName ?? this.customerName,
      customerFamily: customerFamily ?? this.customerFamily,
      customerMobile: customerMobile ?? this.customerMobile,
      customerMobile2: customerMobile2 ?? this.customerMobile2,
      address: address ?? this.address,
      areaId: areaId ?? this.areaId,
      areaName: areaName ?? this.areaName,
      receiveDate: receiveDate ?? this.receiveDate,
      payStatus: payStatus ?? this.payStatus,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      shippingCost: shippingCost ?? this.shippingCost,
      discount: discount ?? this.discount,
      createdAt: createdAt ?? this.createdAt,
      requestId: requestId ?? this.requestId,
      serverOrderId: serverOrderId ?? this.serverOrderId,
      totalPrice: totalPrice ?? this.totalPrice,
      payPrice: payPrice ?? this.payPrice,
      transPrice: transPrice ?? this.transPrice,
      serverStatus: serverStatus ?? this.serverStatus,
      serverStatusId: serverStatusId ?? this.serverStatusId,
      syncedAt: syncedAt ?? this.syncedAt,
      isSynced: isSynced ?? this.isSynced,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (customerName.present) {
      map['customer_name'] = Variable<String>(customerName.value);
    }
    if (customerFamily.present) {
      map['customer_family'] = Variable<String>(customerFamily.value);
    }
    if (customerMobile.present) {
      map['customer_mobile'] = Variable<String>(customerMobile.value);
    }
    if (customerMobile2.present) {
      map['customer_mobile2'] = Variable<String>(customerMobile2.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (areaId.present) {
      map['area_id'] = Variable<int>(areaId.value);
    }
    if (areaName.present) {
      map['area_name'] = Variable<String>(areaName.value);
    }
    if (receiveDate.present) {
      map['receive_date'] = Variable<String>(receiveDate.value);
    }
    if (payStatus.present) {
      map['pay_status'] = Variable<bool>(payStatus.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<String>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<String>(longitude.value);
    }
    if (shippingCost.present) {
      map['shipping_cost'] = Variable<int>(shippingCost.value);
    }
    if (discount.present) {
      map['discount'] = Variable<int>(discount.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (requestId.present) {
      map['request_id'] = Variable<String>(requestId.value);
    }
    if (serverOrderId.present) {
      map['server_order_id'] = Variable<int>(serverOrderId.value);
    }
    if (totalPrice.present) {
      map['total_price'] = Variable<int>(totalPrice.value);
    }
    if (payPrice.present) {
      map['pay_price'] = Variable<int>(payPrice.value);
    }
    if (transPrice.present) {
      map['trans_price'] = Variable<int>(transPrice.value);
    }
    if (serverStatus.present) {
      map['server_status'] = Variable<String>(serverStatus.value);
    }
    if (serverStatusId.present) {
      map['server_status_id'] = Variable<int>(serverStatusId.value);
    }
    if (syncedAt.present) {
      map['synced_at'] = Variable<String>(syncedAt.value);
    }
    if (isSynced.present) {
      map['is_synced'] = Variable<bool>(isSynced.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OfflineOrdersTableCompanion(')
          ..write('id: $id, ')
          ..write('customerName: $customerName, ')
          ..write('customerFamily: $customerFamily, ')
          ..write('customerMobile: $customerMobile, ')
          ..write('customerMobile2: $customerMobile2, ')
          ..write('address: $address, ')
          ..write('areaId: $areaId, ')
          ..write('areaName: $areaName, ')
          ..write('receiveDate: $receiveDate, ')
          ..write('payStatus: $payStatus, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('shippingCost: $shippingCost, ')
          ..write('discount: $discount, ')
          ..write('createdAt: $createdAt, ')
          ..write('requestId: $requestId, ')
          ..write('serverOrderId: $serverOrderId, ')
          ..write('totalPrice: $totalPrice, ')
          ..write('payPrice: $payPrice, ')
          ..write('transPrice: $transPrice, ')
          ..write('serverStatus: $serverStatus, ')
          ..write('serverStatusId: $serverStatusId, ')
          ..write('syncedAt: $syncedAt, ')
          ..write('isSynced: $isSynced')
          ..write(')'))
        .toString();
  }
}

class $OfflineOrderServicesTableTable extends OfflineOrderServicesTable
    with
        TableInfo<
          $OfflineOrderServicesTableTable,
          OfflineOrderServicesTableData
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OfflineOrderServicesTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _offlineOrderIdMeta = const VerificationMeta(
    'offlineOrderId',
  );
  @override
  late final GeneratedColumn<int> offlineOrderId = GeneratedColumn<int>(
    'offline_order_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _serviceIdMeta = const VerificationMeta(
    'serviceId',
  );
  @override
  late final GeneratedColumn<int> serviceId = GeneratedColumn<int>(
    'service_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _serviceNameMeta = const VerificationMeta(
    'serviceName',
  );
  @override
  late final GeneratedColumn<String> serviceName = GeneratedColumn<String>(
    'service_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _countMeta = const VerificationMeta('count');
  @override
  late final GeneratedColumn<int> count = GeneratedColumn<int>(
    'count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  @override
  late final GeneratedColumn<int> price = GeneratedColumn<int>(
    'price',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _meterMeta = const VerificationMeta('meter');
  @override
  late final GeneratedColumn<int> meter = GeneratedColumn<int>(
    'meter',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    offlineOrderId,
    serviceId,
    serviceName,
    count,
    description,
    price,
    meter,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'offline_order_services';
  @override
  VerificationContext validateIntegrity(
    Insertable<OfflineOrderServicesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('offline_order_id')) {
      context.handle(
        _offlineOrderIdMeta,
        offlineOrderId.isAcceptableOrUnknown(
          data['offline_order_id']!,
          _offlineOrderIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_offlineOrderIdMeta);
    }
    if (data.containsKey('service_id')) {
      context.handle(
        _serviceIdMeta,
        serviceId.isAcceptableOrUnknown(data['service_id']!, _serviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_serviceIdMeta);
    }
    if (data.containsKey('service_name')) {
      context.handle(
        _serviceNameMeta,
        serviceName.isAcceptableOrUnknown(
          data['service_name']!,
          _serviceNameMeta,
        ),
      );
    }
    if (data.containsKey('count')) {
      context.handle(
        _countMeta,
        count.isAcceptableOrUnknown(data['count']!, _countMeta),
      );
    } else if (isInserting) {
      context.missing(_countMeta);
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
    if (data.containsKey('price')) {
      context.handle(
        _priceMeta,
        price.isAcceptableOrUnknown(data['price']!, _priceMeta),
      );
    }
    if (data.containsKey('meter')) {
      context.handle(
        _meterMeta,
        meter.isAcceptableOrUnknown(data['meter']!, _meterMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OfflineOrderServicesTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OfflineOrderServicesTableData(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      offlineOrderId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}offline_order_id'],
          )!,
      serviceId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}service_id'],
          )!,
      serviceName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}service_name'],
      ),
      count:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}count'],
          )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      price:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}price'],
          )!,
      meter: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}meter'],
      ),
    );
  }

  @override
  $OfflineOrderServicesTableTable createAlias(String alias) {
    return $OfflineOrderServicesTableTable(attachedDatabase, alias);
  }
}

class OfflineOrderServicesTableData extends DataClass
    implements Insertable<OfflineOrderServicesTableData> {
  final int id;
  final int offlineOrderId;
  final int serviceId;
  final String? serviceName;
  final int count;
  final String? description;
  final int price;
  final int? meter;
  const OfflineOrderServicesTableData({
    required this.id,
    required this.offlineOrderId,
    required this.serviceId,
    this.serviceName,
    required this.count,
    this.description,
    required this.price,
    this.meter,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['offline_order_id'] = Variable<int>(offlineOrderId);
    map['service_id'] = Variable<int>(serviceId);
    if (!nullToAbsent || serviceName != null) {
      map['service_name'] = Variable<String>(serviceName);
    }
    map['count'] = Variable<int>(count);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    map['price'] = Variable<int>(price);
    if (!nullToAbsent || meter != null) {
      map['meter'] = Variable<int>(meter);
    }
    return map;
  }

  OfflineOrderServicesTableCompanion toCompanion(bool nullToAbsent) {
    return OfflineOrderServicesTableCompanion(
      id: Value(id),
      offlineOrderId: Value(offlineOrderId),
      serviceId: Value(serviceId),
      serviceName:
          serviceName == null && nullToAbsent
              ? const Value.absent()
              : Value(serviceName),
      count: Value(count),
      description:
          description == null && nullToAbsent
              ? const Value.absent()
              : Value(description),
      price: Value(price),
      meter:
          meter == null && nullToAbsent ? const Value.absent() : Value(meter),
    );
  }

  factory OfflineOrderServicesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OfflineOrderServicesTableData(
      id: serializer.fromJson<int>(json['id']),
      offlineOrderId: serializer.fromJson<int>(json['offlineOrderId']),
      serviceId: serializer.fromJson<int>(json['serviceId']),
      serviceName: serializer.fromJson<String?>(json['serviceName']),
      count: serializer.fromJson<int>(json['count']),
      description: serializer.fromJson<String?>(json['description']),
      price: serializer.fromJson<int>(json['price']),
      meter: serializer.fromJson<int?>(json['meter']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'offlineOrderId': serializer.toJson<int>(offlineOrderId),
      'serviceId': serializer.toJson<int>(serviceId),
      'serviceName': serializer.toJson<String?>(serviceName),
      'count': serializer.toJson<int>(count),
      'description': serializer.toJson<String?>(description),
      'price': serializer.toJson<int>(price),
      'meter': serializer.toJson<int?>(meter),
    };
  }

  OfflineOrderServicesTableData copyWith({
    int? id,
    int? offlineOrderId,
    int? serviceId,
    Value<String?> serviceName = const Value.absent(),
    int? count,
    Value<String?> description = const Value.absent(),
    int? price,
    Value<int?> meter = const Value.absent(),
  }) => OfflineOrderServicesTableData(
    id: id ?? this.id,
    offlineOrderId: offlineOrderId ?? this.offlineOrderId,
    serviceId: serviceId ?? this.serviceId,
    serviceName: serviceName.present ? serviceName.value : this.serviceName,
    count: count ?? this.count,
    description: description.present ? description.value : this.description,
    price: price ?? this.price,
    meter: meter.present ? meter.value : this.meter,
  );
  OfflineOrderServicesTableData copyWithCompanion(
    OfflineOrderServicesTableCompanion data,
  ) {
    return OfflineOrderServicesTableData(
      id: data.id.present ? data.id.value : this.id,
      offlineOrderId:
          data.offlineOrderId.present
              ? data.offlineOrderId.value
              : this.offlineOrderId,
      serviceId: data.serviceId.present ? data.serviceId.value : this.serviceId,
      serviceName:
          data.serviceName.present ? data.serviceName.value : this.serviceName,
      count: data.count.present ? data.count.value : this.count,
      description:
          data.description.present ? data.description.value : this.description,
      price: data.price.present ? data.price.value : this.price,
      meter: data.meter.present ? data.meter.value : this.meter,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OfflineOrderServicesTableData(')
          ..write('id: $id, ')
          ..write('offlineOrderId: $offlineOrderId, ')
          ..write('serviceId: $serviceId, ')
          ..write('serviceName: $serviceName, ')
          ..write('count: $count, ')
          ..write('description: $description, ')
          ..write('price: $price, ')
          ..write('meter: $meter')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    offlineOrderId,
    serviceId,
    serviceName,
    count,
    description,
    price,
    meter,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OfflineOrderServicesTableData &&
          other.id == this.id &&
          other.offlineOrderId == this.offlineOrderId &&
          other.serviceId == this.serviceId &&
          other.serviceName == this.serviceName &&
          other.count == this.count &&
          other.description == this.description &&
          other.price == this.price &&
          other.meter == this.meter);
}

class OfflineOrderServicesTableCompanion
    extends UpdateCompanion<OfflineOrderServicesTableData> {
  final Value<int> id;
  final Value<int> offlineOrderId;
  final Value<int> serviceId;
  final Value<String?> serviceName;
  final Value<int> count;
  final Value<String?> description;
  final Value<int> price;
  final Value<int?> meter;
  const OfflineOrderServicesTableCompanion({
    this.id = const Value.absent(),
    this.offlineOrderId = const Value.absent(),
    this.serviceId = const Value.absent(),
    this.serviceName = const Value.absent(),
    this.count = const Value.absent(),
    this.description = const Value.absent(),
    this.price = const Value.absent(),
    this.meter = const Value.absent(),
  });
  OfflineOrderServicesTableCompanion.insert({
    this.id = const Value.absent(),
    required int offlineOrderId,
    required int serviceId,
    this.serviceName = const Value.absent(),
    required int count,
    this.description = const Value.absent(),
    this.price = const Value.absent(),
    this.meter = const Value.absent(),
  }) : offlineOrderId = Value(offlineOrderId),
       serviceId = Value(serviceId),
       count = Value(count);
  static Insertable<OfflineOrderServicesTableData> custom({
    Expression<int>? id,
    Expression<int>? offlineOrderId,
    Expression<int>? serviceId,
    Expression<String>? serviceName,
    Expression<int>? count,
    Expression<String>? description,
    Expression<int>? price,
    Expression<int>? meter,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (offlineOrderId != null) 'offline_order_id': offlineOrderId,
      if (serviceId != null) 'service_id': serviceId,
      if (serviceName != null) 'service_name': serviceName,
      if (count != null) 'count': count,
      if (description != null) 'description': description,
      if (price != null) 'price': price,
      if (meter != null) 'meter': meter,
    });
  }

  OfflineOrderServicesTableCompanion copyWith({
    Value<int>? id,
    Value<int>? offlineOrderId,
    Value<int>? serviceId,
    Value<String?>? serviceName,
    Value<int>? count,
    Value<String?>? description,
    Value<int>? price,
    Value<int?>? meter,
  }) {
    return OfflineOrderServicesTableCompanion(
      id: id ?? this.id,
      offlineOrderId: offlineOrderId ?? this.offlineOrderId,
      serviceId: serviceId ?? this.serviceId,
      serviceName: serviceName ?? this.serviceName,
      count: count ?? this.count,
      description: description ?? this.description,
      price: price ?? this.price,
      meter: meter ?? this.meter,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (offlineOrderId.present) {
      map['offline_order_id'] = Variable<int>(offlineOrderId.value);
    }
    if (serviceId.present) {
      map['service_id'] = Variable<int>(serviceId.value);
    }
    if (serviceName.present) {
      map['service_name'] = Variable<String>(serviceName.value);
    }
    if (count.present) {
      map['count'] = Variable<int>(count.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (price.present) {
      map['price'] = Variable<int>(price.value);
    }
    if (meter.present) {
      map['meter'] = Variable<int>(meter.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OfflineOrderServicesTableCompanion(')
          ..write('id: $id, ')
          ..write('offlineOrderId: $offlineOrderId, ')
          ..write('serviceId: $serviceId, ')
          ..write('serviceName: $serviceName, ')
          ..write('count: $count, ')
          ..write('description: $description, ')
          ..write('price: $price, ')
          ..write('meter: $meter')
          ..write(')'))
        .toString();
  }
}

class $CustomersTableTable extends CustomersTable
    with TableInfo<$CustomersTableTable, CustomersTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustomersTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _familyMeta = const VerificationMeta('family');
  @override
  late final GeneratedColumn<String> family = GeneratedColumn<String>(
    'family',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fullNameMeta = const VerificationMeta(
    'fullName',
  );
  @override
  late final GeneratedColumn<String> fullName = GeneratedColumn<String>(
    'full_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mobileMeta = const VerificationMeta('mobile');
  @override
  late final GeneratedColumn<String> mobile = GeneratedColumn<String>(
    'mobile',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mobile2Meta = const VerificationMeta(
    'mobile2',
  );
  @override
  late final GeneratedColumn<String> mobile2 = GeneratedColumn<String>(
    'mobile2',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _areaIdMeta = const VerificationMeta('areaId');
  @override
  late final GeneratedColumn<int> areaId = GeneratedColumn<int>(
    'area_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _areaNameMeta = const VerificationMeta(
    'areaName',
  );
  @override
  late final GeneratedColumn<String> areaName = GeneratedColumn<String>(
    'area_name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _needsSyncMeta = const VerificationMeta(
    'needsSync',
  );
  @override
  late final GeneratedColumn<bool> needsSync = GeneratedColumn<bool>(
    'needs_sync',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("needs_sync" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _syncOperationMeta = const VerificationMeta(
    'syncOperation',
  );
  @override
  late final GeneratedColumn<String> syncOperation = GeneratedColumn<String>(
    'sync_operation',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('none'),
  );
  static const VerificationMeta _syncTimestampMeta = const VerificationMeta(
    'syncTimestamp',
  );
  @override
  late final GeneratedColumn<int> syncTimestamp = GeneratedColumn<int>(
    'sync_timestamp',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    family,
    fullName,
    mobile,
    mobile2,
    address,
    areaId,
    areaName,
    needsSync,
    syncOperation,
    syncTimestamp,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'customers_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<CustomersTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    if (data.containsKey('family')) {
      context.handle(
        _familyMeta,
        family.isAcceptableOrUnknown(data['family']!, _familyMeta),
      );
    }
    if (data.containsKey('full_name')) {
      context.handle(
        _fullNameMeta,
        fullName.isAcceptableOrUnknown(data['full_name']!, _fullNameMeta),
      );
    }
    if (data.containsKey('mobile')) {
      context.handle(
        _mobileMeta,
        mobile.isAcceptableOrUnknown(data['mobile']!, _mobileMeta),
      );
    } else if (isInserting) {
      context.missing(_mobileMeta);
    }
    if (data.containsKey('mobile2')) {
      context.handle(
        _mobile2Meta,
        mobile2.isAcceptableOrUnknown(data['mobile2']!, _mobile2Meta),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('area_id')) {
      context.handle(
        _areaIdMeta,
        areaId.isAcceptableOrUnknown(data['area_id']!, _areaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_areaIdMeta);
    }
    if (data.containsKey('area_name')) {
      context.handle(
        _areaNameMeta,
        areaName.isAcceptableOrUnknown(data['area_name']!, _areaNameMeta),
      );
    }
    if (data.containsKey('needs_sync')) {
      context.handle(
        _needsSyncMeta,
        needsSync.isAcceptableOrUnknown(data['needs_sync']!, _needsSyncMeta),
      );
    }
    if (data.containsKey('sync_operation')) {
      context.handle(
        _syncOperationMeta,
        syncOperation.isAcceptableOrUnknown(
          data['sync_operation']!,
          _syncOperationMeta,
        ),
      );
    }
    if (data.containsKey('sync_timestamp')) {
      context.handle(
        _syncTimestampMeta,
        syncTimestamp.isAcceptableOrUnknown(
          data['sync_timestamp']!,
          _syncTimestampMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CustomersTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CustomersTableData(
      id:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}id'],
          )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      ),
      family: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}family'],
      ),
      fullName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}full_name'],
      ),
      mobile:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}mobile'],
          )!,
      mobile2: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mobile2'],
      ),
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      areaId:
          attachedDatabase.typeMapping.read(
            DriftSqlType.int,
            data['${effectivePrefix}area_id'],
          )!,
      areaName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}area_name'],
      ),
      needsSync:
          attachedDatabase.typeMapping.read(
            DriftSqlType.bool,
            data['${effectivePrefix}needs_sync'],
          )!,
      syncOperation:
          attachedDatabase.typeMapping.read(
            DriftSqlType.string,
            data['${effectivePrefix}sync_operation'],
          )!,
      syncTimestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sync_timestamp'],
      ),
    );
  }

  @override
  $CustomersTableTable createAlias(String alias) {
    return $CustomersTableTable(attachedDatabase, alias);
  }
}

class CustomersTableData extends DataClass
    implements Insertable<CustomersTableData> {
  final int id;
  final String? name;
  final String? family;
  final String? fullName;
  final String mobile;
  final String? mobile2;
  final String? address;
  final int areaId;
  final String? areaName;
  final bool needsSync;
  final String syncOperation;
  final int? syncTimestamp;
  const CustomersTableData({
    required this.id,
    this.name,
    this.family,
    this.fullName,
    required this.mobile,
    this.mobile2,
    this.address,
    required this.areaId,
    this.areaName,
    required this.needsSync,
    required this.syncOperation,
    this.syncTimestamp,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    if (!nullToAbsent || family != null) {
      map['family'] = Variable<String>(family);
    }
    if (!nullToAbsent || fullName != null) {
      map['full_name'] = Variable<String>(fullName);
    }
    map['mobile'] = Variable<String>(mobile);
    if (!nullToAbsent || mobile2 != null) {
      map['mobile2'] = Variable<String>(mobile2);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    map['area_id'] = Variable<int>(areaId);
    if (!nullToAbsent || areaName != null) {
      map['area_name'] = Variable<String>(areaName);
    }
    map['needs_sync'] = Variable<bool>(needsSync);
    map['sync_operation'] = Variable<String>(syncOperation);
    if (!nullToAbsent || syncTimestamp != null) {
      map['sync_timestamp'] = Variable<int>(syncTimestamp);
    }
    return map;
  }

  CustomersTableCompanion toCompanion(bool nullToAbsent) {
    return CustomersTableCompanion(
      id: Value(id),
      name: name == null && nullToAbsent ? const Value.absent() : Value(name),
      family:
          family == null && nullToAbsent ? const Value.absent() : Value(family),
      fullName:
          fullName == null && nullToAbsent
              ? const Value.absent()
              : Value(fullName),
      mobile: Value(mobile),
      mobile2:
          mobile2 == null && nullToAbsent
              ? const Value.absent()
              : Value(mobile2),
      address:
          address == null && nullToAbsent
              ? const Value.absent()
              : Value(address),
      areaId: Value(areaId),
      areaName:
          areaName == null && nullToAbsent
              ? const Value.absent()
              : Value(areaName),
      needsSync: Value(needsSync),
      syncOperation: Value(syncOperation),
      syncTimestamp:
          syncTimestamp == null && nullToAbsent
              ? const Value.absent()
              : Value(syncTimestamp),
    );
  }

  factory CustomersTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CustomersTableData(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String?>(json['name']),
      family: serializer.fromJson<String?>(json['family']),
      fullName: serializer.fromJson<String?>(json['fullName']),
      mobile: serializer.fromJson<String>(json['mobile']),
      mobile2: serializer.fromJson<String?>(json['mobile2']),
      address: serializer.fromJson<String?>(json['address']),
      areaId: serializer.fromJson<int>(json['areaId']),
      areaName: serializer.fromJson<String?>(json['areaName']),
      needsSync: serializer.fromJson<bool>(json['needsSync']),
      syncOperation: serializer.fromJson<String>(json['syncOperation']),
      syncTimestamp: serializer.fromJson<int?>(json['syncTimestamp']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String?>(name),
      'family': serializer.toJson<String?>(family),
      'fullName': serializer.toJson<String?>(fullName),
      'mobile': serializer.toJson<String>(mobile),
      'mobile2': serializer.toJson<String?>(mobile2),
      'address': serializer.toJson<String?>(address),
      'areaId': serializer.toJson<int>(areaId),
      'areaName': serializer.toJson<String?>(areaName),
      'needsSync': serializer.toJson<bool>(needsSync),
      'syncOperation': serializer.toJson<String>(syncOperation),
      'syncTimestamp': serializer.toJson<int?>(syncTimestamp),
    };
  }

  CustomersTableData copyWith({
    int? id,
    Value<String?> name = const Value.absent(),
    Value<String?> family = const Value.absent(),
    Value<String?> fullName = const Value.absent(),
    String? mobile,
    Value<String?> mobile2 = const Value.absent(),
    Value<String?> address = const Value.absent(),
    int? areaId,
    Value<String?> areaName = const Value.absent(),
    bool? needsSync,
    String? syncOperation,
    Value<int?> syncTimestamp = const Value.absent(),
  }) => CustomersTableData(
    id: id ?? this.id,
    name: name.present ? name.value : this.name,
    family: family.present ? family.value : this.family,
    fullName: fullName.present ? fullName.value : this.fullName,
    mobile: mobile ?? this.mobile,
    mobile2: mobile2.present ? mobile2.value : this.mobile2,
    address: address.present ? address.value : this.address,
    areaId: areaId ?? this.areaId,
    areaName: areaName.present ? areaName.value : this.areaName,
    needsSync: needsSync ?? this.needsSync,
    syncOperation: syncOperation ?? this.syncOperation,
    syncTimestamp:
        syncTimestamp.present ? syncTimestamp.value : this.syncTimestamp,
  );
  CustomersTableData copyWithCompanion(CustomersTableCompanion data) {
    return CustomersTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      family: data.family.present ? data.family.value : this.family,
      fullName: data.fullName.present ? data.fullName.value : this.fullName,
      mobile: data.mobile.present ? data.mobile.value : this.mobile,
      mobile2: data.mobile2.present ? data.mobile2.value : this.mobile2,
      address: data.address.present ? data.address.value : this.address,
      areaId: data.areaId.present ? data.areaId.value : this.areaId,
      areaName: data.areaName.present ? data.areaName.value : this.areaName,
      needsSync: data.needsSync.present ? data.needsSync.value : this.needsSync,
      syncOperation:
          data.syncOperation.present
              ? data.syncOperation.value
              : this.syncOperation,
      syncTimestamp:
          data.syncTimestamp.present
              ? data.syncTimestamp.value
              : this.syncTimestamp,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CustomersTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('family: $family, ')
          ..write('fullName: $fullName, ')
          ..write('mobile: $mobile, ')
          ..write('mobile2: $mobile2, ')
          ..write('address: $address, ')
          ..write('areaId: $areaId, ')
          ..write('areaName: $areaName, ')
          ..write('needsSync: $needsSync, ')
          ..write('syncOperation: $syncOperation, ')
          ..write('syncTimestamp: $syncTimestamp')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    family,
    fullName,
    mobile,
    mobile2,
    address,
    areaId,
    areaName,
    needsSync,
    syncOperation,
    syncTimestamp,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CustomersTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.family == this.family &&
          other.fullName == this.fullName &&
          other.mobile == this.mobile &&
          other.mobile2 == this.mobile2 &&
          other.address == this.address &&
          other.areaId == this.areaId &&
          other.areaName == this.areaName &&
          other.needsSync == this.needsSync &&
          other.syncOperation == this.syncOperation &&
          other.syncTimestamp == this.syncTimestamp);
}

class CustomersTableCompanion extends UpdateCompanion<CustomersTableData> {
  final Value<int> id;
  final Value<String?> name;
  final Value<String?> family;
  final Value<String?> fullName;
  final Value<String> mobile;
  final Value<String?> mobile2;
  final Value<String?> address;
  final Value<int> areaId;
  final Value<String?> areaName;
  final Value<bool> needsSync;
  final Value<String> syncOperation;
  final Value<int?> syncTimestamp;
  const CustomersTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.family = const Value.absent(),
    this.fullName = const Value.absent(),
    this.mobile = const Value.absent(),
    this.mobile2 = const Value.absent(),
    this.address = const Value.absent(),
    this.areaId = const Value.absent(),
    this.areaName = const Value.absent(),
    this.needsSync = const Value.absent(),
    this.syncOperation = const Value.absent(),
    this.syncTimestamp = const Value.absent(),
  });
  CustomersTableCompanion.insert({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.family = const Value.absent(),
    this.fullName = const Value.absent(),
    required String mobile,
    this.mobile2 = const Value.absent(),
    this.address = const Value.absent(),
    required int areaId,
    this.areaName = const Value.absent(),
    this.needsSync = const Value.absent(),
    this.syncOperation = const Value.absent(),
    this.syncTimestamp = const Value.absent(),
  }) : mobile = Value(mobile),
       areaId = Value(areaId);
  static Insertable<CustomersTableData> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? family,
    Expression<String>? fullName,
    Expression<String>? mobile,
    Expression<String>? mobile2,
    Expression<String>? address,
    Expression<int>? areaId,
    Expression<String>? areaName,
    Expression<bool>? needsSync,
    Expression<String>? syncOperation,
    Expression<int>? syncTimestamp,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (family != null) 'family': family,
      if (fullName != null) 'full_name': fullName,
      if (mobile != null) 'mobile': mobile,
      if (mobile2 != null) 'mobile2': mobile2,
      if (address != null) 'address': address,
      if (areaId != null) 'area_id': areaId,
      if (areaName != null) 'area_name': areaName,
      if (needsSync != null) 'needs_sync': needsSync,
      if (syncOperation != null) 'sync_operation': syncOperation,
      if (syncTimestamp != null) 'sync_timestamp': syncTimestamp,
    });
  }

  CustomersTableCompanion copyWith({
    Value<int>? id,
    Value<String?>? name,
    Value<String?>? family,
    Value<String?>? fullName,
    Value<String>? mobile,
    Value<String?>? mobile2,
    Value<String?>? address,
    Value<int>? areaId,
    Value<String?>? areaName,
    Value<bool>? needsSync,
    Value<String>? syncOperation,
    Value<int?>? syncTimestamp,
  }) {
    return CustomersTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      family: family ?? this.family,
      fullName: fullName ?? this.fullName,
      mobile: mobile ?? this.mobile,
      mobile2: mobile2 ?? this.mobile2,
      address: address ?? this.address,
      areaId: areaId ?? this.areaId,
      areaName: areaName ?? this.areaName,
      needsSync: needsSync ?? this.needsSync,
      syncOperation: syncOperation ?? this.syncOperation,
      syncTimestamp: syncTimestamp ?? this.syncTimestamp,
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
    if (family.present) {
      map['family'] = Variable<String>(family.value);
    }
    if (fullName.present) {
      map['full_name'] = Variable<String>(fullName.value);
    }
    if (mobile.present) {
      map['mobile'] = Variable<String>(mobile.value);
    }
    if (mobile2.present) {
      map['mobile2'] = Variable<String>(mobile2.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (areaId.present) {
      map['area_id'] = Variable<int>(areaId.value);
    }
    if (areaName.present) {
      map['area_name'] = Variable<String>(areaName.value);
    }
    if (needsSync.present) {
      map['needs_sync'] = Variable<bool>(needsSync.value);
    }
    if (syncOperation.present) {
      map['sync_operation'] = Variable<String>(syncOperation.value);
    }
    if (syncTimestamp.present) {
      map['sync_timestamp'] = Variable<int>(syncTimestamp.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CustomersTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('family: $family, ')
          ..write('fullName: $fullName, ')
          ..write('mobile: $mobile, ')
          ..write('mobile2: $mobile2, ')
          ..write('address: $address, ')
          ..write('areaId: $areaId, ')
          ..write('areaName: $areaName, ')
          ..write('needsSync: $needsSync, ')
          ..write('syncOperation: $syncOperation, ')
          ..write('syncTimestamp: $syncTimestamp')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $RequestsTableTable requestsTable = $RequestsTableTable(this);
  late final $OrdersTableTable ordersTable = $OrdersTableTable(this);
  late final $AreasTableTable areasTable = $AreasTableTable(this);
  late final $ServicesTableTable servicesTable = $ServicesTableTable(this);
  late final $OrderServicesTableTable orderServicesTable =
      $OrderServicesTableTable(this);
  late final $OfflineOrdersTableTable offlineOrdersTable =
      $OfflineOrdersTableTable(this);
  late final $OfflineOrderServicesTableTable offlineOrderServicesTable =
      $OfflineOrderServicesTableTable(this);
  late final $CustomersTableTable customersTable = $CustomersTableTable(this);
  late final OrderDao orderDao = OrderDao(this as AppDatabase);
  late final AreaDao areaDao = AreaDao(this as AppDatabase);
  late final ServiceDao serviceDao = ServiceDao(this as AppDatabase);
  late final OrderServiceDao orderServiceDao = OrderServiceDao(
    this as AppDatabase,
  );
  late final OfflineOrderDao offlineOrderDao = OfflineOrderDao(
    this as AppDatabase,
  );
  late final OfflineOrderServiceDao offlineOrderServiceDao =
      OfflineOrderServiceDao(this as AppDatabase);
  late final RequestDao requestDao = RequestDao(this as AppDatabase);
  late final CustomerDao customerDao = CustomerDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    requestsTable,
    ordersTable,
    areasTable,
    servicesTable,
    orderServicesTable,
    offlineOrdersTable,
    offlineOrderServicesTable,
    customersTable,
  ];
}

typedef $$RequestsTableTableCreateCompanionBuilder =
    RequestsTableCompanion Function({
      Value<int> id,
      required int customerId,
      required String customerName,
      required String customerFamily,
      required int areaId,
      required String areaName,
      required String address,
      required String mobile,
      Value<String?> mobile2,
      required String getDate,
      Value<String?> backDate,
      Value<String?> description,
      required String status,
      Value<bool> needsSync,
      Value<String> syncOperation,
      Value<int> syncTimestamp,
    });
typedef $$RequestsTableTableUpdateCompanionBuilder =
    RequestsTableCompanion Function({
      Value<int> id,
      Value<int> customerId,
      Value<String> customerName,
      Value<String> customerFamily,
      Value<int> areaId,
      Value<String> areaName,
      Value<String> address,
      Value<String> mobile,
      Value<String?> mobile2,
      Value<String> getDate,
      Value<String?> backDate,
      Value<String?> description,
      Value<String> status,
      Value<bool> needsSync,
      Value<String> syncOperation,
      Value<int> syncTimestamp,
    });

class $$RequestsTableTableFilterComposer
    extends Composer<_$AppDatabase, $RequestsTableTable> {
  $$RequestsTableTableFilterComposer({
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

  ColumnFilters<int> get customerId => $composableBuilder(
    column: $table.customerId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerFamily => $composableBuilder(
    column: $table.customerFamily,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get areaId => $composableBuilder(
    column: $table.areaId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get areaName => $composableBuilder(
    column: $table.areaName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mobile => $composableBuilder(
    column: $table.mobile,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mobile2 => $composableBuilder(
    column: $table.mobile2,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get getDate => $composableBuilder(
    column: $table.getDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get backDate => $composableBuilder(
    column: $table.backDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get needsSync => $composableBuilder(
    column: $table.needsSync,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncOperation => $composableBuilder(
    column: $table.syncOperation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get syncTimestamp => $composableBuilder(
    column: $table.syncTimestamp,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RequestsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $RequestsTableTable> {
  $$RequestsTableTableOrderingComposer({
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

  ColumnOrderings<int> get customerId => $composableBuilder(
    column: $table.customerId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerFamily => $composableBuilder(
    column: $table.customerFamily,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get areaId => $composableBuilder(
    column: $table.areaId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get areaName => $composableBuilder(
    column: $table.areaName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mobile => $composableBuilder(
    column: $table.mobile,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mobile2 => $composableBuilder(
    column: $table.mobile2,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get getDate => $composableBuilder(
    column: $table.getDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get backDate => $composableBuilder(
    column: $table.backDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get needsSync => $composableBuilder(
    column: $table.needsSync,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncOperation => $composableBuilder(
    column: $table.syncOperation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get syncTimestamp => $composableBuilder(
    column: $table.syncTimestamp,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RequestsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $RequestsTableTable> {
  $$RequestsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get customerId => $composableBuilder(
    column: $table.customerId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customerFamily => $composableBuilder(
    column: $table.customerFamily,
    builder: (column) => column,
  );

  GeneratedColumn<int> get areaId =>
      $composableBuilder(column: $table.areaId, builder: (column) => column);

  GeneratedColumn<String> get areaName =>
      $composableBuilder(column: $table.areaName, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get mobile =>
      $composableBuilder(column: $table.mobile, builder: (column) => column);

  GeneratedColumn<String> get mobile2 =>
      $composableBuilder(column: $table.mobile2, builder: (column) => column);

  GeneratedColumn<String> get getDate =>
      $composableBuilder(column: $table.getDate, builder: (column) => column);

  GeneratedColumn<String> get backDate =>
      $composableBuilder(column: $table.backDate, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<bool> get needsSync =>
      $composableBuilder(column: $table.needsSync, builder: (column) => column);

  GeneratedColumn<String> get syncOperation => $composableBuilder(
    column: $table.syncOperation,
    builder: (column) => column,
  );

  GeneratedColumn<int> get syncTimestamp => $composableBuilder(
    column: $table.syncTimestamp,
    builder: (column) => column,
  );
}

class $$RequestsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $RequestsTableTable,
          RequestsTableData,
          $$RequestsTableTableFilterComposer,
          $$RequestsTableTableOrderingComposer,
          $$RequestsTableTableAnnotationComposer,
          $$RequestsTableTableCreateCompanionBuilder,
          $$RequestsTableTableUpdateCompanionBuilder,
          (
            RequestsTableData,
            BaseReferences<
              _$AppDatabase,
              $RequestsTableTable,
              RequestsTableData
            >,
          ),
          RequestsTableData,
          PrefetchHooks Function()
        > {
  $$RequestsTableTableTableManager(_$AppDatabase db, $RequestsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$RequestsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () =>
                  $$RequestsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$RequestsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> customerId = const Value.absent(),
                Value<String> customerName = const Value.absent(),
                Value<String> customerFamily = const Value.absent(),
                Value<int> areaId = const Value.absent(),
                Value<String> areaName = const Value.absent(),
                Value<String> address = const Value.absent(),
                Value<String> mobile = const Value.absent(),
                Value<String?> mobile2 = const Value.absent(),
                Value<String> getDate = const Value.absent(),
                Value<String?> backDate = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<bool> needsSync = const Value.absent(),
                Value<String> syncOperation = const Value.absent(),
                Value<int> syncTimestamp = const Value.absent(),
              }) => RequestsTableCompanion(
                id: id,
                customerId: customerId,
                customerName: customerName,
                customerFamily: customerFamily,
                areaId: areaId,
                areaName: areaName,
                address: address,
                mobile: mobile,
                mobile2: mobile2,
                getDate: getDate,
                backDate: backDate,
                description: description,
                status: status,
                needsSync: needsSync,
                syncOperation: syncOperation,
                syncTimestamp: syncTimestamp,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int customerId,
                required String customerName,
                required String customerFamily,
                required int areaId,
                required String areaName,
                required String address,
                required String mobile,
                Value<String?> mobile2 = const Value.absent(),
                required String getDate,
                Value<String?> backDate = const Value.absent(),
                Value<String?> description = const Value.absent(),
                required String status,
                Value<bool> needsSync = const Value.absent(),
                Value<String> syncOperation = const Value.absent(),
                Value<int> syncTimestamp = const Value.absent(),
              }) => RequestsTableCompanion.insert(
                id: id,
                customerId: customerId,
                customerName: customerName,
                customerFamily: customerFamily,
                areaId: areaId,
                areaName: areaName,
                address: address,
                mobile: mobile,
                mobile2: mobile2,
                getDate: getDate,
                backDate: backDate,
                description: description,
                status: status,
                needsSync: needsSync,
                syncOperation: syncOperation,
                syncTimestamp: syncTimestamp,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RequestsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $RequestsTableTable,
      RequestsTableData,
      $$RequestsTableTableFilterComposer,
      $$RequestsTableTableOrderingComposer,
      $$RequestsTableTableAnnotationComposer,
      $$RequestsTableTableCreateCompanionBuilder,
      $$RequestsTableTableUpdateCompanionBuilder,
      (
        RequestsTableData,
        BaseReferences<_$AppDatabase, $RequestsTableTable, RequestsTableData>,
      ),
      RequestsTableData,
      PrefetchHooks Function()
    >;
typedef $$OrdersTableTableCreateCompanionBuilder =
    OrdersTableCompanion Function({
      Value<int> id,
      required String customer,
      required String address,
      required String getDate,
      Value<String?> backDate,
      Value<String?> inDriver,
      Value<String?> outDriver,
      required int statusId,
      required String statusName,
      Value<bool> payStatus,
      Value<int?> areaId,
      Value<String?> areaName,
      Value<String> source,
      Value<bool> needsSync,
      Value<String> syncOperation,
      Value<int> syncTimestamp,
    });
typedef $$OrdersTableTableUpdateCompanionBuilder =
    OrdersTableCompanion Function({
      Value<int> id,
      Value<String> customer,
      Value<String> address,
      Value<String> getDate,
      Value<String?> backDate,
      Value<String?> inDriver,
      Value<String?> outDriver,
      Value<int> statusId,
      Value<String> statusName,
      Value<bool> payStatus,
      Value<int?> areaId,
      Value<String?> areaName,
      Value<String> source,
      Value<bool> needsSync,
      Value<String> syncOperation,
      Value<int> syncTimestamp,
    });

class $$OrdersTableTableFilterComposer
    extends Composer<_$AppDatabase, $OrdersTableTable> {
  $$OrdersTableTableFilterComposer({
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

  ColumnFilters<String> get customer => $composableBuilder(
    column: $table.customer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get getDate => $composableBuilder(
    column: $table.getDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get backDate => $composableBuilder(
    column: $table.backDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get inDriver => $composableBuilder(
    column: $table.inDriver,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outDriver => $composableBuilder(
    column: $table.outDriver,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get statusId => $composableBuilder(
    column: $table.statusId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get statusName => $composableBuilder(
    column: $table.statusName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get payStatus => $composableBuilder(
    column: $table.payStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get areaId => $composableBuilder(
    column: $table.areaId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get areaName => $composableBuilder(
    column: $table.areaName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get needsSync => $composableBuilder(
    column: $table.needsSync,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncOperation => $composableBuilder(
    column: $table.syncOperation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get syncTimestamp => $composableBuilder(
    column: $table.syncTimestamp,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OrdersTableTableOrderingComposer
    extends Composer<_$AppDatabase, $OrdersTableTable> {
  $$OrdersTableTableOrderingComposer({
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

  ColumnOrderings<String> get customer => $composableBuilder(
    column: $table.customer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get getDate => $composableBuilder(
    column: $table.getDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get backDate => $composableBuilder(
    column: $table.backDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get inDriver => $composableBuilder(
    column: $table.inDriver,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outDriver => $composableBuilder(
    column: $table.outDriver,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get statusId => $composableBuilder(
    column: $table.statusId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get statusName => $composableBuilder(
    column: $table.statusName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get payStatus => $composableBuilder(
    column: $table.payStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get areaId => $composableBuilder(
    column: $table.areaId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get areaName => $composableBuilder(
    column: $table.areaName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get needsSync => $composableBuilder(
    column: $table.needsSync,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncOperation => $composableBuilder(
    column: $table.syncOperation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get syncTimestamp => $composableBuilder(
    column: $table.syncTimestamp,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OrdersTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $OrdersTableTable> {
  $$OrdersTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get customer =>
      $composableBuilder(column: $table.customer, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get getDate =>
      $composableBuilder(column: $table.getDate, builder: (column) => column);

  GeneratedColumn<String> get backDate =>
      $composableBuilder(column: $table.backDate, builder: (column) => column);

  GeneratedColumn<String> get inDriver =>
      $composableBuilder(column: $table.inDriver, builder: (column) => column);

  GeneratedColumn<String> get outDriver =>
      $composableBuilder(column: $table.outDriver, builder: (column) => column);

  GeneratedColumn<int> get statusId =>
      $composableBuilder(column: $table.statusId, builder: (column) => column);

  GeneratedColumn<String> get statusName => $composableBuilder(
    column: $table.statusName,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get payStatus =>
      $composableBuilder(column: $table.payStatus, builder: (column) => column);

  GeneratedColumn<int> get areaId =>
      $composableBuilder(column: $table.areaId, builder: (column) => column);

  GeneratedColumn<String> get areaName =>
      $composableBuilder(column: $table.areaName, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<bool> get needsSync =>
      $composableBuilder(column: $table.needsSync, builder: (column) => column);

  GeneratedColumn<String> get syncOperation => $composableBuilder(
    column: $table.syncOperation,
    builder: (column) => column,
  );

  GeneratedColumn<int> get syncTimestamp => $composableBuilder(
    column: $table.syncTimestamp,
    builder: (column) => column,
  );
}

class $$OrdersTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OrdersTableTable,
          OrdersTableData,
          $$OrdersTableTableFilterComposer,
          $$OrdersTableTableOrderingComposer,
          $$OrdersTableTableAnnotationComposer,
          $$OrdersTableTableCreateCompanionBuilder,
          $$OrdersTableTableUpdateCompanionBuilder,
          (
            OrdersTableData,
            BaseReferences<_$AppDatabase, $OrdersTableTable, OrdersTableData>,
          ),
          OrdersTableData,
          PrefetchHooks Function()
        > {
  $$OrdersTableTableTableManager(_$AppDatabase db, $OrdersTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$OrdersTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$OrdersTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () =>
                  $$OrdersTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> customer = const Value.absent(),
                Value<String> address = const Value.absent(),
                Value<String> getDate = const Value.absent(),
                Value<String?> backDate = const Value.absent(),
                Value<String?> inDriver = const Value.absent(),
                Value<String?> outDriver = const Value.absent(),
                Value<int> statusId = const Value.absent(),
                Value<String> statusName = const Value.absent(),
                Value<bool> payStatus = const Value.absent(),
                Value<int?> areaId = const Value.absent(),
                Value<String?> areaName = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<bool> needsSync = const Value.absent(),
                Value<String> syncOperation = const Value.absent(),
                Value<int> syncTimestamp = const Value.absent(),
              }) => OrdersTableCompanion(
                id: id,
                customer: customer,
                address: address,
                getDate: getDate,
                backDate: backDate,
                inDriver: inDriver,
                outDriver: outDriver,
                statusId: statusId,
                statusName: statusName,
                payStatus: payStatus,
                areaId: areaId,
                areaName: areaName,
                source: source,
                needsSync: needsSync,
                syncOperation: syncOperation,
                syncTimestamp: syncTimestamp,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String customer,
                required String address,
                required String getDate,
                Value<String?> backDate = const Value.absent(),
                Value<String?> inDriver = const Value.absent(),
                Value<String?> outDriver = const Value.absent(),
                required int statusId,
                required String statusName,
                Value<bool> payStatus = const Value.absent(),
                Value<int?> areaId = const Value.absent(),
                Value<String?> areaName = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<bool> needsSync = const Value.absent(),
                Value<String> syncOperation = const Value.absent(),
                Value<int> syncTimestamp = const Value.absent(),
              }) => OrdersTableCompanion.insert(
                id: id,
                customer: customer,
                address: address,
                getDate: getDate,
                backDate: backDate,
                inDriver: inDriver,
                outDriver: outDriver,
                statusId: statusId,
                statusName: statusName,
                payStatus: payStatus,
                areaId: areaId,
                areaName: areaName,
                source: source,
                needsSync: needsSync,
                syncOperation: syncOperation,
                syncTimestamp: syncTimestamp,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OrdersTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OrdersTableTable,
      OrdersTableData,
      $$OrdersTableTableFilterComposer,
      $$OrdersTableTableOrderingComposer,
      $$OrdersTableTableAnnotationComposer,
      $$OrdersTableTableCreateCompanionBuilder,
      $$OrdersTableTableUpdateCompanionBuilder,
      (
        OrdersTableData,
        BaseReferences<_$AppDatabase, $OrdersTableTable, OrdersTableData>,
      ),
      OrdersTableData,
      PrefetchHooks Function()
    >;
typedef $$AreasTableTableCreateCompanionBuilder =
    AreasTableCompanion Function({
      Value<int> id,
      required String name,
      Value<int?> parentId,
      Value<String?> parentName,
      Value<bool> needsSync,
      Value<String> syncOperation,
      Value<int> syncTimestamp,
    });
typedef $$AreasTableTableUpdateCompanionBuilder =
    AreasTableCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int?> parentId,
      Value<String?> parentName,
      Value<bool> needsSync,
      Value<String> syncOperation,
      Value<int> syncTimestamp,
    });

class $$AreasTableTableFilterComposer
    extends Composer<_$AppDatabase, $AreasTableTable> {
  $$AreasTableTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parentName => $composableBuilder(
    column: $table.parentName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get needsSync => $composableBuilder(
    column: $table.needsSync,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncOperation => $composableBuilder(
    column: $table.syncOperation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get syncTimestamp => $composableBuilder(
    column: $table.syncTimestamp,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AreasTableTableOrderingComposer
    extends Composer<_$AppDatabase, $AreasTableTable> {
  $$AreasTableTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parentName => $composableBuilder(
    column: $table.parentName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get needsSync => $composableBuilder(
    column: $table.needsSync,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncOperation => $composableBuilder(
    column: $table.syncOperation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get syncTimestamp => $composableBuilder(
    column: $table.syncTimestamp,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AreasTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $AreasTableTable> {
  $$AreasTableTableAnnotationComposer({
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

  GeneratedColumn<int> get parentId =>
      $composableBuilder(column: $table.parentId, builder: (column) => column);

  GeneratedColumn<String> get parentName => $composableBuilder(
    column: $table.parentName,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get needsSync =>
      $composableBuilder(column: $table.needsSync, builder: (column) => column);

  GeneratedColumn<String> get syncOperation => $composableBuilder(
    column: $table.syncOperation,
    builder: (column) => column,
  );

  GeneratedColumn<int> get syncTimestamp => $composableBuilder(
    column: $table.syncTimestamp,
    builder: (column) => column,
  );
}

class $$AreasTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AreasTableTable,
          AreasTableData,
          $$AreasTableTableFilterComposer,
          $$AreasTableTableOrderingComposer,
          $$AreasTableTableAnnotationComposer,
          $$AreasTableTableCreateCompanionBuilder,
          $$AreasTableTableUpdateCompanionBuilder,
          (
            AreasTableData,
            BaseReferences<_$AppDatabase, $AreasTableTable, AreasTableData>,
          ),
          AreasTableData,
          PrefetchHooks Function()
        > {
  $$AreasTableTableTableManager(_$AppDatabase db, $AreasTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$AreasTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () => $$AreasTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$AreasTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int?> parentId = const Value.absent(),
                Value<String?> parentName = const Value.absent(),
                Value<bool> needsSync = const Value.absent(),
                Value<String> syncOperation = const Value.absent(),
                Value<int> syncTimestamp = const Value.absent(),
              }) => AreasTableCompanion(
                id: id,
                name: name,
                parentId: parentId,
                parentName: parentName,
                needsSync: needsSync,
                syncOperation: syncOperation,
                syncTimestamp: syncTimestamp,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                Value<int?> parentId = const Value.absent(),
                Value<String?> parentName = const Value.absent(),
                Value<bool> needsSync = const Value.absent(),
                Value<String> syncOperation = const Value.absent(),
                Value<int> syncTimestamp = const Value.absent(),
              }) => AreasTableCompanion.insert(
                id: id,
                name: name,
                parentId: parentId,
                parentName: parentName,
                needsSync: needsSync,
                syncOperation: syncOperation,
                syncTimestamp: syncTimestamp,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AreasTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AreasTableTable,
      AreasTableData,
      $$AreasTableTableFilterComposer,
      $$AreasTableTableOrderingComposer,
      $$AreasTableTableAnnotationComposer,
      $$AreasTableTableCreateCompanionBuilder,
      $$AreasTableTableUpdateCompanionBuilder,
      (
        AreasTableData,
        BaseReferences<_$AppDatabase, $AreasTableTable, AreasTableData>,
      ),
      AreasTableData,
      PrefetchHooks Function()
    >;
typedef $$ServicesTableTableCreateCompanionBuilder =
    ServicesTableCompanion Function({
      Value<int> id,
      required String name,
      required int price,
      Value<String> inputMode,
      Value<bool> needsSync,
      Value<String> syncOperation,
      Value<int> syncTimestamp,
    });
typedef $$ServicesTableTableUpdateCompanionBuilder =
    ServicesTableCompanion Function({
      Value<int> id,
      Value<String> name,
      Value<int> price,
      Value<String> inputMode,
      Value<bool> needsSync,
      Value<String> syncOperation,
      Value<int> syncTimestamp,
    });

class $$ServicesTableTableFilterComposer
    extends Composer<_$AppDatabase, $ServicesTableTable> {
  $$ServicesTableTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get inputMode => $composableBuilder(
    column: $table.inputMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get needsSync => $composableBuilder(
    column: $table.needsSync,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncOperation => $composableBuilder(
    column: $table.syncOperation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get syncTimestamp => $composableBuilder(
    column: $table.syncTimestamp,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ServicesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ServicesTableTable> {
  $$ServicesTableTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get inputMode => $composableBuilder(
    column: $table.inputMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get needsSync => $composableBuilder(
    column: $table.needsSync,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncOperation => $composableBuilder(
    column: $table.syncOperation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get syncTimestamp => $composableBuilder(
    column: $table.syncTimestamp,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ServicesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ServicesTableTable> {
  $$ServicesTableTableAnnotationComposer({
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

  GeneratedColumn<int> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  GeneratedColumn<String> get inputMode =>
      $composableBuilder(column: $table.inputMode, builder: (column) => column);

  GeneratedColumn<bool> get needsSync =>
      $composableBuilder(column: $table.needsSync, builder: (column) => column);

  GeneratedColumn<String> get syncOperation => $composableBuilder(
    column: $table.syncOperation,
    builder: (column) => column,
  );

  GeneratedColumn<int> get syncTimestamp => $composableBuilder(
    column: $table.syncTimestamp,
    builder: (column) => column,
  );
}

class $$ServicesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ServicesTableTable,
          ServicesTableData,
          $$ServicesTableTableFilterComposer,
          $$ServicesTableTableOrderingComposer,
          $$ServicesTableTableAnnotationComposer,
          $$ServicesTableTableCreateCompanionBuilder,
          $$ServicesTableTableUpdateCompanionBuilder,
          (
            ServicesTableData,
            BaseReferences<
              _$AppDatabase,
              $ServicesTableTable,
              ServicesTableData
            >,
          ),
          ServicesTableData,
          PrefetchHooks Function()
        > {
  $$ServicesTableTableTableManager(_$AppDatabase db, $ServicesTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$ServicesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () =>
                  $$ServicesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$ServicesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> price = const Value.absent(),
                Value<String> inputMode = const Value.absent(),
                Value<bool> needsSync = const Value.absent(),
                Value<String> syncOperation = const Value.absent(),
                Value<int> syncTimestamp = const Value.absent(),
              }) => ServicesTableCompanion(
                id: id,
                name: name,
                price: price,
                inputMode: inputMode,
                needsSync: needsSync,
                syncOperation: syncOperation,
                syncTimestamp: syncTimestamp,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String name,
                required int price,
                Value<String> inputMode = const Value.absent(),
                Value<bool> needsSync = const Value.absent(),
                Value<String> syncOperation = const Value.absent(),
                Value<int> syncTimestamp = const Value.absent(),
              }) => ServicesTableCompanion.insert(
                id: id,
                name: name,
                price: price,
                inputMode: inputMode,
                needsSync: needsSync,
                syncOperation: syncOperation,
                syncTimestamp: syncTimestamp,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ServicesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ServicesTableTable,
      ServicesTableData,
      $$ServicesTableTableFilterComposer,
      $$ServicesTableTableOrderingComposer,
      $$ServicesTableTableAnnotationComposer,
      $$ServicesTableTableCreateCompanionBuilder,
      $$ServicesTableTableUpdateCompanionBuilder,
      (
        ServicesTableData,
        BaseReferences<_$AppDatabase, $ServicesTableTable, ServicesTableData>,
      ),
      ServicesTableData,
      PrefetchHooks Function()
    >;
typedef $$OrderServicesTableTableCreateCompanionBuilder =
    OrderServicesTableCompanion Function({
      Value<int> id,
      required int orderId,
      required int serviceId,
      required int count,
      Value<String?> description,
      Value<String?> serviceName,
    });
typedef $$OrderServicesTableTableUpdateCompanionBuilder =
    OrderServicesTableCompanion Function({
      Value<int> id,
      Value<int> orderId,
      Value<int> serviceId,
      Value<int> count,
      Value<String?> description,
      Value<String?> serviceName,
    });

class $$OrderServicesTableTableFilterComposer
    extends Composer<_$AppDatabase, $OrderServicesTableTable> {
  $$OrderServicesTableTableFilterComposer({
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

  ColumnFilters<int> get orderId => $composableBuilder(
    column: $table.orderId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serviceId => $composableBuilder(
    column: $table.serviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get count => $composableBuilder(
    column: $table.count,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get serviceName => $composableBuilder(
    column: $table.serviceName,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OrderServicesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $OrderServicesTableTable> {
  $$OrderServicesTableTableOrderingComposer({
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

  ColumnOrderings<int> get orderId => $composableBuilder(
    column: $table.orderId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serviceId => $composableBuilder(
    column: $table.serviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get count => $composableBuilder(
    column: $table.count,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get serviceName => $composableBuilder(
    column: $table.serviceName,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OrderServicesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $OrderServicesTableTable> {
  $$OrderServicesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get orderId =>
      $composableBuilder(column: $table.orderId, builder: (column) => column);

  GeneratedColumn<int> get serviceId =>
      $composableBuilder(column: $table.serviceId, builder: (column) => column);

  GeneratedColumn<int> get count =>
      $composableBuilder(column: $table.count, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get serviceName => $composableBuilder(
    column: $table.serviceName,
    builder: (column) => column,
  );
}

class $$OrderServicesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OrderServicesTableTable,
          OrderServicesTableData,
          $$OrderServicesTableTableFilterComposer,
          $$OrderServicesTableTableOrderingComposer,
          $$OrderServicesTableTableAnnotationComposer,
          $$OrderServicesTableTableCreateCompanionBuilder,
          $$OrderServicesTableTableUpdateCompanionBuilder,
          (
            OrderServicesTableData,
            BaseReferences<
              _$AppDatabase,
              $OrderServicesTableTable,
              OrderServicesTableData
            >,
          ),
          OrderServicesTableData,
          PrefetchHooks Function()
        > {
  $$OrderServicesTableTableTableManager(
    _$AppDatabase db,
    $OrderServicesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$OrderServicesTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer:
              () => $$OrderServicesTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$OrderServicesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> orderId = const Value.absent(),
                Value<int> serviceId = const Value.absent(),
                Value<int> count = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<String?> serviceName = const Value.absent(),
              }) => OrderServicesTableCompanion(
                id: id,
                orderId: orderId,
                serviceId: serviceId,
                count: count,
                description: description,
                serviceName: serviceName,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int orderId,
                required int serviceId,
                required int count,
                Value<String?> description = const Value.absent(),
                Value<String?> serviceName = const Value.absent(),
              }) => OrderServicesTableCompanion.insert(
                id: id,
                orderId: orderId,
                serviceId: serviceId,
                count: count,
                description: description,
                serviceName: serviceName,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OrderServicesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OrderServicesTableTable,
      OrderServicesTableData,
      $$OrderServicesTableTableFilterComposer,
      $$OrderServicesTableTableOrderingComposer,
      $$OrderServicesTableTableAnnotationComposer,
      $$OrderServicesTableTableCreateCompanionBuilder,
      $$OrderServicesTableTableUpdateCompanionBuilder,
      (
        OrderServicesTableData,
        BaseReferences<
          _$AppDatabase,
          $OrderServicesTableTable,
          OrderServicesTableData
        >,
      ),
      OrderServicesTableData,
      PrefetchHooks Function()
    >;
typedef $$OfflineOrdersTableTableCreateCompanionBuilder =
    OfflineOrdersTableCompanion Function({
      Value<int> id,
      required String customerName,
      required String customerFamily,
      required String customerMobile,
      Value<String?> customerMobile2,
      required String address,
      required int areaId,
      Value<String?> areaName,
      required String receiveDate,
      Value<bool> payStatus,
      Value<String?> latitude,
      Value<String?> longitude,
      Value<int> shippingCost,
      Value<int> discount,
      required String createdAt,
      Value<String?> requestId,
      Value<int?> serverOrderId,
      Value<int?> totalPrice,
      Value<int?> payPrice,
      Value<int?> transPrice,
      Value<String?> serverStatus,
      Value<int?> serverStatusId,
      Value<String?> syncedAt,
      Value<bool> isSynced,
    });
typedef $$OfflineOrdersTableTableUpdateCompanionBuilder =
    OfflineOrdersTableCompanion Function({
      Value<int> id,
      Value<String> customerName,
      Value<String> customerFamily,
      Value<String> customerMobile,
      Value<String?> customerMobile2,
      Value<String> address,
      Value<int> areaId,
      Value<String?> areaName,
      Value<String> receiveDate,
      Value<bool> payStatus,
      Value<String?> latitude,
      Value<String?> longitude,
      Value<int> shippingCost,
      Value<int> discount,
      Value<String> createdAt,
      Value<String?> requestId,
      Value<int?> serverOrderId,
      Value<int?> totalPrice,
      Value<int?> payPrice,
      Value<int?> transPrice,
      Value<String?> serverStatus,
      Value<int?> serverStatusId,
      Value<String?> syncedAt,
      Value<bool> isSynced,
    });

class $$OfflineOrdersTableTableFilterComposer
    extends Composer<_$AppDatabase, $OfflineOrdersTableTable> {
  $$OfflineOrdersTableTableFilterComposer({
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

  ColumnFilters<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerFamily => $composableBuilder(
    column: $table.customerFamily,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerMobile => $composableBuilder(
    column: $table.customerMobile,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get customerMobile2 => $composableBuilder(
    column: $table.customerMobile2,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get areaId => $composableBuilder(
    column: $table.areaId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get areaName => $composableBuilder(
    column: $table.areaName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get receiveDate => $composableBuilder(
    column: $table.receiveDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get payStatus => $composableBuilder(
    column: $table.payStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get shippingCost => $composableBuilder(
    column: $table.shippingCost,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get discount => $composableBuilder(
    column: $table.discount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get requestId => $composableBuilder(
    column: $table.requestId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverOrderId => $composableBuilder(
    column: $table.serverOrderId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalPrice => $composableBuilder(
    column: $table.totalPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get payPrice => $composableBuilder(
    column: $table.payPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get transPrice => $composableBuilder(
    column: $table.transPrice,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get serverStatus => $composableBuilder(
    column: $table.serverStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serverStatusId => $composableBuilder(
    column: $table.serverStatusId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OfflineOrdersTableTableOrderingComposer
    extends Composer<_$AppDatabase, $OfflineOrdersTableTable> {
  $$OfflineOrdersTableTableOrderingComposer({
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

  ColumnOrderings<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerFamily => $composableBuilder(
    column: $table.customerFamily,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerMobile => $composableBuilder(
    column: $table.customerMobile,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get customerMobile2 => $composableBuilder(
    column: $table.customerMobile2,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get areaId => $composableBuilder(
    column: $table.areaId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get areaName => $composableBuilder(
    column: $table.areaName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get receiveDate => $composableBuilder(
    column: $table.receiveDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get payStatus => $composableBuilder(
    column: $table.payStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get shippingCost => $composableBuilder(
    column: $table.shippingCost,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get discount => $composableBuilder(
    column: $table.discount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get requestId => $composableBuilder(
    column: $table.requestId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverOrderId => $composableBuilder(
    column: $table.serverOrderId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalPrice => $composableBuilder(
    column: $table.totalPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get payPrice => $composableBuilder(
    column: $table.payPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get transPrice => $composableBuilder(
    column: $table.transPrice,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get serverStatus => $composableBuilder(
    column: $table.serverStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serverStatusId => $composableBuilder(
    column: $table.serverStatusId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSynced => $composableBuilder(
    column: $table.isSynced,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OfflineOrdersTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $OfflineOrdersTableTable> {
  $$OfflineOrdersTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get customerName => $composableBuilder(
    column: $table.customerName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customerFamily => $composableBuilder(
    column: $table.customerFamily,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customerMobile => $composableBuilder(
    column: $table.customerMobile,
    builder: (column) => column,
  );

  GeneratedColumn<String> get customerMobile2 => $composableBuilder(
    column: $table.customerMobile2,
    builder: (column) => column,
  );

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<int> get areaId =>
      $composableBuilder(column: $table.areaId, builder: (column) => column);

  GeneratedColumn<String> get areaName =>
      $composableBuilder(column: $table.areaName, builder: (column) => column);

  GeneratedColumn<String> get receiveDate => $composableBuilder(
    column: $table.receiveDate,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get payStatus =>
      $composableBuilder(column: $table.payStatus, builder: (column) => column);

  GeneratedColumn<String> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<String> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<int> get shippingCost => $composableBuilder(
    column: $table.shippingCost,
    builder: (column) => column,
  );

  GeneratedColumn<int> get discount =>
      $composableBuilder(column: $table.discount, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get requestId =>
      $composableBuilder(column: $table.requestId, builder: (column) => column);

  GeneratedColumn<int> get serverOrderId => $composableBuilder(
    column: $table.serverOrderId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalPrice => $composableBuilder(
    column: $table.totalPrice,
    builder: (column) => column,
  );

  GeneratedColumn<int> get payPrice =>
      $composableBuilder(column: $table.payPrice, builder: (column) => column);

  GeneratedColumn<int> get transPrice => $composableBuilder(
    column: $table.transPrice,
    builder: (column) => column,
  );

  GeneratedColumn<String> get serverStatus => $composableBuilder(
    column: $table.serverStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get serverStatusId => $composableBuilder(
    column: $table.serverStatusId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get syncedAt =>
      $composableBuilder(column: $table.syncedAt, builder: (column) => column);

  GeneratedColumn<bool> get isSynced =>
      $composableBuilder(column: $table.isSynced, builder: (column) => column);
}

class $$OfflineOrdersTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OfflineOrdersTableTable,
          OfflineOrdersTableData,
          $$OfflineOrdersTableTableFilterComposer,
          $$OfflineOrdersTableTableOrderingComposer,
          $$OfflineOrdersTableTableAnnotationComposer,
          $$OfflineOrdersTableTableCreateCompanionBuilder,
          $$OfflineOrdersTableTableUpdateCompanionBuilder,
          (
            OfflineOrdersTableData,
            BaseReferences<
              _$AppDatabase,
              $OfflineOrdersTableTable,
              OfflineOrdersTableData
            >,
          ),
          OfflineOrdersTableData,
          PrefetchHooks Function()
        > {
  $$OfflineOrdersTableTableTableManager(
    _$AppDatabase db,
    $OfflineOrdersTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$OfflineOrdersTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer:
              () => $$OfflineOrdersTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$OfflineOrdersTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> customerName = const Value.absent(),
                Value<String> customerFamily = const Value.absent(),
                Value<String> customerMobile = const Value.absent(),
                Value<String?> customerMobile2 = const Value.absent(),
                Value<String> address = const Value.absent(),
                Value<int> areaId = const Value.absent(),
                Value<String?> areaName = const Value.absent(),
                Value<String> receiveDate = const Value.absent(),
                Value<bool> payStatus = const Value.absent(),
                Value<String?> latitude = const Value.absent(),
                Value<String?> longitude = const Value.absent(),
                Value<int> shippingCost = const Value.absent(),
                Value<int> discount = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String?> requestId = const Value.absent(),
                Value<int?> serverOrderId = const Value.absent(),
                Value<int?> totalPrice = const Value.absent(),
                Value<int?> payPrice = const Value.absent(),
                Value<int?> transPrice = const Value.absent(),
                Value<String?> serverStatus = const Value.absent(),
                Value<int?> serverStatusId = const Value.absent(),
                Value<String?> syncedAt = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
              }) => OfflineOrdersTableCompanion(
                id: id,
                customerName: customerName,
                customerFamily: customerFamily,
                customerMobile: customerMobile,
                customerMobile2: customerMobile2,
                address: address,
                areaId: areaId,
                areaName: areaName,
                receiveDate: receiveDate,
                payStatus: payStatus,
                latitude: latitude,
                longitude: longitude,
                shippingCost: shippingCost,
                discount: discount,
                createdAt: createdAt,
                requestId: requestId,
                serverOrderId: serverOrderId,
                totalPrice: totalPrice,
                payPrice: payPrice,
                transPrice: transPrice,
                serverStatus: serverStatus,
                serverStatusId: serverStatusId,
                syncedAt: syncedAt,
                isSynced: isSynced,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String customerName,
                required String customerFamily,
                required String customerMobile,
                Value<String?> customerMobile2 = const Value.absent(),
                required String address,
                required int areaId,
                Value<String?> areaName = const Value.absent(),
                required String receiveDate,
                Value<bool> payStatus = const Value.absent(),
                Value<String?> latitude = const Value.absent(),
                Value<String?> longitude = const Value.absent(),
                Value<int> shippingCost = const Value.absent(),
                Value<int> discount = const Value.absent(),
                required String createdAt,
                Value<String?> requestId = const Value.absent(),
                Value<int?> serverOrderId = const Value.absent(),
                Value<int?> totalPrice = const Value.absent(),
                Value<int?> payPrice = const Value.absent(),
                Value<int?> transPrice = const Value.absent(),
                Value<String?> serverStatus = const Value.absent(),
                Value<int?> serverStatusId = const Value.absent(),
                Value<String?> syncedAt = const Value.absent(),
                Value<bool> isSynced = const Value.absent(),
              }) => OfflineOrdersTableCompanion.insert(
                id: id,
                customerName: customerName,
                customerFamily: customerFamily,
                customerMobile: customerMobile,
                customerMobile2: customerMobile2,
                address: address,
                areaId: areaId,
                areaName: areaName,
                receiveDate: receiveDate,
                payStatus: payStatus,
                latitude: latitude,
                longitude: longitude,
                shippingCost: shippingCost,
                discount: discount,
                createdAt: createdAt,
                requestId: requestId,
                serverOrderId: serverOrderId,
                totalPrice: totalPrice,
                payPrice: payPrice,
                transPrice: transPrice,
                serverStatus: serverStatus,
                serverStatusId: serverStatusId,
                syncedAt: syncedAt,
                isSynced: isSynced,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OfflineOrdersTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OfflineOrdersTableTable,
      OfflineOrdersTableData,
      $$OfflineOrdersTableTableFilterComposer,
      $$OfflineOrdersTableTableOrderingComposer,
      $$OfflineOrdersTableTableAnnotationComposer,
      $$OfflineOrdersTableTableCreateCompanionBuilder,
      $$OfflineOrdersTableTableUpdateCompanionBuilder,
      (
        OfflineOrdersTableData,
        BaseReferences<
          _$AppDatabase,
          $OfflineOrdersTableTable,
          OfflineOrdersTableData
        >,
      ),
      OfflineOrdersTableData,
      PrefetchHooks Function()
    >;
typedef $$OfflineOrderServicesTableTableCreateCompanionBuilder =
    OfflineOrderServicesTableCompanion Function({
      Value<int> id,
      required int offlineOrderId,
      required int serviceId,
      Value<String?> serviceName,
      required int count,
      Value<String?> description,
      Value<int> price,
      Value<int?> meter,
    });
typedef $$OfflineOrderServicesTableTableUpdateCompanionBuilder =
    OfflineOrderServicesTableCompanion Function({
      Value<int> id,
      Value<int> offlineOrderId,
      Value<int> serviceId,
      Value<String?> serviceName,
      Value<int> count,
      Value<String?> description,
      Value<int> price,
      Value<int?> meter,
    });

class $$OfflineOrderServicesTableTableFilterComposer
    extends Composer<_$AppDatabase, $OfflineOrderServicesTableTable> {
  $$OfflineOrderServicesTableTableFilterComposer({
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

  ColumnFilters<int> get offlineOrderId => $composableBuilder(
    column: $table.offlineOrderId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get serviceId => $composableBuilder(
    column: $table.serviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get serviceName => $composableBuilder(
    column: $table.serviceName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get count => $composableBuilder(
    column: $table.count,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get meter => $composableBuilder(
    column: $table.meter,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OfflineOrderServicesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $OfflineOrderServicesTableTable> {
  $$OfflineOrderServicesTableTableOrderingComposer({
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

  ColumnOrderings<int> get offlineOrderId => $composableBuilder(
    column: $table.offlineOrderId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get serviceId => $composableBuilder(
    column: $table.serviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get serviceName => $composableBuilder(
    column: $table.serviceName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get count => $composableBuilder(
    column: $table.count,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get meter => $composableBuilder(
    column: $table.meter,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OfflineOrderServicesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $OfflineOrderServicesTableTable> {
  $$OfflineOrderServicesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get offlineOrderId => $composableBuilder(
    column: $table.offlineOrderId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get serviceId =>
      $composableBuilder(column: $table.serviceId, builder: (column) => column);

  GeneratedColumn<String> get serviceName => $composableBuilder(
    column: $table.serviceName,
    builder: (column) => column,
  );

  GeneratedColumn<int> get count =>
      $composableBuilder(column: $table.count, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<int> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  GeneratedColumn<int> get meter =>
      $composableBuilder(column: $table.meter, builder: (column) => column);
}

class $$OfflineOrderServicesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OfflineOrderServicesTableTable,
          OfflineOrderServicesTableData,
          $$OfflineOrderServicesTableTableFilterComposer,
          $$OfflineOrderServicesTableTableOrderingComposer,
          $$OfflineOrderServicesTableTableAnnotationComposer,
          $$OfflineOrderServicesTableTableCreateCompanionBuilder,
          $$OfflineOrderServicesTableTableUpdateCompanionBuilder,
          (
            OfflineOrderServicesTableData,
            BaseReferences<
              _$AppDatabase,
              $OfflineOrderServicesTableTable,
              OfflineOrderServicesTableData
            >,
          ),
          OfflineOrderServicesTableData,
          PrefetchHooks Function()
        > {
  $$OfflineOrderServicesTableTableTableManager(
    _$AppDatabase db,
    $OfflineOrderServicesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$OfflineOrderServicesTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer:
              () => $$OfflineOrderServicesTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer:
              () => $$OfflineOrderServicesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> offlineOrderId = const Value.absent(),
                Value<int> serviceId = const Value.absent(),
                Value<String?> serviceName = const Value.absent(),
                Value<int> count = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<int> price = const Value.absent(),
                Value<int?> meter = const Value.absent(),
              }) => OfflineOrderServicesTableCompanion(
                id: id,
                offlineOrderId: offlineOrderId,
                serviceId: serviceId,
                serviceName: serviceName,
                count: count,
                description: description,
                price: price,
                meter: meter,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int offlineOrderId,
                required int serviceId,
                Value<String?> serviceName = const Value.absent(),
                required int count,
                Value<String?> description = const Value.absent(),
                Value<int> price = const Value.absent(),
                Value<int?> meter = const Value.absent(),
              }) => OfflineOrderServicesTableCompanion.insert(
                id: id,
                offlineOrderId: offlineOrderId,
                serviceId: serviceId,
                serviceName: serviceName,
                count: count,
                description: description,
                price: price,
                meter: meter,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OfflineOrderServicesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OfflineOrderServicesTableTable,
      OfflineOrderServicesTableData,
      $$OfflineOrderServicesTableTableFilterComposer,
      $$OfflineOrderServicesTableTableOrderingComposer,
      $$OfflineOrderServicesTableTableAnnotationComposer,
      $$OfflineOrderServicesTableTableCreateCompanionBuilder,
      $$OfflineOrderServicesTableTableUpdateCompanionBuilder,
      (
        OfflineOrderServicesTableData,
        BaseReferences<
          _$AppDatabase,
          $OfflineOrderServicesTableTable,
          OfflineOrderServicesTableData
        >,
      ),
      OfflineOrderServicesTableData,
      PrefetchHooks Function()
    >;
typedef $$CustomersTableTableCreateCompanionBuilder =
    CustomersTableCompanion Function({
      Value<int> id,
      Value<String?> name,
      Value<String?> family,
      Value<String?> fullName,
      required String mobile,
      Value<String?> mobile2,
      Value<String?> address,
      required int areaId,
      Value<String?> areaName,
      Value<bool> needsSync,
      Value<String> syncOperation,
      Value<int?> syncTimestamp,
    });
typedef $$CustomersTableTableUpdateCompanionBuilder =
    CustomersTableCompanion Function({
      Value<int> id,
      Value<String?> name,
      Value<String?> family,
      Value<String?> fullName,
      Value<String> mobile,
      Value<String?> mobile2,
      Value<String?> address,
      Value<int> areaId,
      Value<String?> areaName,
      Value<bool> needsSync,
      Value<String> syncOperation,
      Value<int?> syncTimestamp,
    });

class $$CustomersTableTableFilterComposer
    extends Composer<_$AppDatabase, $CustomersTableTable> {
  $$CustomersTableTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get family => $composableBuilder(
    column: $table.family,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mobile => $composableBuilder(
    column: $table.mobile,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mobile2 => $composableBuilder(
    column: $table.mobile2,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get areaId => $composableBuilder(
    column: $table.areaId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get areaName => $composableBuilder(
    column: $table.areaName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get needsSync => $composableBuilder(
    column: $table.needsSync,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncOperation => $composableBuilder(
    column: $table.syncOperation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get syncTimestamp => $composableBuilder(
    column: $table.syncTimestamp,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CustomersTableTableOrderingComposer
    extends Composer<_$AppDatabase, $CustomersTableTable> {
  $$CustomersTableTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get family => $composableBuilder(
    column: $table.family,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fullName => $composableBuilder(
    column: $table.fullName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mobile => $composableBuilder(
    column: $table.mobile,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mobile2 => $composableBuilder(
    column: $table.mobile2,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get areaId => $composableBuilder(
    column: $table.areaId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get areaName => $composableBuilder(
    column: $table.areaName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get needsSync => $composableBuilder(
    column: $table.needsSync,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncOperation => $composableBuilder(
    column: $table.syncOperation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get syncTimestamp => $composableBuilder(
    column: $table.syncTimestamp,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CustomersTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $CustomersTableTable> {
  $$CustomersTableTableAnnotationComposer({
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

  GeneratedColumn<String> get family =>
      $composableBuilder(column: $table.family, builder: (column) => column);

  GeneratedColumn<String> get fullName =>
      $composableBuilder(column: $table.fullName, builder: (column) => column);

  GeneratedColumn<String> get mobile =>
      $composableBuilder(column: $table.mobile, builder: (column) => column);

  GeneratedColumn<String> get mobile2 =>
      $composableBuilder(column: $table.mobile2, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<int> get areaId =>
      $composableBuilder(column: $table.areaId, builder: (column) => column);

  GeneratedColumn<String> get areaName =>
      $composableBuilder(column: $table.areaName, builder: (column) => column);

  GeneratedColumn<bool> get needsSync =>
      $composableBuilder(column: $table.needsSync, builder: (column) => column);

  GeneratedColumn<String> get syncOperation => $composableBuilder(
    column: $table.syncOperation,
    builder: (column) => column,
  );

  GeneratedColumn<int> get syncTimestamp => $composableBuilder(
    column: $table.syncTimestamp,
    builder: (column) => column,
  );
}

class $$CustomersTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CustomersTableTable,
          CustomersTableData,
          $$CustomersTableTableFilterComposer,
          $$CustomersTableTableOrderingComposer,
          $$CustomersTableTableAnnotationComposer,
          $$CustomersTableTableCreateCompanionBuilder,
          $$CustomersTableTableUpdateCompanionBuilder,
          (
            CustomersTableData,
            BaseReferences<
              _$AppDatabase,
              $CustomersTableTable,
              CustomersTableData
            >,
          ),
          CustomersTableData,
          PrefetchHooks Function()
        > {
  $$CustomersTableTableTableManager(
    _$AppDatabase db,
    $CustomersTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer:
              () => $$CustomersTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer:
              () =>
                  $$CustomersTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer:
              () => $$CustomersTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> name = const Value.absent(),
                Value<String?> family = const Value.absent(),
                Value<String?> fullName = const Value.absent(),
                Value<String> mobile = const Value.absent(),
                Value<String?> mobile2 = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<int> areaId = const Value.absent(),
                Value<String?> areaName = const Value.absent(),
                Value<bool> needsSync = const Value.absent(),
                Value<String> syncOperation = const Value.absent(),
                Value<int?> syncTimestamp = const Value.absent(),
              }) => CustomersTableCompanion(
                id: id,
                name: name,
                family: family,
                fullName: fullName,
                mobile: mobile,
                mobile2: mobile2,
                address: address,
                areaId: areaId,
                areaName: areaName,
                needsSync: needsSync,
                syncOperation: syncOperation,
                syncTimestamp: syncTimestamp,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String?> name = const Value.absent(),
                Value<String?> family = const Value.absent(),
                Value<String?> fullName = const Value.absent(),
                required String mobile,
                Value<String?> mobile2 = const Value.absent(),
                Value<String?> address = const Value.absent(),
                required int areaId,
                Value<String?> areaName = const Value.absent(),
                Value<bool> needsSync = const Value.absent(),
                Value<String> syncOperation = const Value.absent(),
                Value<int?> syncTimestamp = const Value.absent(),
              }) => CustomersTableCompanion.insert(
                id: id,
                name: name,
                family: family,
                fullName: fullName,
                mobile: mobile,
                mobile2: mobile2,
                address: address,
                areaId: areaId,
                areaName: areaName,
                needsSync: needsSync,
                syncOperation: syncOperation,
                syncTimestamp: syncTimestamp,
              ),
          withReferenceMapper:
              (p0) =>
                  p0
                      .map(
                        (e) => (
                          e.readTable(table),
                          BaseReferences(db, table, e),
                        ),
                      )
                      .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CustomersTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CustomersTableTable,
      CustomersTableData,
      $$CustomersTableTableFilterComposer,
      $$CustomersTableTableOrderingComposer,
      $$CustomersTableTableAnnotationComposer,
      $$CustomersTableTableCreateCompanionBuilder,
      $$CustomersTableTableUpdateCompanionBuilder,
      (
        CustomersTableData,
        BaseReferences<_$AppDatabase, $CustomersTableTable, CustomersTableData>,
      ),
      CustomersTableData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$RequestsTableTableTableManager get requestsTable =>
      $$RequestsTableTableTableManager(_db, _db.requestsTable);
  $$OrdersTableTableTableManager get ordersTable =>
      $$OrdersTableTableTableManager(_db, _db.ordersTable);
  $$AreasTableTableTableManager get areasTable =>
      $$AreasTableTableTableManager(_db, _db.areasTable);
  $$ServicesTableTableTableManager get servicesTable =>
      $$ServicesTableTableTableManager(_db, _db.servicesTable);
  $$OrderServicesTableTableTableManager get orderServicesTable =>
      $$OrderServicesTableTableTableManager(_db, _db.orderServicesTable);
  $$OfflineOrdersTableTableTableManager get offlineOrdersTable =>
      $$OfflineOrdersTableTableTableManager(_db, _db.offlineOrdersTable);
  $$OfflineOrderServicesTableTableTableManager get offlineOrderServicesTable =>
      $$OfflineOrderServicesTableTableTableManager(
        _db,
        _db.offlineOrderServicesTable,
      );
  $$CustomersTableTableTableManager get customersTable =>
      $$CustomersTableTableTableManager(_db, _db.customersTable);
}
