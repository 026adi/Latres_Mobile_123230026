// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tv_show_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class TvShowModelAdapter extends TypeAdapter<TvShowModel> {
  @override
  final int typeId = 0;

  @override
  TvShowModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TvShowModel(
      id: fields[0] as int,
      name: fields[1] as String,
      image: fields[2] as String,
      rating: fields[3] as double,
      genres: (fields[4] as List).cast<String>(),
      summary: fields[5] as String,
    );
  }

  @override
  void write(BinaryWriter writer, TvShowModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.name)
      ..writeByte(2)
      ..write(obj.image)
      ..writeByte(3)
      ..write(obj.rating)
      ..writeByte(4)
      ..write(obj.genres)
      ..writeByte(5)
      ..write(obj.summary);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TvShowModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
