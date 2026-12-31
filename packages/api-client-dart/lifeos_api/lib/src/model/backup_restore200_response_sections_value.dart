//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'backup_restore200_response_sections_value.g.dart';

/// BackupRestore200ResponseSectionsValue
///
/// Properties:
/// * [created] 
/// * [skipped] 
/// * [failed] 
/// * [problems] 
@BuiltValue()
abstract class BackupRestore200ResponseSectionsValue implements Built<BackupRestore200ResponseSectionsValue, BackupRestore200ResponseSectionsValueBuilder> {
  @BuiltValueField(wireName: r'created')
  int get created;

  @BuiltValueField(wireName: r'skipped')
  int get skipped;

  @BuiltValueField(wireName: r'failed')
  int get failed;

  @BuiltValueField(wireName: r'problems')
  BuiltList<String> get problems;

  BackupRestore200ResponseSectionsValue._();

  factory BackupRestore200ResponseSectionsValue([void updates(BackupRestore200ResponseSectionsValueBuilder b)]) = _$BackupRestore200ResponseSectionsValue;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(BackupRestore200ResponseSectionsValueBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<BackupRestore200ResponseSectionsValue> get serializer => _$BackupRestore200ResponseSectionsValueSerializer();
}

class _$BackupRestore200ResponseSectionsValueSerializer implements PrimitiveSerializer<BackupRestore200ResponseSectionsValue> {
  @override
  final Iterable<Type> types = const [BackupRestore200ResponseSectionsValue, _$BackupRestore200ResponseSectionsValue];

  @override
  final String wireName = r'BackupRestore200ResponseSectionsValue';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    BackupRestore200ResponseSectionsValue object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'created';
    yield serializers.serialize(
      object.created,
      specifiedType: const FullType(int),
    );
    yield r'skipped';
    yield serializers.serialize(
      object.skipped,
      specifiedType: const FullType(int),
    );
    yield r'failed';
    yield serializers.serialize(
      object.failed,
      specifiedType: const FullType(int),
    );
    yield r'problems';
    yield serializers.serialize(
      object.problems,
      specifiedType: const FullType(BuiltList, [FullType(String)]),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    BackupRestore200ResponseSectionsValue object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required BackupRestore200ResponseSectionsValueBuilder result,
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
        case r'skipped':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.skipped = valueDes;
          break;
        case r'failed':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.failed = valueDes;
          break;
        case r'problems':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.problems.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  BackupRestore200ResponseSectionsValue deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = BackupRestore200ResponseSectionsValueBuilder();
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

