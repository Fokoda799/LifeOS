// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'templates_list200_response_templates_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$TemplatesList200ResponseTemplatesInner
    extends TemplatesList200ResponseTemplatesInner {
  @override
  final String id;
  @override
  final String name;
  @override
  final String? notes;
  @override
  final BuiltList<TemplatesList200ResponseTemplatesInnerItemsInner> items;
  @override
  final DateTime createdAt;

  factory _$TemplatesList200ResponseTemplatesInner(
          [void Function(TemplatesList200ResponseTemplatesInnerBuilder)?
              updates]) =>
      (TemplatesList200ResponseTemplatesInnerBuilder()..update(updates))
          ._build();

  _$TemplatesList200ResponseTemplatesInner._(
      {required this.id,
      required this.name,
      this.notes,
      required this.items,
      required this.createdAt})
      : super._();
  @override
  TemplatesList200ResponseTemplatesInner rebuild(
          void Function(TemplatesList200ResponseTemplatesInnerBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TemplatesList200ResponseTemplatesInnerBuilder toBuilder() =>
      TemplatesList200ResponseTemplatesInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TemplatesList200ResponseTemplatesInner &&
        id == other.id &&
        name == other.name &&
        notes == other.notes &&
        items == other.items &&
        createdAt == other.createdAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, notes.hashCode);
    _$hash = $jc(_$hash, items.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'TemplatesList200ResponseTemplatesInner')
          ..add('id', id)
          ..add('name', name)
          ..add('notes', notes)
          ..add('items', items)
          ..add('createdAt', createdAt))
        .toString();
  }
}

class TemplatesList200ResponseTemplatesInnerBuilder
    implements
        Builder<TemplatesList200ResponseTemplatesInner,
            TemplatesList200ResponseTemplatesInnerBuilder> {
  _$TemplatesList200ResponseTemplatesInner? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _notes;
  String? get notes => _$this._notes;
  set notes(String? notes) => _$this._notes = notes;

  ListBuilder<TemplatesList200ResponseTemplatesInnerItemsInner>? _items;
  ListBuilder<TemplatesList200ResponseTemplatesInnerItemsInner> get items =>
      _$this._items ??=
          ListBuilder<TemplatesList200ResponseTemplatesInnerItemsInner>();
  set items(
          ListBuilder<TemplatesList200ResponseTemplatesInnerItemsInner>?
              items) =>
      _$this._items = items;

  DateTime? _createdAt;
  DateTime? get createdAt => _$this._createdAt;
  set createdAt(DateTime? createdAt) => _$this._createdAt = createdAt;

  TemplatesList200ResponseTemplatesInnerBuilder() {
    TemplatesList200ResponseTemplatesInner._defaults(this);
  }

  TemplatesList200ResponseTemplatesInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _notes = $v.notes;
      _items = $v.items.toBuilder();
      _createdAt = $v.createdAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TemplatesList200ResponseTemplatesInner other) {
    _$v = other as _$TemplatesList200ResponseTemplatesInner;
  }

  @override
  void update(
      void Function(TemplatesList200ResponseTemplatesInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TemplatesList200ResponseTemplatesInner build() => _build();

  _$TemplatesList200ResponseTemplatesInner _build() {
    _$TemplatesList200ResponseTemplatesInner _$result;
    try {
      _$result = _$v ??
          _$TemplatesList200ResponseTemplatesInner._(
            id: BuiltValueNullFieldError.checkNotNull(
                id, r'TemplatesList200ResponseTemplatesInner', 'id'),
            name: BuiltValueNullFieldError.checkNotNull(
                name, r'TemplatesList200ResponseTemplatesInner', 'name'),
            notes: notes,
            items: items.build(),
            createdAt: BuiltValueNullFieldError.checkNotNull(createdAt,
                r'TemplatesList200ResponseTemplatesInner', 'createdAt'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'items';
        items.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'TemplatesList200ResponseTemplatesInner',
            _$failedField,
            e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
