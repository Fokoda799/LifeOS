// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'football_list200_response_entries_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const FootballList200ResponseEntriesInnerKindEnum
    _$footballList200ResponseEntriesInnerKindEnum_teamTraining =
    const FootballList200ResponseEntriesInnerKindEnum._('teamTraining');
const FootballList200ResponseEntriesInnerKindEnum
    _$footballList200ResponseEntriesInnerKindEnum_match =
    const FootballList200ResponseEntriesInnerKindEnum._('match');
const FootballList200ResponseEntriesInnerKindEnum
    _$footballList200ResponseEntriesInnerKindEnum_solo =
    const FootballList200ResponseEntriesInnerKindEnum._('solo');
const FootballList200ResponseEntriesInnerKindEnum
    _$footballList200ResponseEntriesInnerKindEnum_other =
    const FootballList200ResponseEntriesInnerKindEnum._('other');

FootballList200ResponseEntriesInnerKindEnum
    _$footballList200ResponseEntriesInnerKindEnumValueOf(String name) {
  switch (name) {
    case 'teamTraining':
      return _$footballList200ResponseEntriesInnerKindEnum_teamTraining;
    case 'match':
      return _$footballList200ResponseEntriesInnerKindEnum_match;
    case 'solo':
      return _$footballList200ResponseEntriesInnerKindEnum_solo;
    case 'other':
      return _$footballList200ResponseEntriesInnerKindEnum_other;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<FootballList200ResponseEntriesInnerKindEnum>
    _$footballList200ResponseEntriesInnerKindEnumValues = BuiltSet<
        FootballList200ResponseEntriesInnerKindEnum>(const <FootballList200ResponseEntriesInnerKindEnum>[
  _$footballList200ResponseEntriesInnerKindEnum_teamTraining,
  _$footballList200ResponseEntriesInnerKindEnum_match,
  _$footballList200ResponseEntriesInnerKindEnum_solo,
  _$footballList200ResponseEntriesInnerKindEnum_other,
]);

Serializer<FootballList200ResponseEntriesInnerKindEnum>
    _$footballList200ResponseEntriesInnerKindEnumSerializer =
    _$FootballList200ResponseEntriesInnerKindEnumSerializer();

class _$FootballList200ResponseEntriesInnerKindEnumSerializer
    implements
        PrimitiveSerializer<FootballList200ResponseEntriesInnerKindEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'teamTraining': 'team_training',
    'match': 'match',
    'solo': 'solo',
    'other': 'other',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'team_training': 'teamTraining',
    'match': 'match',
    'solo': 'solo',
    'other': 'other',
  };

  @override
  final Iterable<Type> types = const <Type>[
    FootballList200ResponseEntriesInnerKindEnum
  ];
  @override
  final String wireName = 'FootballList200ResponseEntriesInnerKindEnum';

  @override
  Object serialize(Serializers serializers,
          FootballList200ResponseEntriesInnerKindEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  FootballList200ResponseEntriesInnerKindEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      FootballList200ResponseEntriesInnerKindEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$FootballList200ResponseEntriesInner
    extends FootballList200ResponseEntriesInner {
  @override
  final String id;
  @override
  final Date date;
  @override
  final FootballList200ResponseEntriesInnerKindEnum kind;
  @override
  final int durationMinutes;
  @override
  final int intensity;
  @override
  final num? distanceKm;
  @override
  final String? notes;
  @override
  final int load;
  @override
  final DateTime createdAt;

  factory _$FootballList200ResponseEntriesInner(
          [void Function(FootballList200ResponseEntriesInnerBuilder)?
              updates]) =>
      (FootballList200ResponseEntriesInnerBuilder()..update(updates))._build();

  _$FootballList200ResponseEntriesInner._(
      {required this.id,
      required this.date,
      required this.kind,
      required this.durationMinutes,
      required this.intensity,
      this.distanceKm,
      this.notes,
      required this.load,
      required this.createdAt})
      : super._();
  @override
  FootballList200ResponseEntriesInner rebuild(
          void Function(FootballList200ResponseEntriesInnerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  FootballList200ResponseEntriesInnerBuilder toBuilder() =>
      FootballList200ResponseEntriesInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is FootballList200ResponseEntriesInner &&
        id == other.id &&
        date == other.date &&
        kind == other.kind &&
        durationMinutes == other.durationMinutes &&
        intensity == other.intensity &&
        distanceKm == other.distanceKm &&
        notes == other.notes &&
        load == other.load &&
        createdAt == other.createdAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, date.hashCode);
    _$hash = $jc(_$hash, kind.hashCode);
    _$hash = $jc(_$hash, durationMinutes.hashCode);
    _$hash = $jc(_$hash, intensity.hashCode);
    _$hash = $jc(_$hash, distanceKm.hashCode);
    _$hash = $jc(_$hash, notes.hashCode);
    _$hash = $jc(_$hash, load.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'FootballList200ResponseEntriesInner')
          ..add('id', id)
          ..add('date', date)
          ..add('kind', kind)
          ..add('durationMinutes', durationMinutes)
          ..add('intensity', intensity)
          ..add('distanceKm', distanceKm)
          ..add('notes', notes)
          ..add('load', load)
          ..add('createdAt', createdAt))
        .toString();
  }
}

class FootballList200ResponseEntriesInnerBuilder
    implements
        Builder<FootballList200ResponseEntriesInner,
            FootballList200ResponseEntriesInnerBuilder> {
  _$FootballList200ResponseEntriesInner? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  Date? _date;
  Date? get date => _$this._date;
  set date(Date? date) => _$this._date = date;

  FootballList200ResponseEntriesInnerKindEnum? _kind;
  FootballList200ResponseEntriesInnerKindEnum? get kind => _$this._kind;
  set kind(FootballList200ResponseEntriesInnerKindEnum? kind) =>
      _$this._kind = kind;

  int? _durationMinutes;
  int? get durationMinutes => _$this._durationMinutes;
  set durationMinutes(int? durationMinutes) =>
      _$this._durationMinutes = durationMinutes;

  int? _intensity;
  int? get intensity => _$this._intensity;
  set intensity(int? intensity) => _$this._intensity = intensity;

  num? _distanceKm;
  num? get distanceKm => _$this._distanceKm;
  set distanceKm(num? distanceKm) => _$this._distanceKm = distanceKm;

  String? _notes;
  String? get notes => _$this._notes;
  set notes(String? notes) => _$this._notes = notes;

  int? _load;
  int? get load => _$this._load;
  set load(int? load) => _$this._load = load;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  FootballList200ResponseEntriesInnerBuilder() {
    FootballList200ResponseEntriesInner._defaults(this);
  }

  FootballList200ResponseEntriesInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _date = $v.date;
      _kind = $v.kind;
      _durationMinutes = $v.durationMinutes;
      _intensity = $v.intensity;
      _distanceKm = $v.distanceKm;
      _notes = $v.notes;
      _load = $v.load;
      _createdAt = $v.createdAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(FootballList200ResponseEntriesInner other) {
    _$v = other as _$FootballList200ResponseEntriesInner;
  }

  @override
  void update(
      void Function(FootballList200ResponseEntriesInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  FootballList200ResponseEntriesInner build() => _build();

  _$FootballList200ResponseEntriesInner _build() {
    final _$result = _$v ??
        _$FootballList200ResponseEntriesInner._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'FootballList200ResponseEntriesInner', 'id'),
          date: BuiltValueNullFieldError.checkNotNull(
              date, r'FootballList200ResponseEntriesInner', 'date'),
          kind: BuiltValueNullFieldError.checkNotNull(
              kind, r'FootballList200ResponseEntriesInner', 'kind'),
          durationMinutes: BuiltValueNullFieldError.checkNotNull(
              durationMinutes,
              r'FootballList200ResponseEntriesInner',
              'durationMinutes'),
          intensity: BuiltValueNullFieldError.checkNotNull(
              intensity, r'FootballList200ResponseEntriesInner', 'intensity'),
          distanceKm: distanceKm,
          notes: notes,
          load: BuiltValueNullFieldError.checkNotNull(
              load, r'FootballList200ResponseEntriesInner', 'load'),
          createdAt: BuiltValueNullFieldError.checkNotNull(
              createdAt, r'FootballList200ResponseEntriesInner', 'createdAt'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
