// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_login200_response_user.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AuthLogin200ResponseUserLocaleEnum
    _$authLogin200ResponseUserLocaleEnum_en =
    const AuthLogin200ResponseUserLocaleEnum._('en');
const AuthLogin200ResponseUserLocaleEnum
    _$authLogin200ResponseUserLocaleEnum_fr =
    const AuthLogin200ResponseUserLocaleEnum._('fr');
const AuthLogin200ResponseUserLocaleEnum
    _$authLogin200ResponseUserLocaleEnum_ar =
    const AuthLogin200ResponseUserLocaleEnum._('ar');

AuthLogin200ResponseUserLocaleEnum _$authLogin200ResponseUserLocaleEnumValueOf(
    String name) {
  switch (name) {
    case 'en':
      return _$authLogin200ResponseUserLocaleEnum_en;
    case 'fr':
      return _$authLogin200ResponseUserLocaleEnum_fr;
    case 'ar':
      return _$authLogin200ResponseUserLocaleEnum_ar;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AuthLogin200ResponseUserLocaleEnum>
    _$authLogin200ResponseUserLocaleEnumValues = BuiltSet<
        AuthLogin200ResponseUserLocaleEnum>(const <AuthLogin200ResponseUserLocaleEnum>[
  _$authLogin200ResponseUserLocaleEnum_en,
  _$authLogin200ResponseUserLocaleEnum_fr,
  _$authLogin200ResponseUserLocaleEnum_ar,
]);

Serializer<AuthLogin200ResponseUserLocaleEnum>
    _$authLogin200ResponseUserLocaleEnumSerializer =
    _$AuthLogin200ResponseUserLocaleEnumSerializer();

class _$AuthLogin200ResponseUserLocaleEnumSerializer
    implements PrimitiveSerializer<AuthLogin200ResponseUserLocaleEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'en': 'en',
    'fr': 'fr',
    'ar': 'ar',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'en': 'en',
    'fr': 'fr',
    'ar': 'ar',
  };

  @override
  final Iterable<Type> types = const <Type>[AuthLogin200ResponseUserLocaleEnum];
  @override
  final String wireName = 'AuthLogin200ResponseUserLocaleEnum';

  @override
  Object serialize(
          Serializers serializers, AuthLogin200ResponseUserLocaleEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  AuthLogin200ResponseUserLocaleEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      AuthLogin200ResponseUserLocaleEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$AuthLogin200ResponseUser extends AuthLogin200ResponseUser {
  @override
  final String id;
  @override
  final String email;
  @override
  final String? name;
  @override
  final AuthLogin200ResponseUserLocaleEnum locale;
  @override
  final String currency;
  @override
  final bool onboardingCompleted;

  factory _$AuthLogin200ResponseUser(
          [void Function(AuthLogin200ResponseUserBuilder)? updates]) =>
      (AuthLogin200ResponseUserBuilder()..update(updates))._build();

  _$AuthLogin200ResponseUser._(
      {required this.id,
      required this.email,
      this.name,
      required this.locale,
      required this.currency,
      required this.onboardingCompleted})
      : super._();
  @override
  AuthLogin200ResponseUser rebuild(
          void Function(AuthLogin200ResponseUserBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AuthLogin200ResponseUserBuilder toBuilder() =>
      AuthLogin200ResponseUserBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AuthLogin200ResponseUser &&
        id == other.id &&
        email == other.email &&
        name == other.name &&
        locale == other.locale &&
        currency == other.currency &&
        onboardingCompleted == other.onboardingCompleted;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, locale.hashCode);
    _$hash = $jc(_$hash, currency.hashCode);
    _$hash = $jc(_$hash, onboardingCompleted.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AuthLogin200ResponseUser')
          ..add('id', id)
          ..add('email', email)
          ..add('name', name)
          ..add('locale', locale)
          ..add('currency', currency)
          ..add('onboardingCompleted', onboardingCompleted))
        .toString();
  }
}

class AuthLogin200ResponseUserBuilder
    implements
        Builder<AuthLogin200ResponseUser, AuthLogin200ResponseUserBuilder> {
  _$AuthLogin200ResponseUser? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  AuthLogin200ResponseUserLocaleEnum? _locale;
  AuthLogin200ResponseUserLocaleEnum? get locale => _$this._locale;
  set locale(AuthLogin200ResponseUserLocaleEnum? locale) =>
      _$this._locale = locale;

  String? _currency;
  String? get currency => _$this._currency;
  set currency(String? currency) => _$this._currency = currency;

  bool? _onboardingCompleted;
  bool? get onboardingCompleted => _$this._onboardingCompleted;
  set onboardingCompleted(bool? onboardingCompleted) =>
      _$this._onboardingCompleted = onboardingCompleted;

  AuthLogin200ResponseUserBuilder() {
    AuthLogin200ResponseUser._defaults(this);
  }

  AuthLogin200ResponseUserBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _email = $v.email;
      _name = $v.name;
      _locale = $v.locale;
      _currency = $v.currency;
      _onboardingCompleted = $v.onboardingCompleted;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AuthLogin200ResponseUser other) {
    _$v = other as _$AuthLogin200ResponseUser;
  }

  @override
  void update(void Function(AuthLogin200ResponseUserBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AuthLogin200ResponseUser build() => _build();

  _$AuthLogin200ResponseUser _build() {
    final _$result = _$v ??
        _$AuthLogin200ResponseUser._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'AuthLogin200ResponseUser', 'id'),
          email: BuiltValueNullFieldError.checkNotNull(
              email, r'AuthLogin200ResponseUser', 'email'),
          name: name,
          locale: BuiltValueNullFieldError.checkNotNull(
              locale, r'AuthLogin200ResponseUser', 'locale'),
          currency: BuiltValueNullFieldError.checkNotNull(
              currency, r'AuthLogin200ResponseUser', 'currency'),
          onboardingCompleted: BuiltValueNullFieldError.checkNotNull(
              onboardingCompleted,
              r'AuthLogin200ResponseUser',
              'onboardingCompleted'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
