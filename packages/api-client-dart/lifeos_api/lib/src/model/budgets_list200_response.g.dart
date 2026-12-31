// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'budgets_list200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BudgetsList200Response extends BudgetsList200Response {
  @override
  final String month;
  @override
  final BuiltList<BudgetsList200ResponseBudgetsInner> budgets;

  factory _$BudgetsList200Response(
          [void Function(BudgetsList200ResponseBuilder)? updates]) =>
      (BudgetsList200ResponseBuilder()..update(updates))._build();

  _$BudgetsList200Response._({required this.month, required this.budgets})
      : super._();
  @override
  BudgetsList200Response rebuild(
          void Function(BudgetsList200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BudgetsList200ResponseBuilder toBuilder() =>
      BudgetsList200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BudgetsList200Response &&
        month == other.month &&
        budgets == other.budgets;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, month.hashCode);
    _$hash = $jc(_$hash, budgets.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BudgetsList200Response')
          ..add('month', month)
          ..add('budgets', budgets))
        .toString();
  }
}

class BudgetsList200ResponseBuilder
    implements Builder<BudgetsList200Response, BudgetsList200ResponseBuilder> {
  _$BudgetsList200Response? _$v;

  String? _month;
  String? get month => _$this._month;
  set month(String? month) => _$this._month = month;

  ListBuilder<BudgetsList200ResponseBudgetsInner>? _budgets;
  ListBuilder<BudgetsList200ResponseBudgetsInner> get budgets =>
      _$this._budgets ??= ListBuilder<BudgetsList200ResponseBudgetsInner>();
  set budgets(ListBuilder<BudgetsList200ResponseBudgetsInner>? budgets) =>
      _$this._budgets = budgets;

  BudgetsList200ResponseBuilder() {
    BudgetsList200Response._defaults(this);
  }

  BudgetsList200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _month = $v.month;
      _budgets = $v.budgets.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BudgetsList200Response other) {
    _$v = other as _$BudgetsList200Response;
  }

  @override
  void update(void Function(BudgetsList200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BudgetsList200Response build() => _build();

  _$BudgetsList200Response _build() {
    _$BudgetsList200Response _$result;
    try {
      _$result = _$v ??
          _$BudgetsList200Response._(
            month: BuiltValueNullFieldError.checkNotNull(
                month, r'BudgetsList200Response', 'month'),
            budgets: budgets.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'budgets';
        budgets.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'BudgetsList200Response', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
