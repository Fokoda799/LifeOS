// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exercises_add_from_catalog_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ExercisesAddFromCatalogRequest extends ExercisesAddFromCatalogRequest {
  @override
  final BuiltList<ExercisesAddFromCatalogRequestItemsInner> items;

  factory _$ExercisesAddFromCatalogRequest(
          [void Function(ExercisesAddFromCatalogRequestBuilder)? updates]) =>
      (ExercisesAddFromCatalogRequestBuilder()..update(updates))._build();

  _$ExercisesAddFromCatalogRequest._({required this.items}) : super._();
  @override
  ExercisesAddFromCatalogRequest rebuild(
          void Function(ExercisesAddFromCatalogRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ExercisesAddFromCatalogRequestBuilder toBuilder() =>
      ExercisesAddFromCatalogRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ExercisesAddFromCatalogRequest && items == other.items;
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
    return (newBuiltValueToStringHelper(r'ExercisesAddFromCatalogRequest')
          ..add('items', items))
        .toString();
  }
}

class ExercisesAddFromCatalogRequestBuilder
    implements
        Builder<ExercisesAddFromCatalogRequest,
            ExercisesAddFromCatalogRequestBuilder> {
  _$ExercisesAddFromCatalogRequest? _$v;

  ListBuilder<ExercisesAddFromCatalogRequestItemsInner>? _items;
  ListBuilder<ExercisesAddFromCatalogRequestItemsInner> get items =>
      _$this._items ??= ListBuilder<ExercisesAddFromCatalogRequestItemsInner>();
  set items(ListBuilder<ExercisesAddFromCatalogRequestItemsInner>? items) =>
      _$this._items = items;

  ExercisesAddFromCatalogRequestBuilder() {
    ExercisesAddFromCatalogRequest._defaults(this);
  }

  ExercisesAddFromCatalogRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _items = $v.items.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ExercisesAddFromCatalogRequest other) {
    _$v = other as _$ExercisesAddFromCatalogRequest;
  }

  @override
  void update(void Function(ExercisesAddFromCatalogRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ExercisesAddFromCatalogRequest build() => _build();

  _$ExercisesAddFromCatalogRequest _build() {
    _$ExercisesAddFromCatalogRequest _$result;
    try {
      _$result = _$v ??
          _$ExercisesAddFromCatalogRequest._(
            items: items.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'items';
        items.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'ExercisesAddFromCatalogRequest', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
