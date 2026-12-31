// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recurring_list200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RecurringList200Response extends RecurringList200Response {
  @override
  final BuiltList<RecurringList200ResponseRecurringInner> recurring;

  factory _$RecurringList200Response(
          [void Function(RecurringList200ResponseBuilder)? updates]) =>
      (RecurringList200ResponseBuilder()..update(updates))._build();

  _$RecurringList200Response._({required this.recurring}) : super._();
  @override
  RecurringList200Response rebuild(
          void Function(RecurringList200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RecurringList200ResponseBuilder toBuilder() =>
      RecurringList200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RecurringList200Response && recurring == other.recurring;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, recurring.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RecurringList200Response')
          ..add('recurring', recurring))
        .toString();
  }
}

class RecurringList200ResponseBuilder
    implements
        Builder<RecurringList200Response, RecurringList200ResponseBuilder> {
  _$RecurringList200Response? _$v;

  ListBuilder<RecurringList200ResponseRecurringInner>? _recurring;
  ListBuilder<RecurringList200ResponseRecurringInner> get recurring =>
      _$this._recurring ??=
          ListBuilder<RecurringList200ResponseRecurringInner>();
  set recurring(
          ListBuilder<RecurringList200ResponseRecurringInner>? recurring) =>
      _$this._recurring = recurring;

  RecurringList200ResponseBuilder() {
    RecurringList200Response._defaults(this);
  }

  RecurringList200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _recurring = $v.recurring.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RecurringList200Response other) {
    _$v = other as _$RecurringList200Response;
  }

  @override
  void update(void Function(RecurringList200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RecurringList200Response build() => _build();

  _$RecurringList200Response _build() {
    _$RecurringList200Response _$result;
    try {
      _$result = _$v ??
          _$RecurringList200Response._(
            recurring: recurring.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'recurring';
        recurring.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'RecurringList200Response', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
