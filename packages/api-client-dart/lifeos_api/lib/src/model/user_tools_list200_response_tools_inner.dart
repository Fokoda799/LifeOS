//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'user_tools_list200_response_tools_inner.g.dart';

/// UserToolsList200ResponseToolsInner
///
/// Properties:
/// * [toolId] 
/// * [addedAt] 
/// * [removedAt] 
/// * [deletionScheduledFor] 
@BuiltValue()
abstract class UserToolsList200ResponseToolsInner implements Built<UserToolsList200ResponseToolsInner, UserToolsList200ResponseToolsInnerBuilder> {
  @BuiltValueField(wireName: r'toolId')
  UserToolsList200ResponseToolsInnerToolIdEnum get toolId;
  // enum toolIdEnum {  money,  tasks,  training,  };

  @BuiltValueField(wireName: r'addedAt')
  DateTime get addedAt;

  @BuiltValueField(wireName: r'removedAt')
  DateTime? get removedAt;

  @BuiltValueField(wireName: r'deletionScheduledFor')
  DateTime? get deletionScheduledFor;

  UserToolsList200ResponseToolsInner._();

  factory UserToolsList200ResponseToolsInner([void updates(UserToolsList200ResponseToolsInnerBuilder b)]) = _$UserToolsList200ResponseToolsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UserToolsList200ResponseToolsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UserToolsList200ResponseToolsInner> get serializer => _$UserToolsList200ResponseToolsInnerSerializer();
}

class _$UserToolsList200ResponseToolsInnerSerializer implements PrimitiveSerializer<UserToolsList200ResponseToolsInner> {
  @override
  final Iterable<Type> types = const [UserToolsList200ResponseToolsInner, _$UserToolsList200ResponseToolsInner];

  @override
  final String wireName = r'UserToolsList200ResponseToolsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UserToolsList200ResponseToolsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'toolId';
    yield serializers.serialize(
      object.toolId,
      specifiedType: const FullType(UserToolsList200ResponseToolsInnerToolIdEnum),
    );
    yield r'addedAt';
    yield serializers.serialize(
      object.addedAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'removedAt';
    yield object.removedAt == null ? null : serializers.serialize(
      object.removedAt,
      specifiedType: const FullType.nullable(DateTime),
    );
    yield r'deletionScheduledFor';
    yield object.deletionScheduledFor == null ? null : serializers.serialize(
      object.deletionScheduledFor,
      specifiedType: const FullType.nullable(DateTime),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    UserToolsList200ResponseToolsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UserToolsList200ResponseToolsInnerBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'toolId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(UserToolsList200ResponseToolsInnerToolIdEnum),
          ) as UserToolsList200ResponseToolsInnerToolIdEnum;
          result.toolId = valueDes;
          break;
        case r'addedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.addedAt = valueDes;
          break;
        case r'removedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.removedAt = valueDes;
          break;
        case r'deletionScheduledFor':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.deletionScheduledFor = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  UserToolsList200ResponseToolsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UserToolsList200ResponseToolsInnerBuilder();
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

class UserToolsList200ResponseToolsInnerToolIdEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'money')
  static const UserToolsList200ResponseToolsInnerToolIdEnum money = _$userToolsList200ResponseToolsInnerToolIdEnum_money;
  @BuiltValueEnumConst(wireName: r'tasks')
  static const UserToolsList200ResponseToolsInnerToolIdEnum tasks = _$userToolsList200ResponseToolsInnerToolIdEnum_tasks;
  @BuiltValueEnumConst(wireName: r'training')
  static const UserToolsList200ResponseToolsInnerToolIdEnum training = _$userToolsList200ResponseToolsInnerToolIdEnum_training;

  static Serializer<UserToolsList200ResponseToolsInnerToolIdEnum> get serializer => _$userToolsList200ResponseToolsInnerToolIdEnumSerializer;

  const UserToolsList200ResponseToolsInnerToolIdEnum._(String name): super(name);

  static BuiltSet<UserToolsList200ResponseToolsInnerToolIdEnum> get values => _$userToolsList200ResponseToolsInnerToolIdEnumValues;
  static UserToolsList200ResponseToolsInnerToolIdEnum valueOf(String name) => _$userToolsList200ResponseToolsInnerToolIdEnumValueOf(name);
}

