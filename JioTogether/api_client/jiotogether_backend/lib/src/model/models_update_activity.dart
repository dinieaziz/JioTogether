//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'models_update_activity.g.dart';

/// ModelsUpdateActivity
///
/// Properties:
/// * [description] 
/// * [duration] 
/// * [endDate] 
/// * [endTime] 
/// * [locationLine1] 
/// * [locationLine2] 
/// * [locationName] 
/// * [locationPostal] 
/// * [media] 
/// * [name] 
/// * [noParticipants] 
/// * [noVolunteers] 
/// * [organiserId] 
/// * [startDate] 
/// * [startTime] 
/// * [tags] 
/// * [updatedAt] 
@BuiltValue()
abstract class ModelsUpdateActivity implements Built<ModelsUpdateActivity, ModelsUpdateActivityBuilder> {
  @BuiltValueField(wireName: r'description')
  String? get description;

  @BuiltValueField(wireName: r'duration')
  String? get duration;

  @BuiltValueField(wireName: r'endDate')
  String? get endDate;

  @BuiltValueField(wireName: r'endTime')
  String? get endTime;

  @BuiltValueField(wireName: r'locationLine1')
  String? get locationLine1;

  @BuiltValueField(wireName: r'locationLine2')
  String? get locationLine2;

  @BuiltValueField(wireName: r'locationName')
  String? get locationName;

  @BuiltValueField(wireName: r'locationPostal')
  String? get locationPostal;

  @BuiltValueField(wireName: r'media')
  BuiltList<String>? get media;

  @BuiltValueField(wireName: r'name')
  String? get name;

  @BuiltValueField(wireName: r'noParticipants')
  int? get noParticipants;

  @BuiltValueField(wireName: r'noVolunteers')
  int? get noVolunteers;

  @BuiltValueField(wireName: r'organiserId')
  String? get organiserId;

  @BuiltValueField(wireName: r'startDate')
  String? get startDate;

  @BuiltValueField(wireName: r'startTime')
  String? get startTime;

  @BuiltValueField(wireName: r'tags')
  BuiltList<String>? get tags;

  @BuiltValueField(wireName: r'updatedAt')
  String? get updatedAt;

  ModelsUpdateActivity._();

  factory ModelsUpdateActivity([void updates(ModelsUpdateActivityBuilder b)]) = _$ModelsUpdateActivity;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ModelsUpdateActivityBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ModelsUpdateActivity> get serializer => _$ModelsUpdateActivitySerializer();
}

class _$ModelsUpdateActivitySerializer implements PrimitiveSerializer<ModelsUpdateActivity> {
  @override
  final Iterable<Type> types = const [ModelsUpdateActivity, _$ModelsUpdateActivity];

  @override
  final String wireName = r'ModelsUpdateActivity';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ModelsUpdateActivity object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.description != null) {
      yield r'description';
      yield serializers.serialize(
        object.description,
        specifiedType: const FullType(String),
      );
    }
    if (object.duration != null) {
      yield r'duration';
      yield serializers.serialize(
        object.duration,
        specifiedType: const FullType(String),
      );
    }
    if (object.endDate != null) {
      yield r'endDate';
      yield serializers.serialize(
        object.endDate,
        specifiedType: const FullType(String),
      );
    }
    if (object.endTime != null) {
      yield r'endTime';
      yield serializers.serialize(
        object.endTime,
        specifiedType: const FullType(String),
      );
    }
    if (object.locationLine1 != null) {
      yield r'locationLine1';
      yield serializers.serialize(
        object.locationLine1,
        specifiedType: const FullType(String),
      );
    }
    if (object.locationLine2 != null) {
      yield r'locationLine2';
      yield serializers.serialize(
        object.locationLine2,
        specifiedType: const FullType(String),
      );
    }
    if (object.locationName != null) {
      yield r'locationName';
      yield serializers.serialize(
        object.locationName,
        specifiedType: const FullType(String),
      );
    }
    if (object.locationPostal != null) {
      yield r'locationPostal';
      yield serializers.serialize(
        object.locationPostal,
        specifiedType: const FullType(String),
      );
    }
    if (object.media != null) {
      yield r'media';
      yield serializers.serialize(
        object.media,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.name != null) {
      yield r'name';
      yield serializers.serialize(
        object.name,
        specifiedType: const FullType(String),
      );
    }
    if (object.noParticipants != null) {
      yield r'noParticipants';
      yield serializers.serialize(
        object.noParticipants,
        specifiedType: const FullType(int),
      );
    }
    if (object.noVolunteers != null) {
      yield r'noVolunteers';
      yield serializers.serialize(
        object.noVolunteers,
        specifiedType: const FullType(int),
      );
    }
    if (object.organiserId != null) {
      yield r'organiserId';
      yield serializers.serialize(
        object.organiserId,
        specifiedType: const FullType(String),
      );
    }
    if (object.startDate != null) {
      yield r'startDate';
      yield serializers.serialize(
        object.startDate,
        specifiedType: const FullType(String),
      );
    }
    if (object.startTime != null) {
      yield r'startTime';
      yield serializers.serialize(
        object.startTime,
        specifiedType: const FullType(String),
      );
    }
    if (object.tags != null) {
      yield r'tags';
      yield serializers.serialize(
        object.tags,
        specifiedType: const FullType(BuiltList, [FullType(String)]),
      );
    }
    if (object.updatedAt != null) {
      yield r'updatedAt';
      yield serializers.serialize(
        object.updatedAt,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ModelsUpdateActivity object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ModelsUpdateActivityBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.description = valueDes;
          break;
        case r'duration':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.duration = valueDes;
          break;
        case r'endDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.endDate = valueDes;
          break;
        case r'endTime':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.endTime = valueDes;
          break;
        case r'locationLine1':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.locationLine1 = valueDes;
          break;
        case r'locationLine2':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.locationLine2 = valueDes;
          break;
        case r'locationName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.locationName = valueDes;
          break;
        case r'locationPostal':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.locationPostal = valueDes;
          break;
        case r'media':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.media.replace(valueDes);
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'noParticipants':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.noParticipants = valueDes;
          break;
        case r'noVolunteers':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.noVolunteers = valueDes;
          break;
        case r'organiserId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.organiserId = valueDes;
          break;
        case r'startDate':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.startDate = valueDes;
          break;
        case r'startTime':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.startTime = valueDes;
          break;
        case r'tags':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(String)]),
          ) as BuiltList<String>;
          result.tags.replace(valueDes);
          break;
        case r'updatedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.updatedAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ModelsUpdateActivity deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ModelsUpdateActivityBuilder();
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

