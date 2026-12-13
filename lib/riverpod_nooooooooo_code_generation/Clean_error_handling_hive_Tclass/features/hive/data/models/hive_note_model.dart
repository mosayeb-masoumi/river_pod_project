import 'package:hive/hive.dart';

class Note {
  const Note({
    required this.id,
    required this.title,
    required this.content,
  });

  final String id;
  final String title;
  final String content;
}

class NoteAdapter extends TypeAdapter<Note> {
  @override
  final int typeId = 2;

  @override
  Note read(BinaryReader reader) => Note(
    id: reader.readString(),
    title: reader.readString(),
    content: reader.readString(),
  );

  @override
  void write(BinaryWriter writer, Note note) {
    writer.writeString(note.id);
    writer.writeString(note.title);
    writer.writeString(note.content);
  }
}
