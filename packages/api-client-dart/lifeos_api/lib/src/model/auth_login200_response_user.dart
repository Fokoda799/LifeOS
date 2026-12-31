//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'auth_login200_response_user.g.dart';

/// AuthLogin200ResponseUser
///
/// Properties:
/// * [id] 
/// * [email] 
/// * [name] 
/// * [locale] 
/// * [currency] 
/// * [onboardingCompleted] - True once the user finished or skipped the welcome tour
@BuiltValue()
abstract class AuthLogin200ResponseUser implements Built<AuthLogin200ResponseUser, AuthLogin200ResponseUserBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'email')
  String get email;

  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'locale')
  AuthLogin200ResponseUserLocaleEnum get locale;
  // enum localeEnum {  en,  fr,  ar,  };

  @BuiltValueField(wireName: r'currency')
  String get currency;

  /// True once the user finished or skipped the welcome tour
  @BuiltValueField(wireName: r'onboardingCompleted')
  bool get onboardingCompleted;

  AuthLogin200ResponseUser._();

  factory AuthLogin200ResponseUser([void updates(AuthLogin200ResponseUserBuilder b)]) = _$AuthLogin200ResponseUser;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(AuthLogin200ResponseUserBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<AuthLogin200ResponseUser> get serializer => _$AuthLogin200ResponseUserSerializer();
}

class _$AuthLogin200ResponseUserSerializer implements PrimitiveSerializer<AuthLogin200ResponseUser> {
  @override
  final Iterable<Type> types = const [AuthLogin200ResponseUser, _$AuthLogin200ResponseUser];

  @override
  final String wireName = r'AuthLogin200ResponseUser';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    AuthLogin200ResponseUser object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'email';
    yield serializers.serialize(
      object.email,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield object.name == null ? null : serializers.serialize(
      object.name,
      specifiedType: const FullType.nullable(String),
    );
    yield r'locale';
    yield serializers.serialize(
      object.locale,
      specifiedType: const FullType(AuthLogin200ResponseUserLocaleEnum),
    );
    yield r'currency';
    yield serializers.serialize(
      object.currency,
      specifiedType: const FullType(String),
    );
    yield r'onboardingCompleted';
    yield serializers.serialize(
      object.onboardingCompleted,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    AuthLogin200ResponseUser object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required AuthLogin200ResponseUserBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.id = valueDes;
          break;
        case r'email':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.email = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.name = valueDes;
          break;
        case r'locale':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(AuthLogin200ResponseUserLocaleEnum),
          ) as AuthLogin200ResponseUserLocaleEnum;
          result.locale = valueDes;
          break;
        case r'currency':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.currency = valueDes;
          break;
        case r'onboardingCompleted':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.onboardingCompleted = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  AuthLogin200ResponseUser deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = AuthLogin200ResponseUserBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}

class AuthLogin200ResponseUserLocaleEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'en')
  static const AuthLogin200ResponseUserLocaleEnum en = _$authLogin200ResponseUserLocaleEnum_en;
  @BuiltValueEnumConst(wireName: r'fr')
  static const AuthLogin200ResponseUserLocaleEnum fr = _$authLogin200ResponseUserLocaleEnum_fr;
  @BuiltValueEnumConst(wireName: r'ar')
  static const AuthLogin200ResponseUserLocaleEnum ar = _$authLogin200ResponseUserLocaleEnum_ar;

  static Serializer<AuthLogin200ResponseUserLocaleEnum> get serializer => _$authLogin200ResponseUserLocaleEnumSerializer;

  const AuthLogin200ResponseUserLocaleEnum._(String name): super(name);

  static BuiltSet<AuthLogin200ResponseUserLocaleEnum> get values => _$authLogin200ResponseUserLocaleEnumValues;
  static AuthLogin200ResponseUserLocaleEnum valueOf(String name) => _$authLogin200ResponseUserLocaleEnumValueOf(name);
}

