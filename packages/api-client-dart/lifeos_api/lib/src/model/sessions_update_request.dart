//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'sessions_update_request.g.dart';

/// SessionsUpdateRequest
///
/// Properties:
/// * [name] 
/// * [notes] 
/// * [finished] 
@BuiltValue()
abstract class SessionsUpdateRequest implements Built<SessionsUpdateRequest, SessionsUpdateRequestBuilder> {
  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'notes')
  String? get notes;

  @BuiltValueField(wireName: r'finished')
  bool? get finished;

  SessionsUpdateRequest._();

  factory SessionsUpdateRequest([void updates(SessionsUpdateRequestBuilder b)]) = _$SessionsUpdateRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SessionsUpdateRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SessionsUpdateRequest> get serializer => _$SessionsUpdateRequestSerializer();
}

class _$SessionsUpdateRequestSerializer implements PrimitiveSerializer<SessionsUpdateRequest> {
  @override
  final Iterable<Type> types = const [SessionsUpdateRequest, _$SessionsUpdateRequest];

  @override
  final String wireName = r'SessionsUpdateRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SessionsUpdateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
    if (object.notes != null) {
      yield r'notes';
      yield serializers.serialize(
        object.notes,
        specifiedType: const FullType.nullable(String),
      );
    }
    if (object.finished != null) {
      yield r'finished';
      yield serializers.serialize(
        object.finished,
        specifiedType: const FullType(bool),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    SessionsUpdateRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SessionsUpdateRequestBuilder result,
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
        case r'notes':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.notes = valueDes;
          break;
        case r'finished':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.finished = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SessionsUpdateRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SessionsUpdateRequestBuilder();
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

