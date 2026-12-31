// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_tools_list200_response_tools_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const UserToolsList200ResponseToolsInnerToolIdEnum
    _$userToolsList200ResponseToolsInnerToolIdEnum_money =
    const UserToolsList200ResponseToolsInnerToolIdEnum._('money');
const UserToolsList200ResponseToolsInnerToolIdEnum
    _$userToolsList200ResponseToolsInnerToolIdEnum_tasks =
    const UserToolsList200ResponseToolsInnerToolIdEnum._('tasks');
const UserToolsList200ResponseToolsInnerToolIdEnum
    _$userToolsList200ResponseToolsInnerToolIdEnum_training =
    const UserToolsList200ResponseToolsInnerToolIdEnum._('training');

UserToolsList200ResponseToolsInnerToolIdEnum
    _$userToolsList200ResponseToolsInnerToolIdEnumValueOf(String name) {
  switch (name) {
    case 'money':
      return _$userToolsList200ResponseToolsInnerToolIdEnum_money;
    case 'tasks':
      return _$userToolsList200ResponseToolsInnerToolIdEnum_tasks;
    case 'training':
      return _$userToolsList200ResponseToolsInnerToolIdEnum_training;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<UserToolsList200ResponseToolsInnerToolIdEnum>
    _$userToolsList200ResponseToolsInnerToolIdEnumValues = BuiltSet<
        UserToolsList200ResponseToolsInnerToolIdEnum>(const <UserToolsList200ResponseToolsInnerToolIdEnum>[
  _$userToolsList200ResponseToolsInnerToolIdEnum_money,
  _$userToolsList200ResponseToolsInnerToolIdEnum_tasks,
  _$userToolsList200ResponseToolsInnerToolIdEnum_training,
]);

Serializer<UserToolsList200ResponseToolsInnerToolIdEnum>
    _$userToolsList200ResponseToolsInnerToolIdEnumSerializer =
    _$UserToolsList200ResponseToolsInnerToolIdEnumSerializer();

class _$UserToolsList200ResponseToolsInnerToolIdEnumSerializer
    implements
        PrimitiveSerializer<UserToolsList200ResponseToolsInnerToolIdEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'money': 'money',
    'tasks': 'tasks',
    'training': 'training',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'money': 'money',
    'tasks': 'tasks',
    'training': 'training',
  };

  @override
  final Iterable<Type> types = const <Type>[
    UserToolsList200ResponseToolsInnerToolIdEnum
  ];
  @override
  final String wireName = 'UserToolsList200ResponseToolsInnerToolIdEnum';

  @override
  Object serialize(Serializers serializers,
          UserToolsList200ResponseToolsInnerToolIdEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  UserToolsList200ResponseToolsInnerToolIdEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      UserToolsList200ResponseToolsInnerToolIdEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$UserToolsList200ResponseToolsInner
    extends UserToolsList200ResponseToolsInner {
  @override
  final UserToolsList200ResponseToolsInnerToolIdEnum toolId;
  @override
  final DateTime addedAt;
  @override
  final DateTime? removedAt;
  @override
  final DateTime? deletionScheduledFor;

  factory _$UserToolsList200ResponseToolsInner(
          [void Function(UserToolsList200ResponseToolsInnerBuilder)?
              updates]) =>
      (UserToolsList200ResponseToolsInnerBuilder()..update(updates))._build();

  _$UserToolsList200ResponseToolsInner._(
      {required this.toolId,
      required this.addedAt,
      this.removedAt,
      this.deletionScheduledFor})
      : super._();
  @override
  UserToolsList200ResponseToolsInner rebuild(
          void Function(UserToolsList200ResponseToolsInnerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UserToolsList200ResponseToolsInnerBuilder toBuilder() =>
      UserToolsList200ResponseToolsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UserToolsList200ResponseToolsInner &&
        toolId == other.toolId &&
        addedAt == other.addedAt &&
        removedAt == other.removedAt &&
        deletionScheduledFor == other.deletionScheduledFor;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, toolId.hashCode);
    _$hash = $jc(_$hash, addedAt.hashCode);
    _$hash = $jc(_$hash, removedAt.hashCode);
    _$hash = $jc(_$hash, deletionScheduledFor.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UserToolsList200ResponseToolsInner')
          ..add('toolId', toolId)
          ..add('addedAt', addedAt)
          ..add('removedAt', removedAt)
          ..add('deletionScheduledFor', deletionScheduledFor))
        .toString();
  }
}

class UserToolsList200ResponseToolsInnerBuilder
    implements
        Builder<UserToolsList200ResponseToolsInner,
            UserToolsList200ResponseToolsInnerBuilder> {
  _$UserToolsList200ResponseToolsInner? _$v;

  UserToolsList200ResponseToolsInnerToolIdEnum? _toolId;
  UserToolsList200ResponseToolsInnerToolIdEnum? get toolId => _$this._toolId;
  set toolId(UserToolsList200ResponseToolsInnerToolIdEnum? toolId) =>
      _$this._toolId = toolId;

  DateTime? _addedAt;
  DateTime? get addedAt => _$this._addedAt;
  set addedAt(DateTime? addedAt) => _$this._addedAt = addedAt;

  DateTime? _removedAt;
  DateTime? get removedAt => _$this._removedAt;
  set removedAt(DateTime? removedAt) => _$this._removedAt = removedAt;

  DateTime? _deletionScheduledFor;
  DateTime? get deletionScheduledFor => _$this._deletionScheduledFor;
  set deletionScheduledFor(DateTime? deletionScheduledFor) =>
      _$this._deletionScheduledFor = deletionScheduledFor;

  UserToolsList200ResponseToolsInnerBuilder() {
    UserToolsList200ResponseToolsInner._defaults(this);
  }

  UserToolsList200ResponseToolsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _toolId = $v.toolId;
      _addedAt = $v.addedAt;
      _removedAt = $v.removedAt;
      _deletionScheduledFor = $v.deletionScheduledFor;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UserToolsList200ResponseToolsInner other) {
    _$v = other as _$UserToolsList200ResponseToolsInner;
  }

  @override
  void update(
      void Function(UserToolsList200ResponseToolsInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UserToolsList200ResponseToolsInner build() => _build();

  _$UserToolsList200ResponseToolsInner _build() {
    final _$result = _$v ??
        _$UserToolsList200ResponseToolsInner._(
          toolId: BuiltValueNullFieldError.checkNotNull(
              toolId, r'UserToolsList200ResponseToolsInner', 'toolId'),
          addedAt: BuiltValueNullFieldError.checkNotNull(
              addedAt, r'UserToolsList200ResponseToolsInner', 'addedAt'),
          removedAt: removedAt,
          deletionScheduledFor: deletionScheduledFor,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
