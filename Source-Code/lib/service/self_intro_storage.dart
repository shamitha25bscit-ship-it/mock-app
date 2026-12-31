import 'package:shared_preferences/shared_preferences.dart';

import '../models/self_intro_draft.dart';
import 'firestore_service.dart';

class SelfIntroStorage {
  const SelfIntroStorage();

  static const String _storageKey = 'introva_self_intro_drafts_v1';

  Future<List<SelfIntroDraft>> loadDrafts() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) {
      return [];
    }
    try {
      return SelfIntroDraft.decodeList(raw);
    } catch (_) {
      return [];
    }
  }

  Future<void> saveDrafts(List<SelfIntroDraft> drafts) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, SelfIntroDraft.encodeList(drafts));
    for (final draft in drafts) {
      await FirestoreService.instance.savePracticeDraft(draft);
    }
  }

  Future<void> deleteDraft(String draftId) async {
    await FirestoreService.instance.deletePracticeDraft(draftId);
  }
}
