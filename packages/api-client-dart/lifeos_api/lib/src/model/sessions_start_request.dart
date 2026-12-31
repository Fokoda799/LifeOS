//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'sessions_start_request.g.dart';

/// SessionsStartRequest
///
/// Properties:
/// * [name] 
/// * [templateId] 
@BuiltValue()
abstract class SessionsStartRequest implements Built<SessionsStartRequest, SessionsStartRequestBuilder> {
  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'templateId')
  String? get templateId;

  SessionsStartRequest._();

  factory SessionsStartRequest([void updates(SessionsStartRequestBuilder b)]) = _$SessionsStartRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SessionsStartRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SessionsStartRequest> get serializer => _$SessionsStartRequestSerializer();
}

class _$SessionsStartRequestSerializer implements PrimitiveSerializer<SessionsStartRequest> {
  @override
  final Iterable<Type> types = const [SessionsStartRequest, _$SessionsStartRequest];

  @override
  final String wireName = r'SessionsStartRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SessionsStartRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
    if (object.templateId != null) {
      yield r'templateId';
      yield serializers.serialize(
        object.templateId,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SessionsStartRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SessionsStartRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'templateId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.templateId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SessionsStartRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SessionsStartRequestBuilder();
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

