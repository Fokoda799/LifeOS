// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recurring_update_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RecurringUpdateRequest extends RecurringUpdateRequest {
  @override
  final String? amount;
  @override
  final String? accountId;
  @override
  final String? toAccountId;
  @override
  final String? categoryId;
  @override
  final String? note;
  @override
  final Date? endsOn;
  @override
  final bool? paused;

  factory _$RecurringUpdateRequest(
          [void Function(RecurringUpdateRequestBuilder)? updates]) =>
      (RecurringUpdateRequestBuilder()..update(updates))._build();

  _$RecurringUpdateRequest._(
      {this.amount,
      this.accountId,
      this.toAccountId,
      this.categoryId,
      this.note,
      this.endsOn,
      this.paused})
      : super._();
  @override
  RecurringUpdateRequest rebuild(
          void Function(RecurringUpdateRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RecurringUpdateRequestBuilder toBuilder() =>
      RecurringUpdateRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RecurringUpdateRequest &&
        amount == other.amount &&
        accountId == other.accountId &&
        toAccountId == other.toAccountId &&
        categoryId == other.categoryId &&
        note == other.note &&
        endsOn == other.endsOn &&
        paused == other.paused;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, amount.hashCode);
    _$hash = $jc(_$hash, accountId.hashCode);
    _$hash = $jc(_$hash, toAccountId.hashCode);
    _$hash = $jc(_$hash, categoryId.hashCode);
    _$hash = $jc(_$hash, note.hashCode);
    _$hash = $jc(_$hash, endsOn.hashCode);
    _$hash = $jc(_$hash, paused.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RecurringUpdateRequest')
          ..add('amount', amount)
          ..add('accountId', accountId)
          ..add('toAccountId', toAccountId)
          ..add('categoryId', categoryId)
          ..add('note', note)
          ..add('endsOn', endsOn)
          ..add('paused', paused))
        .toString();
  }
}

class RecurringUpdateRequestBuilder
    implements Builder<RecurringUpdateRequest, RecurringUpdateRequestBuilder> {
  _$RecurringUpdateRequest? _$v;

  String? _amount;
  String? get amount => _$this._amount;
  set amount(String? amount) => _$this._amount = amount;

  String? _accountId;
  String? get accountId => _$this._accountId;
  set accountId(String? accountId) => _$this._accountId = accountId;

  String? _toAccountId;
  String? get toAccountId => _$this._toAccountId;
  set toAccountId(String? toAccountId) => _$this._toAccountId = toAccountId;

  String? _categoryId;
  String? get categoryId => _$this._categoryId;
  set categoryId(String? categoryId) => _$this._categoryId = categoryId;

  String? _note;
  String? get note => _$this._note;
  set note(String? note) => _$this._note = note;

  Date? _endsOn;
  Date? get endsOn => _$this._endsOn;
  set endsOn(Date? endsOn) => _$this._endsOn = endsOn;

  bool? _paused;
  bool? get paused => _$this._paused;
  set paused(bool? paused) => _$this._paused = paused;

  RecurringUpdateRequestBuilder() {
    RecurringUpdateRequest._defaults(this);
  }

  RecurringUpdateRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _amount = $v.amount;
      _accountId = $v.accountId;
      _toAccountId = $v.toAccountId;
      _categoryId = $v.categoryId;
      _note = $v.note;
      _endsOn = $v.endsOn;
      _paused = $v.paused;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RecurringUpdateRequest other) {
    _$v = other as _$RecurringUpdateRequest;
  }

  @override
  void update(void Function(RecurringUpdateRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RecurringUpdateRequest build() => _build();

  _$RecurringUpdateRequest _build() {
    final _$result = _$v ??
        _$RecurringUpdateRequest._(
          amount: amount,
          accountId: accountId,
          toAccountId: toAccountId,
          categoryId: categoryId,
          note: note,
          endsOn: endsOn,
          paused: paused,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
