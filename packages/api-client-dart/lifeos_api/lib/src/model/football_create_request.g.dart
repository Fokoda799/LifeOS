// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'football_create_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const FootballCreateRequestKindEnum
    _$footballCreateRequestKindEnum_teamTraining =
    const FootballCreateRequestKindEnum._('teamTraining');
const FootballCreateRequestKindEnum _$footballCreateRequestKindEnum_match =
    const FootballCreateRequestKindEnum._('match');
const FootballCreateRequestKindEnum _$footballCreateRequestKindEnum_solo =
    const FootballCreateRequestKindEnum._('solo');
const FootballCreateRequestKindEnum _$footballCreateRequestKindEnum_other =
    const FootballCreateRequestKindEnum._('other');

FootballCreateRequestKindEnum _$footballCreateRequestKindEnumValueOf(
    String name) {
  switch (name) {
    case 'teamTraining':
      return _$footballCreateRequestKindEnum_teamTraining;
    case 'match':
      return _$footballCreateRequestKindEnum_match;
    case 'solo':
      return _$footballCreateRequestKindEnum_solo;
    case 'other':
      return _$footballCreateRequestKindEnum_other;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<FootballCreateRequestKindEnum>
    _$footballCreateRequestKindEnumValues = BuiltSet<
        FootballCreateRequestKindEnum>(const <FootballCreateRequestKindEnum>[
  _$footballCreateRequestKindEnum_teamTraining,
  _$footballCreateRequestKindEnum_match,
  _$footballCreateRequestKindEnum_solo,
  _$footballCreateRequestKindEnum_other,
]);

Serializer<FootballCreateRequestKindEnum>
    _$footballCreateRequestKindEnumSerializer =
    _$FootballCreateRequestKindEnumSerializer();

class _$FootballCreateRequestKindEnumSerializer
    implements PrimitiveSerializer<FootballCreateRequestKindEnum> {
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
  final Iterable<Type> types = const <Type>[FootballCreateRequestKindEnum];
  @override
  final String wireName = 'FootballCreateRequestKindEnum';

  @override
  Object serialize(
          Serializers serializers, FootballCreateRequestKindEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  FootballCreateRequestKindEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      FootballCreateRequestKindEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$FootballCreateRequest extends FootballCreateRequest {
  @override
  final Date date;
  @override
  final FootballCreateRequestKindEnum kind;
  @override
  final int durationMinutes;
  @override
  final int intensity;
  @override
  final num? distanceKm;
  @override
  final String? notes;

  factory _$FootballCreateRequest(
          [void Function(FootballCreateRequestBuilder)? updates]) =>
      (FootballCreateRequestBuilder()..update(updates))._build();

  _$FootballCreateRequest._(
      {required this.date,
      required this.kind,
      required this.durationMinutes,
      required this.intensity,
      this.distanceKm,
      this.notes})
      : super._();
  @override
  FootballCreateRequest rebuild(
          void Function(FootballCreateRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  FootballCreateRequestBuilder toBuilder() =>
      FootballCreateRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is FootballCreateRequest &&
        date == other.date &&
        kind == other.kind &&
        durationMinutes == other.durationMinutes &&
        intensity == other.intensity &&
        distanceKm == other.distanceKm &&
        notes == other.notes;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, date.hashCode);
    _$hash = $jc(_$hash, kind.hashCode);
    _$hash = $jc(_$hash, durationMinutes.hashCode);
    _$hash = $jc(_$hash, intensity.hashCode);
    _$hash = $jc(_$hash, distanceKm.hashCode);
    _$hash = $jc(_$hash, notes.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'FootballCreateRequest')
          ..add('date', date)
          ..add('kind', kind)
          ..add('durationMinutes', durationMinutes)
          ..add('intensity', intensity)
          ..add('distanceKm', distanceKm)
          ..add('notes', notes))
        .toString();
  }
}

class FootballCreateRequestBuilder
    implements Builder<FootballCreateRequest, FootballCreateRequestBuilder> {
  _$FootballCreateRequest? _$v;

  Date? _date;
  Date? get date => _$this._date;
  set date(Date? date) => _$this._date = date;

  FootballCreateRequestKindEnum? _kind;
  FootballCreateRequestKindEnum? get kind => _$this._kind;
  set kind(FootballCreateRequestKindEnum? kind) => _$this._kind = kind;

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

  FootballCreateRequestBuilder() {
    FootballCreateRequest._defaults(this);
  }

  FootballCreateRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _date = $v.date;
      _kind = $v.kind;
      _durationMinutes = $v.durationMinutes;
      _intensity = $v.intensity;
      _distanceKm = $v.distanceKm;
      _notes = $v.notes;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(FootballCreateRequest other) {
    _$v = other as _$FootballCreateRequest;
  }

  @override
  void update(void Function(FootballCreateRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  FootballCreateRequest build() => _build();

  _$FootballCreateRequest _build() {
    final _$result = _$v ??
        _$FootballCreateRequest._(
          date: BuiltValueNullFieldError.checkNotNull(
              date, r'FootballCreateRequest', 'date'),
          kind: BuiltValueNullFieldError.checkNotNull(
              kind, r'FootballCreateRequest', 'kind'),
          durationMinutes: BuiltValueNullFieldError.checkNotNull(
              durationMinutes, r'FootballCreateRequest', 'durationMinutes'),
          intensity: BuiltValueNullFieldError.checkNotNull(
              intensity, r'FootballCreateRequest', 'intensity'),
          distanceKm: distanceKm,
          notes: notes,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
