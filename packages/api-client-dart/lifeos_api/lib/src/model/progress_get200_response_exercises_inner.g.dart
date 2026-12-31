// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'progress_get200_response_exercises_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ProgressGet200ResponseExercisesInnerKindEnum
    _$progressGet200ResponseExercisesInnerKindEnum_weightReps =
    const ProgressGet200ResponseExercisesInnerKindEnum._('weightReps');
const ProgressGet200ResponseExercisesInnerKindEnum
    _$progressGet200ResponseExercisesInnerKindEnum_reps =
    const ProgressGet200ResponseExercisesInnerKindEnum._('reps');
const ProgressGet200ResponseExercisesInnerKindEnum
    _$progressGet200ResponseExercisesInnerKindEnum_time =
    const ProgressGet200ResponseExercisesInnerKindEnum._('time');
const ProgressGet200ResponseExercisesInnerKindEnum
    _$progressGet200ResponseExercisesInnerKindEnum_distanceTime =
    const ProgressGet200ResponseExercisesInnerKindEnum._('distanceTime');

ProgressGet200ResponseExercisesInnerKindEnum
    _$progressGet200ResponseExercisesInnerKindEnumValueOf(String name) {
  switch (name) {
    case 'weightReps':
      return _$progressGet200ResponseExercisesInnerKindEnum_weightReps;
    case 'reps':
      return _$progressGet200ResponseExercisesInnerKindEnum_reps;
    case 'time':
      return _$progressGet200ResponseExercisesInnerKindEnum_time;
    case 'distanceTime':
      return _$progressGet200ResponseExercisesInnerKindEnum_distanceTime;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ProgressGet200ResponseExercisesInnerKindEnum>
    _$progressGet200ResponseExercisesInnerKindEnumValues = BuiltSet<
        ProgressGet200ResponseExercisesInnerKindEnum>(const <ProgressGet200ResponseExercisesInnerKindEnum>[
  _$progressGet200ResponseExercisesInnerKindEnum_weightReps,
  _$progressGet200ResponseExercisesInnerKindEnum_reps,
  _$progressGet200ResponseExercisesInnerKindEnum_time,
  _$progressGet200ResponseExercisesInnerKindEnum_distanceTime,
]);

Serializer<ProgressGet200ResponseExercisesInnerKindEnum>
    _$progressGet200ResponseExercisesInnerKindEnumSerializer =
    _$ProgressGet200ResponseExercisesInnerKindEnumSerializer();

class _$ProgressGet200ResponseExercisesInnerKindEnumSerializer
    implements
        PrimitiveSerializer<ProgressGet200ResponseExercisesInnerKindEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'weightReps': 'weight_reps',
    'reps': 'reps',
    'time': 'time',
    'distanceTime': 'distance_time',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'weight_reps': 'weightReps',
    'reps': 'reps',
    'time': 'time',
    'distance_time': 'distanceTime',
  };

  @override
  final Iterable<Type> types = const <Type>[
    ProgressGet200ResponseExercisesInnerKindEnum
  ];
  @override
  final String wireName = 'ProgressGet200ResponseExercisesInnerKindEnum';

  @override
  Object serialize(Serializers serializers,
          ProgressGet200ResponseExercisesInnerKindEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  ProgressGet200ResponseExercisesInnerKindEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      ProgressGet200ResponseExercisesInnerKindEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$ProgressGet200ResponseExercisesInner
    extends ProgressGet200ResponseExercisesInner {
  @override
  final String exerciseId;
  @override
  final ProgressGet200ResponseExercisesInnerKindEnum kind;
  @override
  final BuiltList<ProgressGet200ResponseExercisesInnerPointsInner> points;
  @override
  final BuiltList<ProgressGet200ResponseExercisesInnerRecordsInner> records;

  factory _$ProgressGet200ResponseExercisesInner(
          [void Function(ProgressGet200ResponseExercisesInnerBuilder)?
              updates]) =>
      (ProgressGet200ResponseExercisesInnerBuilder()..update(updates))._build();

  _$ProgressGet200ResponseExercisesInner._(
      {required this.exerciseId,
      required this.kind,
      required this.points,
      required this.records})
      : super._();
  @override
  ProgressGet200ResponseExercisesInner rebuild(
          void Function(ProgressGet200ResponseExercisesInnerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ProgressGet200ResponseExercisesInnerBuilder toBuilder() =>
      ProgressGet200ResponseExercisesInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ProgressGet200ResponseExercisesInner &&
        exerciseId == other.exerciseId &&
        kind == other.kind &&
        points == other.points &&
        records == other.records;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, exerciseId.hashCode);
    _$hash = $jc(_$hash, kind.hashCode);
    _$hash = $jc(_$hash, points.hashCode);
    _$hash = $jc(_$hash, records.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ProgressGet200ResponseExercisesInner')
          ..add('exerciseId', exerciseId)
          ..add('kind', kind)
          ..add('points', points)
          ..add('records', records))
        .toString();
  }
}

class ProgressGet200ResponseExercisesInnerBuilder
    implements
        Builder<ProgressGet200ResponseExercisesInner,
            ProgressGet200ResponseExercisesInnerBuilder> {
  _$ProgressGet200ResponseExercisesInner? _$v;

  String? _exerciseId;
  String? get exerciseId => _$this._exerciseId;
  set exerciseId(String? exerciseId) => _$this._exerciseId = exerciseId;

  ProgressGet200ResponseExercisesInnerKindEnum? _kind;
  ProgressGet200ResponseExercisesInnerKindEnum? get kind => _$this._kind;
  set kind(ProgressGet200ResponseExercisesInnerKindEnum? kind) =>
      _$this._kind = kind;

  ListBuilder<ProgressGet200ResponseExercisesInnerPointsInner>? _points;
  ListBuilder<ProgressGet200ResponseExercisesInnerPointsInner> get points =>
      _$this._points ??=
          ListBuilder<ProgressGet200ResponseExercisesInnerPointsInner>();
  set points(
          ListBuilder<ProgressGet200ResponseExercisesInnerPointsInner>?
              points) =>
      _$this._points = points;

  ListBuilder<ProgressGet200ResponseExercisesInnerRecordsInner>? _records;
  ListBuilder<ProgressGet200ResponseExercisesInnerRecordsInner> get records =>
      _$this._records ??=
          ListBuilder<ProgressGet200ResponseExercisesInnerRecordsInner>();
  set records(
          ListBuilder<ProgressGet200ResponseExercisesInnerRecordsInner>?
              records) =>
      _$this._records = records;

  ProgressGet200ResponseExercisesInnerBuilder() {
    ProgressGet200ResponseExercisesInner._defaults(this);
  }

  ProgressGet200ResponseExercisesInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _exerciseId = $v.exerciseId;
      _kind = $v.kind;
      _points = $v.points.toBuilder();
      _records = $v.records.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ProgressGet200ResponseExercisesInner other) {
    _$v = other as _$ProgressGet200ResponseExercisesInner;
  }

  @override
  void update(
      void Function(ProgressGet200ResponseExercisesInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ProgressGet200ResponseExercisesInner build() => _build();

  _$ProgressGet200ResponseExercisesInner _build() {
    _$ProgressGet200ResponseExercisesInner _$result;
    try {
      _$result = _$v ??
          _$ProgressGet200ResponseExercisesInner._(
            exerciseId: BuiltValueNullFieldError.checkNotNull(exerciseId,
                r'ProgressGet200ResponseExercisesInner', 'exerciseId'),
            kind: BuiltValueNullFieldError.checkNotNull(
                kind, r'ProgressGet200ResponseExercisesInner', 'kind'),
            points: points.build(),
            records: records.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'points';
        points.build();
        _$failedField = 'records';
        records.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'ProgressGet200ResponseExercisesInner',
            _$failedField,
            e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
