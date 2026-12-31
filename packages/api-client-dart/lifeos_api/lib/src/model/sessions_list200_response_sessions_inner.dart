//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'sessions_list200_response_sessions_inner.g.dart';

/// SessionsList200ResponseSessionsInner
///
/// Properties:
/// * [id] 
/// * [name] 
/// * [startedAt] 
/// * [endedAt] 
/// * [exerciseCount] 
/// * [doneSets] 
/// * [volumeKg] 
@BuiltValue()
abstract class SessionsList200ResponseSessionsInner implements Built<SessionsList200ResponseSessionsInner, SessionsList200ResponseSessionsInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'startedAt')
  DateTime get startedAt;

  @BuiltValueField(wireName: r'endedAt')
  DateTime? get endedAt;

  @BuiltValueField(wireName: r'exerciseCount')
  int get exerciseCount;

  @BuiltValueField(wireName: r'doneSets')
  int get doneSets;

  @BuiltValueField(wireName: r'volumeKg')
  num get volumeKg;

  SessionsList200ResponseSessionsInner._();

  factory SessionsList200ResponseSessionsInner([void updates(SessionsList200ResponseSessionsInnerBuilder b)]) = _$SessionsList200ResponseSessionsInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SessionsList200ResponseSessionsInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SessionsList200ResponseSessionsInner> get serializer => _$SessionsList200ResponseSessionsInnerSerializer();
}

class _$SessionsList200ResponseSessionsInnerSerializer implements PrimitiveSerializer<SessionsList200ResponseSessionsInner> {
  @override
  final Iterable<Type> types = const [SessionsList200ResponseSessionsInner, _$SessionsList200ResponseSessionsInner];

  @override
  final String wireName = r'SessionsList200ResponseSessionsInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SessionsList200ResponseSessionsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'startedAt';
    yield serializers.serialize(
      object.startedAt,
      specifiedType: const FullType(DateTime),
    );
    yield r'endedAt';
    yield object.endedAt == null ? null : serializers.serialize(
      object.endedAt,
      specifiedType: const FullType.nullable(DateTime),
    );
    yield r'exerciseCount';
    yield serializers.serialize(
      object.exerciseCount,
      specifiedType: const FullType(int),
    );
    yield r'doneSets';
    yield serializers.serialize(
      object.doneSets,
      specifiedType: const FullType(int),
    );
    yield r'volumeKg';
    yield serializers.serialize(
      object.volumeKg,
      specifiedType: const FullType(num),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SessionsList200ResponseSessionsInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SessionsList200ResponseSessionsInnerBuilder result,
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
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'startedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(DateTime),
          ) as DateTime;
          result.startedAt = valueDes;
          break;
        case r'endedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(DateTime),
          ) as DateTime?;
          if (valueDes == null) continue;
          result.endedAt = valueDes;
          break;
        case r'exerciseCount':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.exerciseCount = valueDes;
          break;
        case r'doneSets':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.doneSets = valueDes;
          break;
        case r'volumeKg':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(num),
          ) as num;
          result.volumeKg = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SessionsList200ResponseSessionsInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SessionsList200ResponseSessionsInnerBuilder();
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

