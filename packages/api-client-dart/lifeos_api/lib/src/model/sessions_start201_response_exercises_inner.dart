//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:lifeos_api/src/model/sessions_start201_response_exercises_inner_sets_inner.dart';
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'sessions_start201_response_exercises_inner.g.dart';

/// SessionsStart201ResponseExercisesInner
///
/// Properties:
/// * [id] 
/// * [exerciseId] 
/// * [position] 
/// * [sets] 
@BuiltValue()
abstract class SessionsStart201ResponseExercisesInner implements Built<SessionsStart201ResponseExercisesInner, SessionsStart201ResponseExercisesInnerBuilder> {
  @BuiltValueField(wireName: r'id')
  String get id;

  @BuiltValueField(wireName: r'exerciseId')
  String get exerciseId;

  @BuiltValueField(wireName: r'position')
  int get position;

  @BuiltValueField(wireName: r'sets')
  BuiltList<SessionsStart201ResponseExercisesInnerSetsInner> get sets;

  SessionsStart201ResponseExercisesInner._();

  factory SessionsStart201ResponseExercisesInner([void updates(SessionsStart201ResponseExercisesInnerBuilder b)]) = _$SessionsStart201ResponseExercisesInner;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(SessionsStart201ResponseExercisesInnerBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<SessionsStart201ResponseExercisesInner> get serializer => _$SessionsStart201ResponseExercisesInnerSerializer();
}

class _$SessionsStart201ResponseExercisesInnerSerializer implements PrimitiveSerializer<SessionsStart201ResponseExercisesInner> {
  @override
  final Iterable<Type> types = const [SessionsStart201ResponseExercisesInner, _$SessionsStart201ResponseExercisesInner];

  @override
  final String wireName = r'SessionsStart201ResponseExercisesInner';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    SessionsStart201ResponseExercisesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'id';
    yield serializers.serialize(
      object.id,
      specifiedType: const FullType(String),
    );
    yield r'exerciseId';
    yield serializers.serialize(
      object.exerciseId,
      specifiedType: const FullType(String),
    );
    yield r'position';
    yield serializers.serialize(
      object.position,
      specifiedType: const FullType(int),
    );
    yield r'sets';
    yield serializers.serialize(
      object.sets,
      specifiedType: const FullType(BuiltList, [FullType(SessionsStart201ResponseExercisesInnerSetsInner)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    SessionsStart201ResponseExercisesInner object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required SessionsStart201ResponseExercisesInnerBuilder result,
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
        case r'exerciseId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.exerciseId = valueDes;
          break;
        case r'position':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.position = valueDes;
          break;
        case r'sets':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(SessionsStart201ResponseExercisesInnerSetsInner)]),
          ) as BuiltList<SessionsStart201ResponseExercisesInnerSetsInner>;
          result.sets.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  SessionsStart201ResponseExercisesInner deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = SessionsStart201ResponseExercisesInnerBuilder();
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

