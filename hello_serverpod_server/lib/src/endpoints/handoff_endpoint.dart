import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_helper.dart';

/// Private senior-to-junior club continuity space for rosters, reports, docs,
/// checklists, and handover notes.
class HandoffEndpoint extends Endpoint {
  static const _allowedTypes = {
    'roster',
    'report',
    'doc',
    'checklist',
    'handover_note',
  };

  /// Lists all handoff items for a club (club lead or Council Admin only).
  Future<List<HandoffItem>> list(
    Session session,
    String token,
    int clubId,
  ) async {
    await AuthHelper.requireClubAccess(session, token, clubId);
    return HandoffItem.db.find(
      session,
      where: (t) => t.clubId.equals(clubId),
      orderBy: (t) => t.updatedAt.desc(),
    );
  }

  /// Adds a new item to the club's private handoff space.
  Future<HandoffItem> create(
    Session session,
    String token, {
    required int clubId,
    required String itemType,
    required String title,
    required String content,
    String? externalUrl,
    String academicYear = '2026-27',
  }) async {
    final user = await AuthHelper.requireClubAccess(session, token, clubId);
    if (!_allowedTypes.contains(itemType)) {
      throw ApiException(message: 'Invalid handoff item type.');
    }
    if (title.trim().length < 2) {
      throw ApiException(message: 'Please enter a title.');
    }
    final now = DateTime.now().toUtc();
    return HandoffItem.db.insertRow(
      session,
      HandoffItem(
        clubId: clubId,
        itemType: itemType,
        title: title.trim(),
        content: content.trim(),
        externalUrl: _nullIfEmpty(externalUrl),
        authorName: user.name,
        isCompleted: false,
        academicYear: academicYear.trim().isEmpty
            ? '2026-27'
            : academicYear.trim(),
        updatedAt: now,
        createdAt: now,
      ),
    );
  }

  /// Toggles completion status on a handoff checklist/report item.
  Future<HandoffItem> toggleComplete(
    Session session,
    String token,
    int itemId,
  ) async {
    final item = await HandoffItem.db.findById(session, itemId);
    if (item == null) {
      throw ApiException(message: 'Handoff item not found.');
    }
    await AuthHelper.requireClubAccess(session, token, item.clubId);
    return HandoffItem.db.updateRow(
      session,
      item.copyWith(
        isCompleted: !item.isCompleted,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
  }

  /// Deletes a handoff item.
  Future<bool> delete(
    Session session,
    String token,
    int itemId,
  ) async {
    final item = await HandoffItem.db.findById(session, itemId);
    if (item == null) {
      throw ApiException(message: 'Handoff item not found.');
    }
    await AuthHelper.requireClubAccess(session, token, item.clubId);
    await HandoffItem.db.deleteRow(session, item);
    return true;
  }

  String? _nullIfEmpty(String? value) {
    if (value == null) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
}
