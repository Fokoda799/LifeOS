//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:lifeos_api/src/model/body_list200_response_entries_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'body_list200_response.g.dart';

/// BodyList200Response
///
/// Properties:
/// * [entries] 
/// * [truncated] 
@BuiltValue()
abstract class BodyList200Response implements Built<BodyList200Response, BodyList200ResponseBuilder> {
  @BuiltValueField(wireName: r'entries')
  BuiltList<BodyList200ResponseEntriesInner> get entries;

  @BuiltValueField(wireName: r'truncated')
  bool get truncated;

  BodyList200Response._();

  factory BodyList200Response([void updates(BodyList200ResponseBuilder b)]) = _$BodyList200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BodyList200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BodyList200Response> get serializer => _$BodyList200ResponseSerializer();
}

class _$BodyList200ResponseSerializer implements PrimitiveSerializer<BodyList200Response> {
  @override
  final Iterable<Type> types = const [BodyList200Response, _$BodyList200Response];

  @override
  final String wireName = r'BodyList200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BodyList200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'entries';
    yield serializers.serialize(
      object.entries,
      specifiedType: const FullType(BuiltList, [FullType(BodyList200ResponseEntriesInner)]),
    );
    yield r'truncated';
    yield serializers.serialize(
      object.truncated,
      specifiedType: const FullType(bool),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BodyList200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BodyList200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'entries':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(BodyList200ResponseEntriesInner)]),
          ) as BuiltList<BodyList200ResponseEntriesInner>;
          result.entries.replace(valueDes);
          break;
        case r'truncated':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(bool),
          ) as bool;
          result.truncated = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BodyList200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BodyList200ResponseBuilder();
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

