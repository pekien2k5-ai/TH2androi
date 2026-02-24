import 'package:shared_preferences/shared_preferences.dart';
import '../models/note.dart';

class StorageService {
  static const _kNotesKey = 'notes_v1';
  final SharedPreferences _prefs;

  StorageService._(this._prefs);

  static Future<StorageService> init() async {
    final p = await SharedPreferences.getInstance();
    return StorageService._(p);
  }

  Future<List<Note>> loadNotes() async {
    final raw = _prefs.getString(_kNotesKey);
    if (raw == null || raw.isEmpty) return [];
    try {
      final list = Note.listFromJson(raw);
      list.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
      return list;
    } catch (_) {
      return [];
    }
  }

  Future<void> saveNotes(List<Note> notes) async {
    final raw = Note.listToJson(notes);
    await _prefs.setString(_kNotesKey, raw);
  }

  Future<void> upsertNote(Note note) async {
    final notes = await loadNotes();
    final idx = notes.indexWhere((n) => n.id == note.id);
    if (idx >= 0) {
      notes[idx] = note;
    } else {
      notes.insert(0, note);
    }
    await saveNotes(notes);
  }

  Future<void> deleteNoteById(String id) async {
    final notes = await loadNotes();
    notes.removeWhere((n) => n.id == id);
    await saveNotes(notes);
  }
}
