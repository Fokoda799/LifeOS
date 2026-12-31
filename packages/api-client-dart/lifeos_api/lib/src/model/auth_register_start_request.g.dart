// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_register_start_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const AuthRegisterStartRequestLocaleEnum
    _$authRegisterStartRequestLocaleEnum_en =
    const AuthRegisterStartRequestLocaleEnum._('en');
const AuthRegisterStartRequestLocaleEnum
    _$authRegisterStartRequestLocaleEnum_fr =
    const AuthRegisterStartRequestLocaleEnum._('fr');
const AuthRegisterStartRequestLocaleEnum
    _$authRegisterStartRequestLocaleEnum_ar =
    const AuthRegisterStartRequestLocaleEnum._('ar');

AuthRegisterStartRequestLocaleEnum _$authRegisterStartRequestLocaleEnumValueOf(
    String name) {
  switch (name) {
    case 'en':
      return _$authRegisterStartRequestLocaleEnum_en;
    case 'fr':
      return _$authRegisterStartRequestLocaleEnum_fr;
    case 'ar':
      return _$authRegisterStartRequestLocaleEnum_ar;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<AuthRegisterStartRequestLocaleEnum>
    _$authRegisterStartRequestLocaleEnumValues = BuiltSet<
        AuthRegisterStartRequestLocaleEnum>(const <AuthRegisterStartRequestLocaleEnum>[
  _$authRegisterStartRequestLocaleEnum_en,
  _$authRegisterStartRequestLocaleEnum_fr,
  _$authRegisterStartRequestLocaleEnum_ar,
]);

Serializer<AuthRegisterStartRequestLocaleEnum>
    _$authRegisterStartRequestLocaleEnumSerializer =
    _$AuthRegisterStartRequestLocaleEnumSerializer();

class _$AuthRegisterStartRequestLocaleEnumSerializer
    implements PrimitiveSerializer<AuthRegisterStartRequestLocaleEnum> {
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
  final Iterable<Type> types = const <Type>[AuthRegisterStartRequestLocaleEnum];
  @override
  final String wireName = 'AuthRegisterStartRequestLocaleEnum';

  @override
  Object serialize(
          Serializers serializers, AuthRegisterStartRequestLocaleEnum object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  AuthRegisterStartRequestLocaleEnum deserialize(
          Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      AuthRegisterStartRequestLocaleEnum.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

class _$AuthRegisterStartRequest extends AuthRegisterStartRequest {
  @override
  final String email;
  @override
  final AuthRegisterStartRequestLocaleEnum? locale;

  factory _$AuthRegisterStartRequest(
          [void Function(AuthRegisterStartRequestBuilder)? updates]) =>
      (AuthRegisterStartRequestBuilder()..update(updates))._build();

  _$AuthRegisterStartRequest._({required this.email, this.locale}) : super._();
  @override
  AuthRegisterStartRequest rebuild(
          void Function(AuthRegisterStartRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AuthRegisterStartRequestBuilder toBuilder() =>
      AuthRegisterStartRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AuthRegisterStartRequest &&
        email == other.email &&
        locale == other.locale;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, locale.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AuthRegisterStartRequest')
          ..add('email', email)
          ..add('locale', locale))
        .toString();
  }
}

class AuthRegisterStartRequestBuilder
    implements
        Builder<AuthRegisterStartRequest, AuthRegisterStartRequestBuilder> {
  _$AuthRegisterStartRequest? _$v;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  AuthRegisterStartRequestLocaleEnum? _locale;
  AuthRegisterStartRequestLocaleEnum? get locale => _$this._locale;
  set locale(AuthRegisterStartRequestLocaleEnum? locale) =>
      _$this._locale = locale;

  AuthRegisterStartRequestBuilder() {
    AuthRegisterStartRequest._defaults(this);
  }

  AuthRegisterStartRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _email = $v.email;
      _locale = $v.locale;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AuthRegisterStartRequest other) {
    _$v = other as _$AuthRegisterStartRequest;
  }

  @override
  void update(void Function(AuthRegisterStartRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AuthRegisterStartRequest build() => _build();

  _$AuthRegisterStartRequest _build() {
    final _$result = _$v ??
        _$AuthRegisterStartRequest._(
          email: BuiltValueNullFieldError.checkNotNull(
              email, r'AuthRegisterStartRequest', 'email'),
          locale: locale,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
