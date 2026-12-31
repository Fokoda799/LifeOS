// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'templates_create_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TemplatesCreateRequest extends TemplatesCreateRequest {
  @override
  final String name;
  @override
  final String? notes;
  @override
  final BuiltList<TemplatesCreateRequestItemsInner> items;

  factory _$TemplatesCreateRequest(
          [void Function(TemplatesCreateRequestBuilder)? updates]) =>
      (TemplatesCreateRequestBuilder()..update(updates))._build();

  _$TemplatesCreateRequest._(
      {required this.name, this.notes, required this.items})
      : super._();
  @override
  TemplatesCreateRequest rebuild(
          void Function(TemplatesCreateRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TemplatesCreateRequestBuilder toBuilder() =>
      TemplatesCreateRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TemplatesCreateRequest &&
        name == other.name &&
        notes == other.notes &&
        items == other.items;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, notes.hashCode);
    _$hash = $jc(_$hash, items.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TemplatesCreateRequest')
          ..add('name', name)
          ..add('notes', notes)
          ..add('items', items))
        .toString();
  }
}

class TemplatesCreateRequestBuilder
    implements Builder<TemplatesCreateRequest, TemplatesCreateRequestBuilder> {
  _$TemplatesCreateRequest? _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _notes;
  String? get notes => _$this._notes;
  set notes(String? notes) => _$this._notes = notes;

  ListBuilder<TemplatesCreateRequestItemsInner>? _items;
  ListBuilder<TemplatesCreateRequestItemsInner> get items =>
      _$this._items ??= ListBuilder<TemplatesCreateRequestItemsInner>();
  set items(ListBuilder<TemplatesCreateRequestItemsInner>? items) =>
      _$this._items = items;

  TemplatesCreateRequestBuilder() {
    TemplatesCreateRequest._defaults(this);
  }

  TemplatesCreateRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _notes = $v.notes;
      _items = $v.items.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TemplatesCreateRequest other) {
    _$v = other as _$TemplatesCreateRequest;
  }

  @override
  void update(void Function(TemplatesCreateRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TemplatesCreateRequest build() => _build();

  _$TemplatesCreateRequest _build() {
    _$TemplatesCreateRequest _$result;
    try {
      _$result = _$v ??
          _$TemplatesCreateRequest._(
            name: BuiltValueNullFieldError.checkNotNull(
                name, r'TemplatesCreateRequest', 'name'),
            notes: notes,
            items: items.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'items';
        items.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'TemplatesCreateRequest', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
