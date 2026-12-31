// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'users_export_me200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const UsersExportMe200ResponseFormatVersionEnum
    _$usersExportMe200ResponseFormatVersionEnum_n1 =
    const UsersExportMe200ResponseFormatVersionEnum._('n1');

UsersExportMe200ResponseFormatVersionEnum
    _$usersExportMe200ResponseFormatVersionEnumValueOf(String name) {
  switch (name) {
    case 'n1':
      return _$usersExportMe200ResponseFormatVersionEnum_n1;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<UsersExportMe200ResponseFormatVersionEnum>
    _$usersExportMe200ResponseFormatVersionEnumValues = BuiltSet<
        UsersExportMe200ResponseFormatVersionEnum>(const <UsersExportMe200ResponseFormatVersionEnum>[
  _$usersExportMe200ResponseFormatVersionEnum_n1,
]);

Serializer<UsersExportMe200ResponseFormatVersionEnum>
    _$usersExportMe200ResponseFormatVersionEnumSerializer =
    _$UsersExportMe200ResponseFormatVersionEnumSerializer();

class _$UsersExportMe200ResponseFormatVersionEnumSerializer
    implements PrimitiveSerializer<UsersExportMe200ResponseFormatVersionEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'n1': '1',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    '1': 'n1',
  };

  @override
  final Iterable<Type> types = const <Type>[
    UsersExportMe200ResponseFormatVersionEnum
  ];
  @override
  final String wireName = 'UsersExportMe200ResponseFormatVersionEnum';

  @override
  Object serialize(Serializers serializers,
          UsersExportMe200ResponseFormatVersionEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  UsersExportMe200ResponseFormatVersionEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      UsersExportMe200ResponseFormatVersionEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$UsersExportMe200Response extends UsersExportMe200Response {
  @override
  final UsersExportMe200ResponseFormatVersionEnum formatVersion;
  @override
  final String exportedAt;
  @override
  final UsersExportMe200ResponseUser user;
  @override
  final BuiltMap<String, JsonObject?> tools;

  factory _$UsersExportMe200Response(
          [void Function(UsersExportMe200ResponseBuilder)? updates]) =>
      (UsersExportMe200ResponseBuilder()..update(updates))._build();

  _$UsersExportMe200Response._(
      {required this.formatVersion,
      required this.exportedAt,
      required this.user,
      required this.tools})
      : super._();
  @override
  UsersExportMe200Response rebuild(
          void Function(UsersExportMe200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UsersExportMe200ResponseBuilder toBuilder() =>
      UsersExportMe200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UsersExportMe200Response &&
        formatVersion == other.formatVersion &&
        exportedAt == other.exportedAt &&
        user == other.user &&
        tools == other.tools;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, formatVersion.hashCode);
    _$hash = $jc(_$hash, exportedAt.hashCode);
    _$hash = $jc(_$hash, user.hashCode);
    _$hash = $jc(_$hash, tools.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UsersExportMe200Response')
          ..add('formatVersion', formatVersion)
          ..add('exportedAt', exportedAt)
          ..add('user', user)
          ..add('tools', tools))
        .toString();
  }
}

class UsersExportMe200ResponseBuilder
    implements
        Builder<UsersExportMe200Response, UsersExportMe200ResponseBuilder> {
  _$UsersExportMe200Response? _$v;

  UsersExportMe200ResponseFormatVersionEnum? _formatVersion;
  UsersExportMe200ResponseFormatVersionEnum? get formatVersion =>
      _$this._formatVersion;
  set formatVersion(UsersExportMe200ResponseFormatVersionEnum? formatVersion) =>
      _$this._formatVersion = formatVersion;

  String? _exportedAt;
  String? get exportedAt => _$this._exportedAt;
  set exportedAt(String? exportedAt) => _$this._exportedAt = exportedAt;

  UsersExportMe200ResponseUserBuilder? _user;
  UsersExportMe200ResponseUserBuilder get user =>
      _$this._user ??= UsersExportMe200ResponseUserBuilder();
  set user(UsersExportMe200ResponseUserBuilder? user) => _$this._user = user;

  MapBuilder<String, JsonObject?>? _tools;
  MapBuilder<String, JsonObject?> get tools =>
      _$this._tools ??= MapBuilder<String, JsonObject?>();
  set tools(MapBuilder<String, JsonObject?>? tools) => _$this._tools = tools;

  UsersExportMe200ResponseBuilder() {
    UsersExportMe200Response._defaults(this);
  }

  UsersExportMe200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _formatVersion = $v.formatVersion;
      _exportedAt = $v.exportedAt;
      _user = $v.user.toBuilder();
      _tools = $v.tools.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UsersExportMe200Response other) {
    _$v = other as _$UsersExportMe200Response;
  }

  @override
  void update(void Function(UsersExportMe200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UsersExportMe200Response build() => _build();

  _$UsersExportMe200Response _build() {
    _$UsersExportMe200Response _$result;
    try {
      _$result = _$v ??
          _$UsersExportMe200Response._(
            formatVersion: BuiltValueNullFieldError.checkNotNull(
                formatVersion, r'UsersExportMe200Response', 'formatVersion'),
            exportedAt: BuiltValueNullFieldError.checkNotNull(
                exportedAt, r'UsersExportMe200Response', 'exportedAt'),
            user: user.build(),
            tools: tools.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'user';
        user.build();
        _$failedField = 'tools';
        tools.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'UsersExportMe200Response', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
