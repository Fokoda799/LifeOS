//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:lifeos_api/src/model/football_list200_response_entries_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'football_list200_response.g.dart';

/// FootballList200Response
///
/// Properties:
/// * [entries] 
/// * [truncated] 
@BuiltValue()
abstract class FootballList200Response implements Built<FootballList200Response, FootballList200ResponseBuilder> {
  @BuiltValueField(wireName: r'entries')
  BuiltList<FootballList200ResponseEntriesInner> get entries;

  @BuiltValueField(wireName: r'truncated')
  bool get truncated;

  FootballList200Response._();

  factory FootballList200Response([void updates(FootballList200ResponseBuilder b)]) = _$FootballList200Response;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(FootballList200ResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<FootballList200Response> get serializer => _$FootballList200ResponseSerializer();
}

class _$FootballList200ResponseSerializer implements PrimitiveSerializer<FootballList200Response> {
  @override
  final Iterable<Type> types = const [FootballList200Response, _$FootballList200Response];

  @override
  final String wireName = r'FootballList200Response';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    FootballList200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'entries';
    yield serializers.serialize(
      object.entries,
      specifiedType: const FullType(BuiltList, [FullType(FootballList200ResponseEntriesInner)]),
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
    FootballList200Response object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required FootballList200ResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'entries':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(FootballList200ResponseEntriesInner)]),
          ) as BuiltList<FootballList200ResponseEntriesInner>;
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
  FootballList200Response deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = FootballList200ResponseBuilder();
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

