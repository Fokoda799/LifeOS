// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reports_monthly200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ReportsMonthly200Response extends ReportsMonthly200Response {
  @override
  final BuiltList<ReportsMonthly200ResponseMonthsInner> months;

  factory _$ReportsMonthly200Response(
          [void Function(ReportsMonthly200ResponseBuilder)? updates]) =>
      (ReportsMonthly200ResponseBuilder()..update(updates))._build();

  _$ReportsMonthly200Response._({required this.months}) : super._();
  @override
  ReportsMonthly200Response rebuild(
          void Function(ReportsMonthly200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ReportsMonthly200ResponseBuilder toBuilder() =>
      ReportsMonthly200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ReportsMonthly200Response && months == other.months;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, months.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ReportsMonthly200Response')
          ..add('months', months))
        .toString();
  }
}

class ReportsMonthly200ResponseBuilder
    implements
        Builder<ReportsMonthly200Response, ReportsMonthly200ResponseBuilder> {
  _$ReportsMonthly200Response? _$v;

  ListBuilder<ReportsMonthly200ResponseMonthsInner>? _months;
  ListBuilder<ReportsMonthly200ResponseMonthsInner> get months =>
      _$this._months ??= ListBuilder<ReportsMonthly200ResponseMonthsInner>();
  set months(ListBuilder<ReportsMonthly200ResponseMonthsInner>? months) =>
      _$this._months = months;

  ReportsMonthly200ResponseBuilder() {
    ReportsMonthly200Response._defaults(this);
  }

  ReportsMonthly200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _months = $v.months.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ReportsMonthly200Response other) {
    _$v = other as _$ReportsMonthly200Response;
  }

  @override
  void update(void Function(ReportsMonthly200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ReportsMonthly200Response build() => _build();

  _$ReportsMonthly200Response _build() {
    _$ReportsMonthly200Response _$result;
    try {
      _$result = _$v ??
          _$ReportsMonthly200Response._(
            months: months.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'months';
        months.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'ReportsMonthly200Response', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
