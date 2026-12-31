// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'categories_list200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CategoriesList200Response extends CategoriesList200Response {
  @override
  final BuiltList<CategoriesList200ResponseCategoriesInner> categories;

  factory _$CategoriesList200Response(
          [void Function(CategoriesList200ResponseBuilder)? updates]) =>
      (CategoriesList200ResponseBuilder()..update(updates))._build();

  _$CategoriesList200Response._({required this.categories}) : super._();
  @override
  CategoriesList200Response rebuild(
          void Function(CategoriesList200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CategoriesList200ResponseBuilder toBuilder() =>
      CategoriesList200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CategoriesList200Response && categories == other.categories;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, categories.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CategoriesList200Response')
          ..add('categories', categories))
        .toString();
  }
}

class CategoriesList200ResponseBuilder
    implements
        Builder<CategoriesList200Response, CategoriesList200ResponseBuilder> {
  _$CategoriesList200Response? _$v;

  ListBuilder<CategoriesList200ResponseCategoriesInner>? _categories;
  ListBuilder<CategoriesList200ResponseCategoriesInner> get categories =>
      _$this._categories ??=
          ListBuilder<CategoriesList200ResponseCategoriesInner>();
  set categories(
          ListBuilder<CategoriesList200ResponseCategoriesInner>? categories) =>
      _$this._categories = categories;

  CategoriesList200ResponseBuilder() {
    CategoriesList200Response._defaults(this);
  }

  CategoriesList200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _categories = $v.categories.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CategoriesList200Response other) {
    _$v = other as _$CategoriesList200Response;
  }

  @override
  void update(void Function(CategoriesList200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CategoriesList200Response build() => _build();

  _$CategoriesList200Response _build() {
    _$CategoriesList200Response _$result;
    try {
      _$result = _$v ??
          _$CategoriesList200Response._(
            categories: categories.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'categories';
        categories.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'CategoriesList200Response', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
