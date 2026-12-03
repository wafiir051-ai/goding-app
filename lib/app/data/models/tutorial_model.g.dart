// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tutorial_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TutorialAdapter extends TypeAdapter<Tutorial> {
  @override
  final typeId = 0;

  @override
  Tutorial read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read()};
    return Tutorial(
      id: fields[0] as String,
      name: fields[1] as String,
      thumbnail: fields[2] == null ? '' : fields[2] as String,
      category: fields[3] == null ? '' : fields[3] as String,
      author: fields[4] == null ? '' : fields[4] as String,
      description: fields[5] == null ? '' : fields[5] as String,
      body: fields[6] == null ? '' : fields[6] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Tutorial obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.thumbnail)
      ..writeByte(3)
      ..write(obj.category)
      ..writeByte(4)
      ..write(obj.author)
      ..writeByte(5)
      ..write(obj.description)
      ..writeByte(6)
      ..write(obj.body);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TutorialAdapter && runtimeType == other.runtimeType && typeId == other.typeId;
}
