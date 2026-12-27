import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_helper.dart';
import '../services/seed_service.dart';

/// Club directory, recruitment management, bookmarks, and council approvals.
class ClubEndpoint extends Endpoint {
  /// Lists clubs with optional category, recruitment status, and search filters.
  Future<List<Club>> list(
    Session session, {
    String? category,
    String? search,
    String? recruitmentStatus,
    bool includePending = false,
  }) async {
    await SeedService.ensureSeeded(session);
    final clubs = await Club.db.find(
      session,
      orderBy: (t) => t.isFeatured.desc(),
    );

    final q = search?.trim().toLowerCase() ?? '';
    final cat = category?.trim() ?? '';
    final rec = recruitmentStatus?.trim() ?? '';

    final filtered = clubs.where((club) {
      if (!includePending && club.approvalStatus != 'approved') return false;
      if (cat.isNotEmpty && cat != 'All' && club.category != cat) return false;
      if (rec.isNotEmpty && rec != 'all' && club.recruitmentStatus != rec) {
        return false;
      }
      if (q.isNotEmpty) {
        final haystack =
            '${club.name} ${club.category} ${club.tagline} ${club.description} ${club.recruitmentRoles ?? ''}'
                .toLowerCase();
        if (!haystack.contains(q)) return false;
      }
      return true;
    }).toList();

    filtered.sort((a, b) {
      if (a.approvalStatus == 'pending' && b.approvalStatus != 'pending') {
        return -1;
      }
      if (b.approvalStatus == 'pending' && a.approvalStatus != 'pending') {
        return 1;
      }
      if (a.isFeatured != b.isFeatured) return a.isFeatured ? -1 : 1;
      return b.memberCount.compareTo(a.memberCount);
    });
    return filtered;
  }

  /// Gets a single club by ID.
  Future<Club?> getById(Session session, int id) async {
    await SeedService.ensureSeeded(session);
    return Club.db.findById(session, id);
  }

  /// Proposes a new club (pending for students/leads; approved immediately for admins).
  Future<Club> create(
    Session session,
    String token, {
    required String name,
    required String category,
    required String tagline,
    required String description,
    String colorHex = '#4F46E5',
    String iconName = 'groups',
    String? whatsappUrl,
    String? instagramHandle,
    String? discordUrl,
    String? websiteUrl,
  }) async {
    final user = await AuthHelper.requireUser(session, token);
    final cleanedName = name.trim();
    if (cleanedName.length < 3) {
      throw ApiException(message: 'Club name must be at least 3 characters.');
    }
    if (tagline.trim().isEmpty) {
      throw ApiException(message: 'Please provide a short tagline.');
    }

    var baseSlug = cleanedName
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
        .replaceAll(RegExp(r'^-|-$'), '');
    if (baseSlug.isEmpty) baseSlug = 'club';
    var slug = baseSlug;
    var suffix = 2;
    while (await Club.db.findFirstRow(
          session,
          where: (t) => t.slug.equals(slug),
        ) !=
        null) {
      slug = '$baseSlug-$suffix';
      suffix++;
    }

    final club = await Club.db.insertRow(
      session,
      Club(
        name: cleanedName,
        slug: slug,
        category: category.trim().isEmpty ? 'Social' : category.trim(),
        tagline: tagline.trim(),
        description: description.trim().isEmpty
            ? tagline.trim()
            : description.trim(),
        colorHex: colorHex.trim().isEmpty ? '#4F46E5' : colorHex.trim(),
        iconName: iconName.trim().isEmpty ? 'groups' : iconName.trim(),
        memberCount: 1,
        approvalStatus: user.role == 'admin' ? 'approved' : 'pending',
        isFeatured: false,
        leadEmail: user.email,
        leadName: user.name,
        whatsappUrl: _nullIfEmpty(whatsappUrl),
        instagramHandle: _nullIfEmpty(instagramHandle),
        discordUrl: _nullIfEmpty(discordUrl),
        websiteUrl: _nullIfEmpty(websiteUrl),
        recruitmentStatus: 'interest_form',
        recruitmentDeadline: null,
        recruitmentRoles: 'Founding Members',
        recruitmentUrl: null,
        recruitmentNotes: null,
        createdAt: DateTime.now().toUtc(),
      ),
    );
    return club;
  }

  /// Updates a club's live recruitment status, deadline, roles, and apply link.
  Future<Club> updateRecruitment(
    Session session,
    String token, {
    required int clubId,
    required String status,
    DateTime? deadline,
    String? roles,
    String? url,
    String? notes,
  }) async {
    await AuthHelper.requireClubAccess(session, token, clubId);
    const allowed = {'open', 'auditions', 'interest_form', 'closed'};
    if (!allowed.contains(status)) {
      throw ApiException(message: 'Invalid recruitment status.');
    }
    final club = await Club.db.findById(session, clubId);
    if (club == null) {
      throw ApiException(message: 'Club not found.');
    }
    final updated = club.copyWith(
      recruitmentStatus: status,
      recruitmentDeadline: deadline,
      recruitmentRoles: _nullIfEmpty(roles),
      recruitmentUrl: _nullIfEmpty(url),
      recruitmentNotes: _nullIfEmpty(notes),
    );
    return Club.db.updateRow(session, updated);
  }

  /// Updates a club's tagline, description, and social links.
  Future<Club> updateSocials(
    Session session,
    String token, {
    required int clubId,
    required String tagline,
    required String description,
    String? whatsappUrl,
    String? instagramHandle,
    String? discordUrl,
    String? websiteUrl,
  }) async {
    await AuthHelper.requireClubAccess(session, token, clubId);
    final club = await Club.db.findById(session, clubId);
    if (club == null) {
      throw ApiException(message: 'Club not found.');
    }
    final updated = club.copyWith(
      tagline: tagline.trim().isEmpty ? club.tagline : tagline.trim(),
      description: description.trim().isEmpty
          ? club.description
          : description.trim(),
      whatsappUrl: _nullIfEmpty(whatsappUrl),
      instagramHandle: _nullIfEmpty(instagramHandle),
      discordUrl: _nullIfEmpty(discordUrl),
      websiteUrl: _nullIfEmpty(websiteUrl),
    );
    return Club.db.updateRow(session, updated);
  }

  /// Council Admin action to approve, reject, or feature a club.
  Future<Club> setApproval(
    Session session,
    String token, {
    required int clubId,
    required String approvalStatus,
    required bool isFeatured,
  }) async {
    await AuthHelper.requireAdmin(session, token);
    const allowed = {'approved', 'pending', 'rejected'};
    if (!allowed.contains(approvalStatus)) {
      throw ApiException(message: 'Invalid approval status.');
    }
    final club = await Club.db.findById(session, clubId);
    if (club == null) {
      throw ApiException(message: 'Club not found.');
    }
    return Club.db.updateRow(
      session,
      club.copyWith(approvalStatus: approvalStatus, isFeatured: isFeatured),
    );
  }

  /// Toggles a bookmark for a club. Returns true if now bookmarked.
  Future<bool> toggleBookmark(
    Session session,
    String token,
    int clubId,
  ) async {
    final user = await AuthHelper.requireUser(session, token);
    final existing = await ClubBookmark.db.findFirstRow(
      session,
      where: (t) => t.clubId.equals(clubId) & t.userId.equals(user.id!),
    );
    if (existing != null) {
      await ClubBookmark.db.deleteRow(session, existing);
      return false;
    }
    await ClubBookmark.db.insertRow(
      session,
      ClubBookmark(
        clubId: clubId,
        userId: user.id!,
        createdAt: DateTime.now().toUtc(),
      ),
    );
    return true;
  }

  /// Returns IDs of clubs bookmarked by the signed-in user.
  Future<List<int>> myBookmarkIds(Session session, String token) async {
    final user = await AuthHelper.requireUser(session, token);
    final rows = await ClubBookmark.db.find(
      session,
      where: (t) => t.userId.equals(user.id!),
    );
    return rows.map((e) => e.clubId).toList();
  }

  /// Returns full club records bookmarked by the signed-in user.
  Future<List<Club>> myBookmarks(Session session, String token) async {
    final ids = await myBookmarkIds(session, token);
    if (ids.isEmpty) return [];
    final all = await Club.db.find(session);
    return all.where((c) => ids.contains(c.id)).toList();
  }

  String? _nullIfEmpty(String? value) {
    if (value == null) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
}
