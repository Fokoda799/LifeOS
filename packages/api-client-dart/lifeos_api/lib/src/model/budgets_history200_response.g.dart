// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'budgets_history200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BudgetsHistory200Response extends BudgetsHistory200Response {
  @override
  final BuiltList<BudgetsHistory200ResponseMonthsInner> months;

  factory _$BudgetsHistory200Response(
          [void Function(BudgetsHistory200ResponseBuilder)? updates]) =>
      (BudgetsHistory200ResponseBuilder()..update(updates))._build();

  _$BudgetsHistory200Response._({required this.months}) : super._();
  @override
  BudgetsHistory200Response rebuild(
          void Function(BudgetsHistory200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BudgetsHistory200ResponseBuilder toBuilder() =>
      BudgetsHistory200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BudgetsHistory200Response && months == other.months;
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
    return (newBuiltValueToStringHelper(r'BudgetsHistory200Response')
          ..add('months', months))
        .toString();
  }
}

class BudgetsHistory200ResponseBuilder
    implements
        Builder<BudgetsHistory200Response, BudgetsHistory200ResponseBuilder> {
  _$BudgetsHistory200Response? _$v;

  ListBuilder<BudgetsHistory200ResponseMonthsInner>? _months;
  ListBuilder<BudgetsHistory200ResponseMonthsInner> get months =>
      _$this._months ??= ListBuilder<BudgetsHistory200ResponseMonthsInner>();
  set months(ListBuilder<BudgetsHistory200ResponseMonthsInner>? months) =>
      _$this._months = months;

  BudgetsHistory200ResponseBuilder() {
    BudgetsHistory200Response._defaults(this);
  }

  BudgetsHistory200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _months = $v.months.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BudgetsHistory200Response other) {
    _$v = other as _$BudgetsHistory200Response;
  }

  @override
  void update(void Function(BudgetsHistory200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BudgetsHistory200Response build() => _build();

  _$BudgetsHistory200Response _build() {
    _$BudgetsHistory200Response _$result;
    try {
      _$result = _$v ??
          _$BudgetsHistory200Response._(
            months: months.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'months';
        months.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'BudgetsHistory200Response', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
