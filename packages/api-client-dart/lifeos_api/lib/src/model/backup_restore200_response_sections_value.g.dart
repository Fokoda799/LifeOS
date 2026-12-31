// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'backup_restore200_response_sections_value.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$BackupRestore200ResponseSectionsValue
    extends BackupRestore200ResponseSectionsValue {
  @override
  final int created;
  @override
  final int skipped;
  @override
  final int failed;
  @override
  final BuiltList<String> problems;

  factory _$BackupRestore200ResponseSectionsValue(
          [void Function(BackupRestore200ResponseSectionsValueBuilder)?
              updates]) =>
      (BackupRestore200ResponseSectionsValueBuilder()..update(updates))
          ._build();

  _$BackupRestore200ResponseSectionsValue._(
      {required this.created,
      required this.skipped,
      required this.failed,
      required this.problems})
      : super._();
  @override
  BackupRestore200ResponseSectionsValue rebuild(
          void Function(BackupRestore200ResponseSectionsValueBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BackupRestore200ResponseSectionsValueBuilder toBuilder() =>
      BackupRestore200ResponseSectionsValueBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BackupRestore200ResponseSectionsValue &&
        created == other.created &&
        skipped == other.skipped &&
        failed == other.failed &&
        problems == other.problems;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, created.hashCode);
    _$hash = $jc(_$hash, skipped.hashCode);
    _$hash = $jc(_$hash, failed.hashCode);
    _$hash = $jc(_$hash, problems.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'BackupRestore200ResponseSectionsValue')
          ..add('created', created)
          ..add('skipped', skipped)
          ..add('failed', failed)
          ..add('problems', problems))
        .toString();
  }
}

class BackupRestore200ResponseSectionsValueBuilder
    implements
        Builder<BackupRestore200ResponseSectionsValue,
            BackupRestore200ResponseSectionsValueBuilder> {
  _$BackupRestore200ResponseSectionsValue? _$v;

  int? _created;
  int? get created => _$this._created;
  set created(int? created) => _$this._created = created;

  int? _skipped;
  int? get skipped => _$this._skipped;
  set skipped(int? skipped) => _$this._skipped = skipped;

  int? _failed;
  int? get failed => _$this._failed;
  set failed(int? failed) => _$this._failed = failed;

  ListBuilder<String>? _problems;
  ListBuilder<String> get problems =>
      _$this._problems ??= ListBuilder<String>();
  set problems(ListBuilder<String>? problems) => _$this._problems = problems;

  BackupRestore200ResponseSectionsValueBuilder() {
    BackupRestore200ResponseSectionsValue._defaults(this);
  }

  BackupRestore200ResponseSectionsValueBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _created = $v.created;
      _skipped = $v.skipped;
      _failed = $v.failed;
      _problems = $v.problems.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BackupRestore200ResponseSectionsValue other) {
    _$v = other as _$BackupRestore200ResponseSectionsValue;
  }

  @override
  void update(
      void Function(BackupRestore200ResponseSectionsValueBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BackupRestore200ResponseSectionsValue build() => _build();

  _$BackupRestore200ResponseSectionsValue _build() {
    _$BackupRestore200ResponseSectionsValue _$result;
    try {
      _$result = _$v ??
          _$BackupRestore200ResponseSectionsValue._(
            created: BuiltValueNullFieldError.checkNotNull(
                created, r'BackupRestore200ResponseSectionsValue', 'created'),
            skipped: BuiltValueNullFieldError.checkNotNull(
                skipped, r'BackupRestore200ResponseSectionsValue', 'skipped'),
            failed: BuiltValueNullFieldError.checkNotNull(
                failed, r'BackupRestore200ResponseSectionsValue', 'failed'),
            problems: problems.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'problems';
        problems.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'BackupRestore200ResponseSectionsValue',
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
