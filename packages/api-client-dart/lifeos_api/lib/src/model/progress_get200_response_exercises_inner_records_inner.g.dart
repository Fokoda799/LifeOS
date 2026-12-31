// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'progress_get200_response_exercises_inner_records_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum
    _$progressGet200ResponseExercisesInnerRecordsInnerTypeEnum_maxWeight =
    const ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum._(
        'maxWeight');
const ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum
    _$progressGet200ResponseExercisesInnerRecordsInnerTypeEnum_est1rm =
    const ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum._('est1rm');
const ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum
    _$progressGet200ResponseExercisesInnerRecordsInnerTypeEnum_maxReps =
    const ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum._('maxReps');
const ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum
    _$progressGet200ResponseExercisesInnerRecordsInnerTypeEnum_maxSeconds =
    const ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum._(
        'maxSeconds');
const ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum
    _$progressGet200ResponseExercisesInnerRecordsInnerTypeEnum_maxDistance =
    const ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum._(
        'maxDistance');
const ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum
    _$progressGet200ResponseExercisesInnerRecordsInnerTypeEnum_bestPace =
    const ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum._(
        'bestPace');
const ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum
    _$progressGet200ResponseExercisesInnerRecordsInnerTypeEnum_bestTotal =
    const ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum._(
        'bestTotal');

ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum
    _$progressGet200ResponseExercisesInnerRecordsInnerTypeEnumValueOf(
        String name) {
  switch (name) {
    case 'maxWeight':
      return _$progressGet200ResponseExercisesInnerRecordsInnerTypeEnum_maxWeight;
    case 'est1rm':
      return _$progressGet200ResponseExercisesInnerRecordsInnerTypeEnum_est1rm;
    case 'maxReps':
      return _$progressGet200ResponseExercisesInnerRecordsInnerTypeEnum_maxReps;
    case 'maxSeconds':
      return _$progressGet200ResponseExercisesInnerRecordsInnerTypeEnum_maxSeconds;
    case 'maxDistance':
      return _$progressGet200ResponseExercisesInnerRecordsInnerTypeEnum_maxDistance;
    case 'bestPace':
      return _$progressGet200ResponseExercisesInnerRecordsInnerTypeEnum_bestPace;
    case 'bestTotal':
      return _$progressGet200ResponseExercisesInnerRecordsInnerTypeEnum_bestTotal;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum>
    _$progressGet200ResponseExercisesInnerRecordsInnerTypeEnumValues = BuiltSet<
        ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum>(const <ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum>[
  _$progressGet200ResponseExercisesInnerRecordsInnerTypeEnum_maxWeight,
  _$progressGet200ResponseExercisesInnerRecordsInnerTypeEnum_est1rm,
  _$progressGet200ResponseExercisesInnerRecordsInnerTypeEnum_maxReps,
  _$progressGet200ResponseExercisesInnerRecordsInnerTypeEnum_maxSeconds,
  _$progressGet200ResponseExercisesInnerRecordsInnerTypeEnum_maxDistance,
  _$progressGet200ResponseExercisesInnerRecordsInnerTypeEnum_bestPace,
  _$progressGet200ResponseExercisesInnerRecordsInnerTypeEnum_bestTotal,
]);

Serializer<ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum>
    _$progressGet200ResponseExercisesInnerRecordsInnerTypeEnumSerializer =
    _$ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnumSerializer();

class _$ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnumSerializer
    implements
        PrimitiveSerializer<
            ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'maxWeight': 'maxWeight',
    'est1rm': 'est1rm',
    'maxReps': 'maxReps',
    'maxSeconds': 'maxSeconds',
    'maxDistance': 'maxDistance',
    'bestPace': 'bestPace',
    'bestTotal': 'bestTotal',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'maxWeight': 'maxWeight',
    'est1rm': 'est1rm',
    'maxReps': 'maxReps',
    'maxSeconds': 'maxSeconds',
    'maxDistance': 'maxDistance',
    'bestPace': 'bestPace',
    'bestTotal': 'bestTotal',
  };

  @override
  final Iterable<Type> types = const <Type>[
    ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum
  ];
  @override
  final String wireName =
      'ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum';

  @override
  Object serialize(Serializers serializers,
          ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$ProgressGet200ResponseExercisesInnerRecordsInner
    extends ProgressGet200ResponseExercisesInnerRecordsInner {
  @override
  final ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum type;
  @override
  final num value;
  @override
  final DateTime at;
  @override
  final int? reps;

  factory _$ProgressGet200ResponseExercisesInnerRecordsInner(
          [void Function(
                  ProgressGet200ResponseExercisesInnerRecordsInnerBuilder)?
              updates]) =>
      (ProgressGet200ResponseExercisesInnerRecordsInnerBuilder()
            ..update(updates))
          ._build();

  _$ProgressGet200ResponseExercisesInnerRecordsInner._(
      {required this.type, required this.value, required this.at, this.reps})
      : super._();
  @override
  ProgressGet200ResponseExercisesInnerRecordsInner rebuild(
          void Function(ProgressGet200ResponseExercisesInnerRecordsInnerBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ProgressGet200ResponseExercisesInnerRecordsInnerBuilder toBuilder() =>
      ProgressGet200ResponseExercisesInnerRecordsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ProgressGet200ResponseExercisesInnerRecordsInner &&
        type == other.type &&
        value == other.value &&
        at == other.at &&
        reps == other.reps;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jc(_$hash, value.hashCode);
    _$hash = $jc(_$hash, at.hashCode);
    _$hash = $jc(_$hash, reps.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'ProgressGet200ResponseExercisesInnerRecordsInner')
          ..add('type', type)
          ..add('value', value)
          ..add('at', at)
          ..add('reps', reps))
        .toString();
  }
}

class ProgressGet200ResponseExercisesInnerRecordsInnerBuilder
    implements
        Builder<ProgressGet200ResponseExercisesInnerRecordsInner,
            ProgressGet200ResponseExercisesInnerRecordsInnerBuilder> {
  _$ProgressGet200ResponseExercisesInnerRecordsInner? _$v;

  ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum? _type;
  ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum? get type =>
      _$this._type;
  set type(ProgressGet200ResponseExercisesInnerRecordsInnerTypeEnum? type) =>
      _$this._type = type;

  num? _value;
  num? get value => _$this._value;
  set value(num? value) => _$this._value = value;

  DateTime? _at;
  DateTime? get at => _$this._at;
  set at(DateTime? at) => _$this._at = at;

  int? _reps;
  int? get reps => _$this._reps;
  set reps(int? reps) => _$this._reps = reps;

  ProgressGet200ResponseExercisesInnerRecordsInnerBuilder() {
    ProgressGet200ResponseExercisesInnerRecordsInner._defaults(this);
  }

  ProgressGet200ResponseExercisesInnerRecordsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _type = $v.type;
      _value = $v.value;
      _at = $v.at;
      _reps = $v.reps;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ProgressGet200ResponseExercisesInnerRecordsInner other) {
    _$v = other as _$ProgressGet200ResponseExercisesInnerRecordsInner;
  }

  @override
  void update(
      void Function(ProgressGet200ResponseExercisesInnerRecordsInnerBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  ProgressGet200ResponseExercisesInnerRecordsInner build() => _build();

  _$ProgressGet200ResponseExercisesInnerRecordsInner _build() {
    final _$result = _$v ??
        _$ProgressGet200ResponseExercisesInnerRecordsInner._(
          type: BuiltValueNullFieldError.checkNotNull(type,
              r'ProgressGet200ResponseExercisesInnerRecordsInner', 'type'),
          value: BuiltValueNullFieldError.checkNotNull(value,
              r'ProgressGet200ResponseExercisesInnerRecordsInner', 'value'),
          at: BuiltValueNullFieldError.checkNotNull(
              at, r'ProgressGet200ResponseExercisesInnerRecordsInner', 'at'),
          reps: reps,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
