// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'football_update_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const FootballUpdateRequestKindEnum
    _$footballUpdateRequestKindEnum_teamTraining =
    const FootballUpdateRequestKindEnum._('teamTraining');
const FootballUpdateRequestKindEnum _$footballUpdateRequestKindEnum_match =
    const FootballUpdateRequestKindEnum._('match');
const FootballUpdateRequestKindEnum _$footballUpdateRequestKindEnum_solo =
    const FootballUpdateRequestKindEnum._('solo');
const FootballUpdateRequestKindEnum _$footballUpdateRequestKindEnum_other =
    const FootballUpdateRequestKindEnum._('other');

FootballUpdateRequestKindEnum _$footballUpdateRequestKindEnumValueOf(
    String name) {
  switch (name) {
    case 'teamTraining':
      return _$footballUpdateRequestKindEnum_teamTraining;
    case 'match':
      return _$footballUpdateRequestKindEnum_match;
    case 'solo':
      return _$footballUpdateRequestKindEnum_solo;
    case 'other':
      return _$footballUpdateRequestKindEnum_other;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<FootballUpdateRequestKindEnum>
    _$footballUpdateRequestKindEnumValues = BuiltSet<
        FootballUpdateRequestKindEnum>(const <FootballUpdateRequestKindEnum>[
  _$footballUpdateRequestKindEnum_teamTraining,
  _$footballUpdateRequestKindEnum_match,
  _$footballUpdateRequestKindEnum_solo,
  _$footballUpdateRequestKindEnum_other,
]);

Serializer<FootballUpdateRequestKindEnum>
    _$footballUpdateRequestKindEnumSerializer =
    _$FootballUpdateRequestKindEnumSerializer();

class _$FootballUpdateRequestKindEnumSerializer
    implements PrimitiveSerializer<FootballUpdateRequestKindEnum> {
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
  final Iterable<Type> types = const <Type>[FootballUpdateRequestKindEnum];
  @override
  final String wireName = 'FootballUpdateRequestKindEnum';

  @override
  Object serialize(
          Serializers serializers, FootballUpdateRequestKindEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  FootballUpdateRequestKindEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      FootballUpdateRequestKindEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$FootballUpdateRequest extends FootballUpdateRequest {
  @override
  final Date? date;
  @override
  final FootballUpdateRequestKindEnum? kind;
  @override
  final int? durationMinutes;
  @override
  final int? intensity;
  @override
  final num? distanceKm;
  @override
  final String? notes;

  factory _$FootballUpdateRequest(
          [void Function(FootballUpdateRequestBuilder)? updates]) =>
      (FootballUpdateRequestBuilder()..update(updates))._build();

  _$FootballUpdateRequest._(
      {this.date,
      this.kind,
      this.durationMinutes,
      this.intensity,
      this.distanceKm,
      this.notes})
      : super._();
  @override
  FootballUpdateRequest rebuild(
          void Function(FootballUpdateRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  FootballUpdateRequestBuilder toBuilder() =>
      FootballUpdateRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is FootballUpdateRequest &&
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
    return (newBuiltValueToStringHelper(r'FootballUpdateRequest')
          ..add('date', date)
          ..add('kind', kind)
          ..add('durationMinutes', durationMinutes)
          ..add('intensity', intensity)
          ..add('distanceKm', distanceKm)
          ..add('notes', notes))
        .toString();
  }
}

class FootballUpdateRequestBuilder
    implements Builder<FootballUpdateRequest, FootballUpdateRequestBuilder> {
  _$FootballUpdateRequest? _$v;

  Date? _date;
  Date? get date => _$this._date;
  set date(Date? date) => _$this._date = date;

  FootballUpdateRequestKindEnum? _kind;
  FootballUpdateRequestKindEnum? get kind => _$this._kind;
  set kind(FootballUpdateRequestKindEnum? kind) => _$this._kind = kind;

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

  FootballUpdateRequestBuilder() {
    FootballUpdateRequest._defaults(this);
  }

  FootballUpdateRequestBuilder get _$this {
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
  void replace(FootballUpdateRequest other) {
    _$v = other as _$FootballUpdateRequest;
  }

  @override
  void update(void Function(FootballUpdateRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  FootballUpdateRequest build() => _build();

  _$FootballUpdateRequest _build() {
    final _$result = _$v ??
        _$FootballUpdateRequest._(
          date: date,
          kind: kind,
          durationMinutes: durationMinutes,
          intensity: intensity,
          distanceKm: distanceKm,
          notes: notes,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
