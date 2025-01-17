// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'models_update_activity.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ModelsUpdateActivity extends ModelsUpdateActivity {
  @override
  final String? description;
  @override
  final String? duration;
  @override
  final String? endDate;
  @override
  final String? endTime;
  @override
  final String? locationLine1;
  @override
  final String? locationLine2;
  @override
  final String? locationName;
  @override
  final String? locationPostal;
  @override
  final BuiltList<String>? media;
  @override
  final String? name;
  @override
  final int? noParticipants;
  @override
  final int? noVolunteers;
  @override
  final String? organiserId;
  @override
  final String? startDate;
  @override
  final String? startTime;
  @override
  final BuiltList<String>? tags;
  @override
  final String? updatedAt;

  factory _$ModelsUpdateActivity(
          [void Function(ModelsUpdateActivityBuilder)? updates]) =>
      (new ModelsUpdateActivityBuilder()..update(updates))._build();

  _$ModelsUpdateActivity._(
      {this.description,
      this.duration,
      this.endDate,
      this.endTime,
      this.locationLine1,
      this.locationLine2,
      this.locationName,
      this.locationPostal,
      this.media,
      this.name,
      this.noParticipants,
      this.noVolunteers,
      this.organiserId,
      this.startDate,
      this.startTime,
      this.tags,
      this.updatedAt})
      : super._();

  @override
  ModelsUpdateActivity rebuild(
          void Function(ModelsUpdateActivityBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ModelsUpdateActivityBuilder toBuilder() =>
      new ModelsUpdateActivityBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ModelsUpdateActivity &&
        description == other.description &&
        duration == other.duration &&
        endDate == other.endDate &&
        endTime == other.endTime &&
        locationLine1 == other.locationLine1 &&
        locationLine2 == other.locationLine2 &&
        locationName == other.locationName &&
        locationPostal == other.locationPostal &&
        media == other.media &&
        name == other.name &&
        noParticipants == other.noParticipants &&
        noVolunteers == other.noVolunteers &&
        organiserId == other.organiserId &&
        startDate == other.startDate &&
        startTime == other.startTime &&
        tags == other.tags &&
        updatedAt == other.updatedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, duration.hashCode);
    _$hash = $jc(_$hash, endDate.hashCode);
    _$hash = $jc(_$hash, endTime.hashCode);
    _$hash = $jc(_$hash, locationLine1.hashCode);
    _$hash = $jc(_$hash, locationLine2.hashCode);
    _$hash = $jc(_$hash, locationName.hashCode);
    _$hash = $jc(_$hash, locationPostal.hashCode);
    _$hash = $jc(_$hash, media.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, noParticipants.hashCode);
    _$hash = $jc(_$hash, noVolunteers.hashCode);
    _$hash = $jc(_$hash, organiserId.hashCode);
    _$hash = $jc(_$hash, startDate.hashCode);
    _$hash = $jc(_$hash, startTime.hashCode);
    _$hash = $jc(_$hash, tags.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ModelsUpdateActivity')
          ..add('description', description)
          ..add('duration', duration)
          ..add('endDate', endDate)
          ..add('endTime', endTime)
          ..add('locationLine1', locationLine1)
          ..add('locationLine2', locationLine2)
          ..add('locationName', locationName)
          ..add('locationPostal', locationPostal)
          ..add('media', media)
          ..add('name', name)
          ..add('noParticipants', noParticipants)
          ..add('noVolunteers', noVolunteers)
          ..add('organiserId', organiserId)
          ..add('startDate', startDate)
          ..add('startTime', startTime)
          ..add('tags', tags)
          ..add('updatedAt', updatedAt))
        .toString();
  }
}

class ModelsUpdateActivityBuilder
    implements Builder<ModelsUpdateActivity, ModelsUpdateActivityBuilder> {
  _$ModelsUpdateActivity? _$v;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  String? _duration;
  String? get duration => _$this._duration;
  set duration(String? duration) => _$this._duration = duration;

  String? _endDate;
  String? get endDate => _$this._endDate;
  set endDate(String? endDate) => _$this._endDate = endDate;

  String? _endTime;
  String? get endTime => _$this._endTime;
  set endTime(String? endTime) => _$this._endTime = endTime;

  String? _locationLine1;
  String? get locationLine1 => _$this._locationLine1;
  set locationLine1(String? locationLine1) =>
      _$this._locationLine1 = locationLine1;

  String? _locationLine2;
  String? get locationLine2 => _$this._locationLine2;
  set locationLine2(String? locationLine2) =>
      _$this._locationLine2 = locationLine2;

  String? _locationName;
  String? get locationName => _$this._locationName;
  set locationName(String? locationName) => _$this._locationName = locationName;

  String? _locationPostal;
  String? get locationPostal => _$this._locationPostal;
  set locationPostal(String? locationPostal) =>
      _$this._locationPostal = locationPostal;

  ListBuilder<String>? _media;
  ListBuilder<String> get media => _$this._media ??= new ListBuilder<String>();
  set media(ListBuilder<String>? media) => _$this._media = media;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  int? _noParticipants;
  int? get noParticipants => _$this._noParticipants;
  set noParticipants(int? noParticipants) =>
      _$this._noParticipants = noParticipants;

  int? _noVolunteers;
  int? get noVolunteers => _$this._noVolunteers;
  set noVolunteers(int? noVolunteers) => _$this._noVolunteers = noVolunteers;

  String? _organiserId;
  String? get organiserId => _$this._organiserId;
  set organiserId(String? organiserId) => _$this._organiserId = organiserId;

  String? _startDate;
  String? get startDate => _$this._startDate;
  set startDate(String? startDate) => _$this._startDate = startDate;

  String? _startTime;
  String? get startTime => _$this._startTime;
  set startTime(String? startTime) => _$this._startTime = startTime;

  ListBuilder<String>? _tags;
  ListBuilder<String> get tags => _$this._tags ??= new ListBuilder<String>();
  set tags(ListBuilder<String>? tags) => _$this._tags = tags;

  String? _updatedAt;
  String? get updatedAt => _$this._updatedAt;
  set updatedAt(String? updatedAt) => _$this._updatedAt = updatedAt;

  ModelsUpdateActivityBuilder() {
    ModelsUpdateActivity._defaults(this);
  }

  ModelsUpdateActivityBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _description = $v.description;
      _duration = $v.duration;
      _endDate = $v.endDate;
      _endTime = $v.endTime;
      _locationLine1 = $v.locationLine1;
      _locationLine2 = $v.locationLine2;
      _locationName = $v.locationName;
      _locationPostal = $v.locationPostal;
      _media = $v.media?.toBuilder();
      _name = $v.name;
      _noParticipants = $v.noParticipants;
      _noVolunteers = $v.noVolunteers;
      _organiserId = $v.organiserId;
      _startDate = $v.startDate;
      _startTime = $v.startTime;
      _tags = $v.tags?.toBuilder();
      _updatedAt = $v.updatedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ModelsUpdateActivity other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$ModelsUpdateActivity;
  }

  @override
  void update(void Function(ModelsUpdateActivityBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ModelsUpdateActivity build() => _build();

  _$ModelsUpdateActivity _build() {
    _$ModelsUpdateActivity _$result;
    try {
      _$result = _$v ??
          new _$ModelsUpdateActivity._(
            description: description,
            duration: duration,
            endDate: endDate,
            endTime: endTime,
            locationLine1: locationLine1,
            locationLine2: locationLine2,
            locationName: locationName,
            locationPostal: locationPostal,
            media: _media?.build(),
            name: name,
            noParticipants: noParticipants,
            noVolunteers: noVolunteers,
            organiserId: organiserId,
            startDate: startDate,
            startTime: startTime,
            tags: _tags?.build(),
            updatedAt: updatedAt,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'media';
        _media?.build();

        _$failedField = 'tags';
        _tags?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'ModelsUpdateActivity', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
