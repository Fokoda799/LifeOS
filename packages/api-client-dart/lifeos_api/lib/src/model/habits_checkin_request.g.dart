// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'habits_checkin_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$HabitsCheckinRequest extends HabitsCheckinRequest {
  @override
  final Date day;
  @override
  final bool done;

  factory _$HabitsCheckinRequest(
          [void Function(HabitsCheckinRequestBuilder)? updates]) =>
      (HabitsCheckinRequestBuilder()..update(updates))._build();

  _$HabitsCheckinRequest._({required this.day, required this.done}) : super._();
  @override
  HabitsCheckinRequest rebuild(
          void Function(HabitsCheckinRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  HabitsCheckinRequestBuilder toBuilder() =>
      HabitsCheckinRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is HabitsCheckinRequest &&
        day == other.day &&
        done == other.done;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, day.hashCode);
    _$hash = $jc(_$hash, done.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'HabitsCheckinRequest')
          ..add('day', day)
          ..add('done', done))
        .toString();
  }
}

class HabitsCheckinRequestBuilder
    implements Builder<HabitsCheckinRequest, HabitsCheckinRequestBuilder> {
  _$HabitsCheckinRequest? _$v;

  Date? _day;
  Date? get day => _$this._day;
  set day(Date? day) => _$this._day = day;

  bool? _done;
  bool? get done => _$this._done;
  set done(bool? done) => _$this._done = done;

  HabitsCheckinRequestBuilder() {
    HabitsCheckinRequest._defaults(this);
  }

  HabitsCheckinRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _day = $v.day;
      _done = $v.done;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(HabitsCheckinRequest other) {
    _$v = other as _$HabitsCheckinRequest;
  }

  @override
  void update(void Function(HabitsCheckinRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  HabitsCheckinRequest build() => _build();

  _$HabitsCheckinRequest _build() {
    final _$result = _$v ??
        _$HabitsCheckinRequest._(
          day: BuiltValueNullFieldError.checkNotNull(
              day, r'HabitsCheckinRequest', 'day'),
          done: BuiltValueNullFieldError.checkNotNull(
              done, r'HabitsCheckinRequest', 'done'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
