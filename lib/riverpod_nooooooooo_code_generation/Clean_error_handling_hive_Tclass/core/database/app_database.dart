import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart' as path_provider;
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/hive/data/models/hive_note_model.dart';
import 'package:riverpod_example/riverpod_nooooooooo_code_generation/Clean_error_handling_hive_Tclass/features/hive/data/models/hive_profile_model.dart';



class AppDatabase {
  AppDatabase();

  static const String _profilesBoxName = 'profiles';
  static const String _notesBoxName = 'notes';

  Box<Profile>? _profilesBox;
  Box<Note>? _notesBox;

  bool get isInitialized =>
      _profilesBox?.isOpen == true && _notesBox?.isOpen == true;

  Future<void> init() async {
    if (isInitialized) return;

    final directory =
    await path_provider.getApplicationDocumentsDirectory();
    Hive.init(directory.path);

    _registerAdapters();

    _profilesBox = Hive.isBoxOpen(_profilesBoxName)
        ? Hive.box<Profile>(_profilesBoxName)
        : await Hive.openBox<Profile>(_profilesBoxName);

    _notesBox = Hive.isBoxOpen(_notesBoxName)
        ? Hive.box<Note>(_notesBoxName)
        : await Hive.openBox<Note>(_notesBoxName);
  }

  void _registerAdapters() {
    final profileAdapter = ProfileAdapter();
    if (!Hive.isAdapterRegistered(profileAdapter.typeId)) {
      Hive.registerAdapter(profileAdapter);
    }

    final noteAdapter = NoteAdapter();
    if (!Hive.isAdapterRegistered(noteAdapter.typeId)) {
      Hive.registerAdapter(noteAdapter);
    }

    // Adapterهای مدل‌های آینده را هم اینجا، قبل از openBox، ثبت کن.
  }

  Box<Profile> get _profiles {
    final box = _profilesBox;
    if (box == null || !box.isOpen) {
      throw StateError('ابتدا AppDatabase.init() را اجرا کنید.');
    }
    return box;
  }

  Box<Note> get _notes {
    final box = _notesBox;
    if (box == null || !box.isOpen) {
      throw StateError('ابتدا AppDatabase.init() را اجرا کنید.');
    }
    return box;
  }

  // -------------------- Profiles --------------------

  Future<void> addOrUpdateProfile(Profile profile) async {
    await _profiles.put(profile.id, profile);
  }

  Profile? getProfile(String id) {
    return _profiles.get(id);
  }

  List<Profile> getProfiles() {
    return _profiles.values.toList(growable: false);
  }

  Future<void> deleteProfile(String id) async {
    await _profiles.delete(id);
  }

  // ---------------------- Notes ----------------------

  Future<void> addOrUpdateNote(Note note) async {
    await _notes.put(note.id, note);
  }

  Note? getNote(String id) {
    return _notes.get(id);
  }

  List<Note> getNotes() {
    return _notes.values.toList(growable: false);
  }

  Future<void> deleteNote(String id) async {
    await _notes.delete(id);
  }

  // -------- Clear data / close connections --------

  /// همهٔ داده‌های Boxهای تحت مدیریت این کلاس را پاک می‌کند.
  /// Boxها باز می‌مانند و بعد از آن می‌توان دوباره داده ذخیره کرد.
  Future<void> clearAllDatabase() async {
    await _profiles.clear();
    await _notes.clear();
  }

  /// معمولاً هنگام پایان عمر AppDatabase استفاده می‌شود.
  Future<void> close() async {
    final profilesBox = _profilesBox;
    final notesBox = _notesBox;

    if (profilesBox != null && profilesBox.isOpen) {
      await profilesBox.close();
    }
    if (notesBox != null && notesBox.isOpen) {
      await notesBox.close();
    }

    _profilesBox = null;
    _notesBox = null;
  }
}
