//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'recurring_run200_response.g.dart';

/// RecurringRun200Response
///
/// Properties:
/// * [created] 
@BuiltValue()
abstract class RecurringRun200Response implements Built<RecurringRun200Response, RecurringRun200ResponseBuilder> {
  @BuiltValueField(wireName: r'created')
  int get created;

  RecurringRun200Response._();

  factory RecurringRun200Response([void updates(RecurringRun200ResponseBuilder b)]) = _$RecurringRun200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RecurringRun200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RecurringRun200Response> get serializer => _$RecurringRun200ResponseSerializer();
}

class _$RecurringRun200ResponseSerializer implements PrimitiveSerializer<RecurringRun200Response> {
  @override
  final Iterable<Type> types = const [RecurringRun200Response, _$RecurringRun200Response];

  @override
  final String wireName = r'RecurringRun200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RecurringRun200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'created';
    yield serializers.serialize(
      object.created,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RecurringRun200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RecurringRun200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'created':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.created = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RecurringRun200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RecurringRun200ResponseBuilder();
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

