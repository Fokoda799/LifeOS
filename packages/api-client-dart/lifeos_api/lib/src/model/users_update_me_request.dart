//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'users_update_me_request.g.dart';

/// UsersUpdateMeRequest
///
/// Properties:
/// * [name] 
/// * [locale] 
/// * [currency] 
/// * [them] 
/// * [onboardingCompleted] 
@BuiltValue()
abstract class UsersUpdateMeRequest implements Built<UsersUpdateMeRequest, UsersUpdateMeRequestBuilder> {
  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'locale')
  UsersUpdateMeRequestLocaleEnum? get locale;
  // enum localeEnum {  en,  fr,  ar,  };

  @BuiltValueField(wireName: r'currency')
  String? get currency;

  @BuiltValueField(wireName: r'them')
  UsersUpdateMeRequestThemEnum? get them;
  // enum themEnum {  light,  dark,  system,  };

  @BuiltValueField(wireName: r'onboardingCompleted')
  bool? get onboardingCompleted;

  UsersUpdateMeRequest._();

  factory UsersUpdateMeRequest([void updates(UsersUpdateMeRequestBuilder b)]) = _$UsersUpdateMeRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UsersUpdateMeRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UsersUpdateMeRequest> get serializer => _$UsersUpdateMeRequestSerializer();
}

class _$UsersUpdateMeRequestSerializer implements PrimitiveSerializer<UsersUpdateMeRequest> {
  @override
  final Iterable<Type> types = const [UsersUpdateMeRequest, _$UsersUpdateMeRequest];

  @override
  final String wireName = r'UsersUpdateMeRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UsersUpdateMeRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.locale != null) {
      yield r'locale';
      yield serializers.serialize(
        object.locale,
        specifiedType: const FullType(UsersUpdateMeRequestLocaleEnum),
      );
    }
    if (object.currency != null) {
      yield r'currency';
      yield serializers.serialize(
        object.currency,
        specifiedType: const FullType(String),
      );
    }
    if (object.them != null) {
      yield r'them';
      yield serializers.serialize(
        object.them,
        specifiedType: const FullType(UsersUpdateMeRequestThemEnum),
      );
    }
    if (object.onboardingCompleted != null) {
      yield r'onboardingCompleted';
      yield serializers.serialize(
        object.onboardingCompleted,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    UsersUpdateMeRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UsersUpdateMeRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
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
            specifiedType: const FullType(UsersUpdateMeRequestLocaleEnum),
          ) as UsersUpdateMeRequestLocaleEnum;
          result.locale = valueDes;
          break;
        case r'currency':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.currency = valueDes;
          break;
        case r'them':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(UsersUpdateMeRequestThemEnum),
          ) as UsersUpdateMeRequestThemEnum;
          result.them = valueDes;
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
  UsersUpdateMeRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UsersUpdateMeRequestBuilder();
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

class UsersUpdateMeRequestLocaleEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'en')
  static const UsersUpdateMeRequestLocaleEnum en = _$usersUpdateMeRequestLocaleEnum_en;
  @BuiltValueEnumConst(wireName: r'fr')
  static const UsersUpdateMeRequestLocaleEnum fr = _$usersUpdateMeRequestLocaleEnum_fr;
  @BuiltValueEnumConst(wireName: r'ar')
  static const UsersUpdateMeRequestLocaleEnum ar = _$usersUpdateMeRequestLocaleEnum_ar;

  static Serializer<UsersUpdateMeRequestLocaleEnum> get serializer => _$usersUpdateMeRequestLocaleEnumSerializer;

  const UsersUpdateMeRequestLocaleEnum._(String name): super(name);

  static BuiltSet<UsersUpdateMeRequestLocaleEnum> get values => _$usersUpdateMeRequestLocaleEnumValues;
  static UsersUpdateMeRequestLocaleEnum valueOf(String name) => _$usersUpdateMeRequestLocaleEnumValueOf(name);
}

class UsersUpdateMeRequestThemEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'light')
  static const UsersUpdateMeRequestThemEnum light = _$usersUpdateMeRequestThemEnum_light;
  @BuiltValueEnumConst(wireName: r'dark')
  static const UsersUpdateMeRequestThemEnum dark = _$usersUpdateMeRequestThemEnum_dark;
  @BuiltValueEnumConst(wireName: r'system')
  static const UsersUpdateMeRequestThemEnum system = _$usersUpdateMeRequestThemEnum_system;

  static Serializer<UsersUpdateMeRequestThemEnum> get serializer => _$usersUpdateMeRequestThemEnumSerializer;

  const UsersUpdateMeRequestThemEnum._(String name): super(name);

  static BuiltSet<UsersUpdateMeRequestThemEnum> get values => _$usersUpdateMeRequestThemEnumValues;
  static UsersUpdateMeRequestThemEnum valueOf(String name) => _$usersUpdateMeRequestThemEnumValueOf(name);
}

