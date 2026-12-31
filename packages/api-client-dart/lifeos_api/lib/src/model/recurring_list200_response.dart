//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:lifeos_api/src/model/recurring_list200_response_recurring_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'recurring_list200_response.g.dart';

/// RecurringList200Response
///
/// Properties:
/// * [recurring] 
@BuiltValue()
abstract class RecurringList200Response implements Built<RecurringList200Response, RecurringList200ResponseBuilder> {
  @BuiltValueField(wireName: r'recurring')
  BuiltList<RecurringList200ResponseRecurringInner> get recurring;

  RecurringList200Response._();

  factory RecurringList200Response([void updates(RecurringList200ResponseBuilder b)]) = _$RecurringList200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RecurringList200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RecurringList200Response> get serializer => _$RecurringList200ResponseSerializer();
}

class _$RecurringList200ResponseSerializer implements PrimitiveSerializer<RecurringList200Response> {
  @override
  final Iterable<Type> types = const [RecurringList200Response, _$RecurringList200Response];

  @override
  final String wireName = r'RecurringList200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RecurringList200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'recurring';
    yield serializers.serialize(
      object.recurring,
      specifiedType: const FullType(BuiltList, [FullType(RecurringList200ResponseRecurringInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RecurringList200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RecurringList200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'recurring':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(RecurringList200ResponseRecurringInner)]),
          ) as BuiltList<RecurringList200ResponseRecurringInner>;
          result.recurring.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RecurringList200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RecurringList200ResponseBuilder();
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

