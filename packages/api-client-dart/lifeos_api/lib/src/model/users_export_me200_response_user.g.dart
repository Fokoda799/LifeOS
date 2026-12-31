// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'users_export_me200_response_user.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UsersExportMe200ResponseUser extends UsersExportMe200ResponseUser {
  @override
  final String id;
  @override
  final String email;
  @override
  final String? name;
  @override
  final String locale;
  @override
  final String currency;
  @override
  final String createdAt;

  factory _$UsersExportMe200ResponseUser(
          [void Function(UsersExportMe200ResponseUserBuilder)? updates]) =>
      (UsersExportMe200ResponseUserBuilder()..update(updates))._build();

  _$UsersExportMe200ResponseUser._(
      {required this.id,
      required this.email,
      this.name,
      required this.locale,
      required this.currency,
      required this.createdAt})
      : super._();
  @override
  UsersExportMe200ResponseUser rebuild(
          void Function(UsersExportMe200ResponseUserBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UsersExportMe200ResponseUserBuilder toBuilder() =>
      UsersExportMe200ResponseUserBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UsersExportMe200ResponseUser &&
        id == other.id &&
        email == other.email &&
        name == other.name &&
        locale == other.locale &&
        currency == other.currency &&
        createdAt == other.createdAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, locale.hashCode);
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UsersExportMe200ResponseUser')
          ..add('id', id)
          ..add('email', email)
          ..add('name', name)
          ..add('locale', locale)
          ..add('currency', currency)
          ..add('createdAt', createdAt))
        .toString();
  }
}

class UsersExportMe200ResponseUserBuilder
    implements
        Builder<UsersExportMe200ResponseUser,
            UsersExportMe200ResponseUserBuilder> {
  _$UsersExportMe200ResponseUser? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _locale;
  String? get locale => _$this._locale;
  set locale(String? locale) => _$this._locale = locale;

  String? _currency;
  String? get currency => _$this._currency;
  set currency(String? currency) => _$this._currency = currency;

  String? _createdAt;
  String? get createdAt => _$this._createdAt;
  set createdAt(String? createdAt) => _$this._createdAt = createdAt;

  UsersExportMe200ResponseUserBuilder() {
    UsersExportMe200ResponseUser._defaults(this);
  }

  UsersExportMe200ResponseUserBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _email = $v.email;
      _name = $v.name;
      _locale = $v.locale;
      _currency = $v.currency;
      _createdAt = $v.createdAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UsersExportMe200ResponseUser other) {
    _$v = other as _$UsersExportMe200ResponseUser;
  }

  @override
  void update(void Function(UsersExportMe200ResponseUserBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UsersExportMe200ResponseUser build() => _build();

  _$UsersExportMe200ResponseUser _build() {
    final _$result = _$v ??
        _$UsersExportMe200ResponseUser._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'UsersExportMe200ResponseUser', 'id'),
          email: BuiltValueNullFieldError.checkNotNull(
              email, r'UsersExportMe200ResponseUser', 'email'),
          name: name,
          locale: BuiltValueNullFieldError.checkNotNull(
              locale, r'UsersExportMe200ResponseUser', 'locale'),
          currency: BuiltValueNullFieldError.checkNotNull(
              currency, r'UsersExportMe200ResponseUser', 'currency'),
          createdAt: BuiltValueNullFieldError.checkNotNull(
              createdAt, r'UsersExportMe200ResponseUser', 'createdAt'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
