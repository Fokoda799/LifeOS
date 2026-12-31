// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transactions_spending200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TransactionsSpending200Response
    extends TransactionsSpending200Response {
  @override
  final BuiltList<TransactionsSpending200ResponseItemsInner> items;

  factory _$TransactionsSpending200Response(
          [void Function(TransactionsSpending200ResponseBuilder)? updates]) =>
      (TransactionsSpending200ResponseBuilder()..update(updates))._build();

  _$TransactionsSpending200Response._({required this.items}) : super._();
  @override
  TransactionsSpending200Response rebuild(
          void Function(TransactionsSpending200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TransactionsSpending200ResponseBuilder toBuilder() =>
      TransactionsSpending200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TransactionsSpending200Response && items == other.items;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, items.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TransactionsSpending200Response')
          ..add('items', items))
        .toString();
  }
}

class TransactionsSpending200ResponseBuilder
    implements
        Builder<TransactionsSpending200Response,
            TransactionsSpending200ResponseBuilder> {
  _$TransactionsSpending200Response? _$v;

  ListBuilder<TransactionsSpending200ResponseItemsInner>? _items;
  ListBuilder<TransactionsSpending200ResponseItemsInner> get items =>
      _$this._items ??=
          ListBuilder<TransactionsSpending200ResponseItemsInner>();
  set items(ListBuilder<TransactionsSpending200ResponseItemsInner>? items) =>
      _$this._items = items;

  TransactionsSpending200ResponseBuilder() {
    TransactionsSpending200Response._defaults(this);
  }

  TransactionsSpending200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _items = $v.items.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TransactionsSpending200Response other) {
    _$v = other as _$TransactionsSpending200Response;
  }

  @override
  void update(void Function(TransactionsSpending200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TransactionsSpending200Response build() => _build();

  _$TransactionsSpending200Response _build() {
    _$TransactionsSpending200Response _$result;
    try {
      _$result = _$v ??
          _$TransactionsSpending200Response._(
            items: items.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'items';
        items.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'TransactionsSpending200Response', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
