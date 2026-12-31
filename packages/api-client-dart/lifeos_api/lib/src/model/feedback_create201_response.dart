//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'feedback_create201_response.g.dart';

/// FeedbackCreate201Response
///
/// Properties:
/// * [id] 
@BuiltValue()
abstract class FeedbackCreate201Response implements Built<FeedbackCreate201Response, FeedbackCreate201ResponseBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  FeedbackCreate201Response._();

  factory FeedbackCreate201Response([void updates(FeedbackCreate201ResponseBuilder b)]) = _$FeedbackCreate201Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(FeedbackCreate201ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<FeedbackCreate201Response> get serializer => _$FeedbackCreate201ResponseSerializer();
}

class _$FeedbackCreate201ResponseSerializer implements PrimitiveSerializer<FeedbackCreate201Response> {
  @override
  final Iterable<Type> types = const [FeedbackCreate201Response, _$FeedbackCreate201Response];

  @override
  final String wireName = r'FeedbackCreate201Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    FeedbackCreate201Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    FeedbackCreate201Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required FeedbackCreate201ResponseBuilder result,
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
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  FeedbackCreate201Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = FeedbackCreate201ResponseBuilder();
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

