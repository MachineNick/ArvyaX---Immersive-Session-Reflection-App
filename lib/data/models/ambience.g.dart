// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ambience.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AmbienceAdapter extends TypeAdapter<Ambience> {
  @override
  final int typeId = 0;

  @override
  Ambience read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Ambience(
      id: fields[0] as String,
      title: fields[1] as String,
      tag: fields[2] as String,
      duration: fields[3] as int,
      description: fields[4] as String,
      thumbnail: fields[5] as String,
      audioFile: fields[6] as String,
      sensoryRecipe: (fields[7] as List).cast<String>(),
    );
  }

  @override
  void write(BinaryWriter writer, Ambience obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.tag)
      ..writeByte(3)
      ..write(obj.duration)
      ..writeByte(4)
      ..write(obj.description)
      ..writeByte(5)
      ..write(obj.thumbnail)
      ..writeByte(6)
      ..write(obj.audioFile)
      ..writeByte(7)
      ..write(obj.sensoryRecipe);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AmbienceAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
