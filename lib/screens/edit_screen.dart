import 'package:flutter/material.dart';

import '../models/note.dart';
import '../services/storage_service.dart';

class EditScreen extends StatefulWidget {
  final Note? note;
  const EditScreen({super.key, this.note});

  @override
  State<EditScreen> createState() => _EditScreenState();
}

class _EditScreenState extends State<EditScreen> {
  late TextEditingController _titleCtrl;
  late TextEditingController _contentCtrl;
  late StorageService _storage;
  late Note _working;

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.note?.title ?? '');
    _contentCtrl = TextEditingController(text: widget.note?.content ?? '');
    StorageService.init().then((s) {
      _storage = s;
      _working =
          widget.note ??
          Note.create(title: _titleCtrl.text, content: _contentCtrl.text);
    });
  }

  Future<void> _saveNoteIfNeeded() async {
    final title = _titleCtrl.text;
    final content = _contentCtrl.text;
    _working.title = title;
    _working.content = content;
    _working.updatedAt = DateTime.now();
    await _storage.upsertNote(_working);
  }

  Future<bool> _onWillPop() async {
    await _saveNoteIfNeeded();
    return true;
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _contentCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(title: const Text('Soạn ghi chú')),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextField(
                  controller: _titleCtrl,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: 'Tiêu đề',
                  ),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: TextField(
                    controller: _contentCtrl,
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Nội dung...',
                    ),
                    keyboardType: TextInputType.multiline,
                    maxLines: null,
                    expands: true,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
