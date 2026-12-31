// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'templates_update_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TemplatesUpdateRequest extends TemplatesUpdateRequest {
  @override
  final String? name;
  @override
  final String? notes;
  @override
  final BuiltList<TemplatesCreateRequestItemsInner>? items;

  factory _$TemplatesUpdateRequest(
          [void Function(TemplatesUpdateRequestBuilder)? updates]) =>
      (TemplatesUpdateRequestBuilder()..update(updates))._build();

  _$TemplatesUpdateRequest._({this.name, this.notes, this.items}) : super._();
  @override
  TemplatesUpdateRequest rebuild(
          void Function(TemplatesUpdateRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TemplatesUpdateRequestBuilder toBuilder() =>
      TemplatesUpdateRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TemplatesUpdateRequest &&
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
    return (newBuiltValueToStringHelper(r'TemplatesUpdateRequest')
          ..add('name', name)
          ..add('notes', notes)
          ..add('items', items))
        .toString();
  }
}

class TemplatesUpdateRequestBuilder
    implements Builder<TemplatesUpdateRequest, TemplatesUpdateRequestBuilder> {
  _$TemplatesUpdateRequest? _$v;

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

  TemplatesUpdateRequestBuilder() {
    TemplatesUpdateRequest._defaults(this);
  }

  TemplatesUpdateRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _notes = $v.notes;
      _items = $v.items?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TemplatesUpdateRequest other) {
    _$v = other as _$TemplatesUpdateRequest;
  }

  @override
  void update(void Function(TemplatesUpdateRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TemplatesUpdateRequest build() => _build();

  _$TemplatesUpdateRequest _build() {
    _$TemplatesUpdateRequest _$result;
    try {
      _$result = _$v ??
          _$TemplatesUpdateRequest._(
            name: name,
            notes: notes,
            items: _items?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'items';
        _items?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'TemplatesUpdateRequest', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
