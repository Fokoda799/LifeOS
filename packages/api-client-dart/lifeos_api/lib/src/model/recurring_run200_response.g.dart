// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recurring_run200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RecurringRun200Response extends RecurringRun200Response {
  @override
  final int created;

  factory _$RecurringRun200Response(
          [void Function(RecurringRun200ResponseBuilder)? updates]) =>
      (RecurringRun200ResponseBuilder()..update(updates))._build();

  _$RecurringRun200Response._({required this.created}) : super._();
  @override
  RecurringRun200Response rebuild(
          void Function(RecurringRun200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RecurringRun200ResponseBuilder toBuilder() =>
      RecurringRun200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RecurringRun200Response && created == other.created;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, created.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RecurringRun200Response')
          ..add('created', created))
        .toString();
  }
}

class RecurringRun200ResponseBuilder
    implements
        Builder<RecurringRun200Response, RecurringRun200ResponseBuilder> {
  _$RecurringRun200Response? _$v;

  int? _created;
  int? get created => _$this._created;
  set created(int? created) => _$this._created = created;

  RecurringRun200ResponseBuilder() {
    RecurringRun200Response._defaults(this);
  }

  RecurringRun200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _created = $v.created;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RecurringRun200Response other) {
    _$v = other as _$RecurringRun200Response;
  }

  @override
  void update(void Function(RecurringRun200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RecurringRun200Response build() => _build();

  _$RecurringRun200Response _build() {
    final _$result = _$v ??
        _$RecurringRun200Response._(
          created: BuiltValueNullFieldError.checkNotNull(
              created, r'RecurringRun200Response', 'created'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
