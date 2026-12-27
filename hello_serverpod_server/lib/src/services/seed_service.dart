import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'auth_helper.dart';

/// Idempotently seeds realistic college club, event, recruitment, user, and
/// handoff data on first use so the platform is immediately rich and testable.
class SeedService {
  static const demoPassword = String.fromEnvironment(
    'DEMO_USER_PASSWORD',
    defaultValue: 'campus123',
  );

  static Future<void>? _seedingInFlight;

  static Future<void> ensureSeeded(Session session) async {
    while (_seedingInFlight != null) {
      await _seedingInFlight;
    }
    final future = _ensureSeededInternal(session);
    _seedingInFlight = future;
    try {
      await future;
    } finally {
      _seedingInFlight = null;
    }
  }

  static Future<void> _ensureSeededInternal(Session session) async {
    final existingClubs = await Club.db.count(session);
    if (existingClubs > 0) {
      await _ensureDemoUsers(session);
      return;
    }

    final now = DateTime.now().toUtc();
    final todayBase = DateTime.utc(now.year, now.month, now.day);

    // 1. Seed Clubs (7 approved + 1 pending approval for Council Admin demo)
    final codeCraft = await Club.db.insertRow(
      session,
      Club(
        name: 'CodeCraft Society',
        slug: 'codecraft-society',
        category: 'Tech',
        tagline: 'Build, ship, and compete in weekly hack nights.',
        description:
            'Our flagship student developer collective running hands-on Flutter, Serverpod, AI, and open-source sprints every week. Open to first-years through seniors.',
        colorHex: '#4F46E5',
        iconName: 'code',
        memberCount: 184,
        approvalStatus: 'approved',
        isFeatured: true,
        leadEmail: 'lead@campus.edu',
        leadName: 'Priya Nair',
        whatsappUrl: 'https://chat.whatsapp.com/codecraft-campus-demo',
        instagramHandle: '@codecraft.campus',
        discordUrl: 'https://discord.gg/codecraft-campus',
        websiteUrl: 'https://codecraft.campus.edu',
        recruitmentStatus: 'open',
        recruitmentDeadline: todayBase.add(const Duration(days: 5, hours: 18)),
        recruitmentRoles:
            'Flutter Dev, Backend Lead, Design Systems, Event Ops',
        recruitmentUrl: 'https://forms.gle/codecraft-recruitment-demo',
        recruitmentNotes:
            'Submit a short GitHub link or one cool idea you want to build this semester. No prior hackathon win required!',
        createdAt: now.subtract(const Duration(days: 120)),
      ),
    );

    final cadence = await Club.db.insertRow(
      session,
      Club(
        name: 'Cadence Collective',
        slug: 'cadence-collective',
        category: 'Cultural',
        tagline: 'Live indie jams, open mics, and annual fest headliners.',
        description:
            'Vocalists, instrumentalists, sound engineers, and producers collaborating on acoustic nights, battle of the bands, and stage production.',
        colorHex: '#E11D48',
        iconName: 'music_note',
        memberCount: 126,
        approvalStatus: 'approved',
        isFeatured: true,
        leadEmail: 'cadence@campus.edu',
        leadName: 'Rohan Mehta',
        whatsappUrl: 'https://chat.whatsapp.com/cadence-campus-demo',
        instagramHandle: '@cadence.live',
        discordUrl: 'https://discord.gg/cadence-campus',
        websiteUrl: null,
        recruitmentStatus: 'auditions',
        recruitmentDeadline: todayBase.add(const Duration(days: 3, hours: 17)),
        recruitmentRoles: 'Vocals, Guitar, Drums, Audio Mixing',
        recruitmentUrl: 'https://forms.gle/cadence-auditions-demo',
        recruitmentNotes:
            'Prepare a 90-second track. Acoustic guitars and mics are provided at the Auditorium Blackbox.',
        createdAt: now.subtract(const Duration(days: 110)),
      ),
    );

    final pixelLab = await Club.db.insertRow(
      session,
      Club(
        name: 'PixelLab Design',
        slug: 'pixellab-design',
        category: 'Design',
        tagline: 'UI/UX critiques, motion graphics, and brand identity studio.',
        description:
            'Where designers, illustrators, and photographers craft posters, interfaces, and visual identities for major campus fests and student startups.',
        colorHex: '#7C3AED',
        iconName: 'palette',
        memberCount: 92,
        approvalStatus: 'approved',
        isFeatured: true,
        leadEmail: 'pixellab@campus.edu',
        leadName: 'Ananya Rao',
        whatsappUrl: 'https://chat.whatsapp.com/pixellab-campus-demo',
        instagramHandle: '@pixellab.studio',
        discordUrl: 'https://discord.gg/pixellab-campus',
        websiteUrl: 'https://pixellab.campus.edu',
        recruitmentStatus: 'open',
        recruitmentDeadline: todayBase.add(const Duration(days: 9, hours: 23)),
        recruitmentRoles:
            'Product UI, Motion/Video, Poster Design, Photography',
        recruitmentUrl: 'https://forms.gle/pixellab-apply-demo',
        recruitmentNotes:
            'Share 2–3 works (Figma, Canva, Behance, or phone shots). We value curiosity over polish.',
        createdAt: now.subtract(const Duration(days: 100)),
      ),
    );

    final roboForge = await Club.db.insertRow(
      session,
      Club(
        name: 'RoboForge Lab',
        slug: 'roboforge-lab',
        category: 'Tech',
        tagline: 'Autonomous rovers, drones, and PCB prototyping.',
        description:
            'Interdisciplinary hardware club competing in national robotics challenges with dedicated soldering, 3D printing, and ROS2 workshops.',
        colorHex: '#0284C7',
        iconName: 'precision_manufacturing',
        memberCount: 78,
        approvalStatus: 'approved',
        isFeatured: false,
        leadEmail: 'roboforge@campus.edu',
        leadName: 'Vikram Kulkarni',
        whatsappUrl: 'https://chat.whatsapp.com/roboforge-campus-demo',
        instagramHandle: '@roboforge.lab',
        discordUrl: 'https://discord.gg/roboforge-campus',
        websiteUrl: null,
        recruitmentStatus: 'interest_form',
        recruitmentDeadline: todayBase.add(const Duration(days: 14, hours: 18)),
        recruitmentRoles: 'Embedded C++, CAD/3D Print, ROS2, Electronics',
        recruitmentUrl: 'https://forms.gle/roboforge-interest-demo',
        recruitmentNotes:
            'Drop your interest form to join our beginner soldering bootcamp before team trials.',
        createdAt: now.subtract(const Duration(days: 95)),
      ),
    );

    final foundersGuild = await Club.db.insertRow(
      session,
      Club(
        name: 'Founders Guild',
        slug: 'founders-guild',
        category: 'Entrepreneurship',
        tagline: 'Student startups, pitch nights, and founder firesides.',
        description:
            'Connect with builders, learn zero-to-one validation, pitch to alumni mentors, and compete for micro-grants each semester.',
        colorHex: '#D97706',
        iconName: 'rocket_launch',
        memberCount: 114,
        approvalStatus: 'approved',
        isFeatured: false,
        leadEmail: 'founders@campus.edu',
        leadName: 'Kabir Jain',
        whatsappUrl: 'https://chat.whatsapp.com/founders-campus-demo',
        instagramHandle: '@founders.guild',
        discordUrl: null,
        websiteUrl: 'https://founders.campus.edu',
        recruitmentStatus: 'closed',
        recruitmentDeadline: todayBase.subtract(const Duration(days: 4)),
        recruitmentRoles: 'Cohorts reopen next semester',
        recruitmentUrl: null,
        recruitmentNotes:
            'Core recruitment is closed, but all Pitch Nights and fireside chats remain open to every student.',
        createdAt: now.subtract(const Duration(days: 88)),
      ),
    );

    final quillClub = await Club.db.insertRow(
      session,
      Club(
        name: 'Quill & Mic Literary',
        slug: 'quill-and-mic',
        category: 'Literary',
        tagline: 'Parliamentary debates, slam poetry, and campus zine.',
        description:
            'Home to speakers, writers, and debaters hosting weekly extempore circles, inter-college MUN prep, and poetry evenings.',
        colorHex: '#059669',
        iconName: 'menu_book',
        memberCount: 67,
        approvalStatus: 'approved',
        isFeatured: false,
        leadEmail: 'quill@campus.edu',
        leadName: 'Sneha Joshi',
        whatsappUrl: 'https://chat.whatsapp.com/quill-campus-demo',
        instagramHandle: '@quillandmic',
        discordUrl: null,
        websiteUrl: null,
        recruitmentStatus: 'auditions',
        recruitmentDeadline: todayBase.add(const Duration(days: 2, hours: 20)),
        recruitmentRoles:
            'Debaters, Editorial Writers, Spoken Word, MUN Chairs',
        recruitmentUrl: 'https://forms.gle/quill-auditions-demo',
        recruitmentNotes: 'Walk-in 2-minute impromptu round at Seminar Hall B.',
        createdAt: now.subtract(const Duration(days: 80)),
      ),
    );

    final strideClub = await Club.db.insertRow(
      session,
      Club(
        name: 'Stride Athletics',
        slug: 'stride-athletics',
        category: 'Sports',
        tagline: 'Sunrise runs, 5v5 football, badminton ladders & treks.',
        description:
            'Inclusive fitness and competitive intramural sports community organizing weekly social runs, inter-hostel tournaments, and weekend hikes.',
        colorHex: '#EA580C',
        iconName: 'directions_run',
        memberCount: 205,
        approvalStatus: 'approved',
        isFeatured: false,
        leadEmail: 'stride@campus.edu',
        leadName: 'Dev Patel',
        whatsappUrl: 'https://chat.whatsapp.com/stride-campus-demo',
        instagramHandle: '@stride.campus',
        discordUrl: null,
        websiteUrl: null,
        recruitmentStatus: 'open',
        recruitmentDeadline: todayBase.add(const Duration(days: 12, hours: 10)),
        recruitmentRoles: 'Event Coordinators, Trail Leads, Social Media',
        recruitmentUrl: 'https://forms.gle/stride-demo',
        recruitmentNotes:
            'Everyone is welcome to weekly runs — no tryout needed!',
        createdAt: now.subtract(const Duration(days: 70)),
      ),
    );

    // Pending approval club (great for Council Admin demo!)
    await Club.db.insertRow(
      session,
      Club(
        name: 'GreenRoots Sustainability',
        slug: 'greenroots-sustainability',
        category: 'Social',
        tagline: 'Campus composting, e-waste drives, and eco-innovation.',
        description:
            'A student-led sustainability initiative proposing zero-waste campus fests, solar charger stations, and weekend community tree drives.',
        colorHex: '#16A34A',
        iconName: 'eco',
        memberCount: 29,
        approvalStatus: 'pending',
        isFeatured: false,
        leadEmail: 'greenroots@campus.edu',
        leadName: 'Nisha Verma',
        whatsappUrl: 'https://chat.whatsapp.com/greenroots-demo',
        instagramHandle: '@greenroots.campus',
        discordUrl: null,
        websiteUrl: null,
        recruitmentStatus: 'interest_form',
        recruitmentDeadline: todayBase.add(const Duration(days: 21)),
        recruitmentRoles: 'Founding Core Team, Campus Survey Leads',
        recruitmentUrl: 'https://forms.gle/greenroots-demo',
        recruitmentNotes:
            'Awaiting Clubs Council approval to unlock venue booking.',
        createdAt: now.subtract(const Duration(days: 1)),
      ),
    );

    // 2. Seed Demo Users
    final users = await _ensureDemoUsers(
      session,
      defaultManagedClubId: codeCraft.id,
    );
    final student = users.$1;
    final lead = users.$2;
    final admin = users.$3;

    // 3. Seed Events
    final event1 = await CampusEvent.db.insertRow(
      session,
      CampusEvent(
        clubId: codeCraft.id!,
        clubName: codeCraft.name,
        title: 'Flutter + Serverpod Lightning Jam',
        description:
            'Build and deploy a live full-stack web app in 3 hours with mentors from CodeCraft. Pizza, stickers, and Serverpod Cloud credits included!',
        category: 'Tech',
        venue: 'Innovation Lab 204',
        startTime: todayBase.add(const Duration(hours: 17)),
        endTime: todayBase.add(const Duration(hours: 20)),
        capacity: 120,
        rsvpCount: 64,
        checkInCount: 18,
        checkInCode: 'CODE26',
        accentHex: '#4F46E5',
        registrationUrl: 'https://forms.gle/flutter-jam-demo',
        createdByUserId: lead.id!,
        isFeatured: true,
        createdAt: now.subtract(const Duration(days: 3)),
      ),
    );

    final event2 = await CampusEvent.db.insertRow(
      session,
      CampusEvent(
        clubId: cadence.id!,
        clubName: cadence.name,
        title: 'Sunset Acoustic Open Mic',
        description:
            'Bring your guitar, voice, or poetry to the amphitheatre steps. Unplugged sets, fairy lights, and hot chai for everyone.',
        category: 'Cultural',
        venue: 'Central Amphitheatre',
        startTime: todayBase.add(const Duration(days: 1, hours: 18)),
        endTime: todayBase.add(const Duration(days: 1, hours: 21)),
        capacity: 250,
        rsvpCount: 138,
        checkInCount: 0,
        checkInCode: 'JAM101',
        accentHex: '#E11D48',
        registrationUrl: null,
        createdByUserId: admin.id!,
        isFeatured: true,
        createdAt: now.subtract(const Duration(days: 5)),
      ),
    );

    final event3 = await CampusEvent.db.insertRow(
      session,
      CampusEvent(
        clubId: pixelLab.id!,
        clubName: pixelLab.name,
        title: 'Design Systems & Figma Sprint',
        description:
            'Hands-on teardown of how great campus apps feel effortless. Leave with a reusable component kit for your hackathon team.',
        category: 'Design',
        venue: 'Studio 108, Media Block',
        startTime: todayBase.add(const Duration(days: 2, hours: 15)),
        endTime: todayBase.add(const Duration(days: 2, hours: 17, minutes: 30)),
        capacity: 60,
        rsvpCount: 47,
        checkInCount: 0,
        checkInCode: 'FIGMA9',
        accentHex: '#7C3AED',
        registrationUrl: null,
        createdByUserId: admin.id!,
        isFeatured: false,
        createdAt: now.subtract(const Duration(days: 4)),
      ),
    );

    final event4 = await CampusEvent.db.insertRow(
      session,
      CampusEvent(
        clubId: roboForge.id!,
        clubName: roboForge.name,
        title: 'ESP32 & Soldering Bootcamp',
        description:
            'Zero experience needed. Learn to read schematics, solder headers cleanly, and blink your first Wi-Fi-connected sensor node.',
        category: 'Tech',
        venue: 'MakerSpace Bay 2',
        startTime: todayBase.add(const Duration(days: 3, hours: 14)),
        endTime: todayBase.add(const Duration(days: 3, hours: 17)),
        capacity: 45,
        rsvpCount: 39,
        checkInCount: 0,
        checkInCode: 'BOTS42',
        accentHex: '#0284C7',
        registrationUrl: null,
        createdByUserId: admin.id!,
        isFeatured: false,
        createdAt: now.subtract(const Duration(days: 6)),
      ),
    );

    await CampusEvent.db.insertRow(
      session,
      CampusEvent(
        clubId: foundersGuild.id!,
        clubName: foundersGuild.name,
        title: '3-Minute Demo Pitch Night',
        description:
            'Eight student teams pitch real products to alumni founders. Audience voting decides the ₹25,000 prototype micro-grant winner.',
        category: 'Entrepreneurship',
        venue: 'Main Auditorium',
        startTime: todayBase.add(
          const Duration(days: 4, hours: 18, minutes: 30),
        ),
        endTime: todayBase.add(const Duration(days: 4, hours: 21)),
        capacity: 300,
        rsvpCount: 162,
        checkInCount: 0,
        checkInCode: 'PITCH8',
        accentHex: '#D97706',
        registrationUrl: 'https://forms.gle/pitch-night-demo',
        createdByUserId: admin.id!,
        isFeatured: true,
        createdAt: now.subtract(const Duration(days: 2)),
      ),
    );

    await CampusEvent.db.insertRow(
      session,
      CampusEvent(
        clubId: quillClub.id!,
        clubName: quillClub.name,
        title: 'Crossfire Inter-Branch Debate',
        description:
            'British Parliamentary exhibition round: "Should universities replace attendance rules with open project portfolios?"',
        category: 'Literary',
        venue: 'Seminar Hall B',
        startTime: todayBase.add(const Duration(days: 5, hours: 16)),
        endTime: todayBase.add(const Duration(days: 5, hours: 18)),
        capacity: 90,
        rsvpCount: 51,
        checkInCount: 0,
        checkInCode: 'QUILL7',
        accentHex: '#059669',
        registrationUrl: null,
        createdByUserId: admin.id!,
        isFeatured: false,
        createdAt: now.subtract(const Duration(days: 1)),
      ),
    );

    await CampusEvent.db.insertRow(
      session,
      CampusEvent(
        clubId: strideClub.id!,
        clubName: strideClub.name,
        title: 'Sunrise 5K & Campus Coffee Run',
        description:
            'Easy conversational pace from Main Gate to the lake loop. First-timers and walkers welcome!',
        category: 'Sports',
        venue: 'Main Gate Arch',
        startTime: todayBase.add(
          const Duration(days: 6, hours: 6, minutes: 30),
        ),
        endTime: todayBase.add(const Duration(days: 6, hours: 8)),
        capacity: 150,
        rsvpCount: 83,
        checkInCount: 0,
        checkInCode: 'RUN05K',
        accentHex: '#EA580C',
        registrationUrl: null,
        createdByUserId: admin.id!,
        isFeatured: false,
        createdAt: now.subtract(const Duration(days: 2)),
      ),
    );

    await CampusEvent.db.insertRow(
      session,
      CampusEvent(
        clubId: codeCraft.id!,
        clubName: codeCraft.name,
        title: 'Open Source First PR Workshop',
        description:
            'Go from zero git commits to your first merged pull request. Bring a laptop and pick a curated starter issue.',
        category: 'Tech',
        venue: 'CS Seminar Room 102',
        startTime: todayBase.add(const Duration(days: 10, hours: 17)),
        endTime: todayBase.add(const Duration(days: 10, hours: 19)),
        capacity: 80,
        rsvpCount: 41,
        checkInCount: 0,
        checkInCode: 'GITPR1',
        accentHex: '#4F46E5',
        registrationUrl: null,
        createdByUserId: lead.id!,
        isFeatured: false,
        createdAt: now.subtract(const Duration(days: 1)),
      ),
    );

    // 4. Seed sample RSVP, bookmark & attendance for demo student
    await EventRsvp.db.insertRow(
      session,
      EventRsvp(
        eventId: event1.id!,
        userId: student.id!,
        userName: student.name,
        userEmail: student.email,
        createdAt: now.subtract(const Duration(hours: 6)),
      ),
    );
    await EventRsvp.db.insertRow(
      session,
      EventRsvp(
        eventId: event2.id!,
        userId: student.id!,
        userName: student.name,
        userEmail: student.email,
        createdAt: now.subtract(const Duration(hours: 4)),
      ),
    );
    await EventRsvp.db.insertRow(
      session,
      EventRsvp(
        eventId: event3.id!,
        userId: student.id!,
        userName: student.name,
        userEmail: student.email,
        createdAt: now.subtract(const Duration(hours: 2)),
      ),
    );
    await EventRsvp.db.insertRow(
      session,
      EventRsvp(
        eventId: event4.id!,
        userId: student.id!,
        userName: student.name,
        userEmail: student.email,
        createdAt: now.subtract(const Duration(hours: 1)),
      ),
    );

    await ClubBookmark.db.insertRow(
      session,
      ClubBookmark(
        clubId: codeCraft.id!,
        userId: student.id!,
        createdAt: now.subtract(const Duration(days: 2)),
      ),
    );
    await ClubBookmark.db.insertRow(
      session,
      ClubBookmark(
        clubId: pixelLab.id!,
        userId: student.id!,
        createdAt: now.subtract(const Duration(days: 1)),
      ),
    );

    await EventRsvp.db.insertRow(
      session,
      EventRsvp(
        eventId: event1.id!,
        userId: lead.id!,
        userName: lead.name,
        userEmail: lead.email,
        createdAt: now.subtract(const Duration(hours: 5)),
      ),
    );
    await EventAttendance.db.insertRow(
      session,
      EventAttendance(
        eventId: event1.id!,
        userId: student.id!,
        userName: student.name,
        userEmail: student.email,
        checkedInAt: now.subtract(const Duration(minutes: 25)),
      ),
    );
    await EventAttendance.db.insertRow(
      session,
      EventAttendance(
        eventId: event1.id!,
        userId: lead.id!,
        userName: lead.name,
        userEmail: lead.email,
        checkedInAt: now.subtract(const Duration(minutes: 40)),
      ),
    );

    // 5. Seed Club Handoff Space for CodeCraft (Senior-to-Junior Continuity!)
    await HandoffItem.db.insertRow(
      session,
      HandoffItem(
        clubId: codeCraft.id!,
        itemType: 'roster',
        title: '2026–27 Core Team Roster',
        content:
            'President: Priya Nair (lead@campus.edu)\nVP Tech: Siddharth Rao (Flutter/Serverpod)\nDesign Lead: Mehek Gupta\nEvents & Sponsors: Arjun Singh\nFreshers Rep: Tanvi Deshmukh',
        externalUrl:
            'https://docs.google.com/spreadsheets/d/codecraft-roster-demo',
        authorName: 'Priya Nair',
        isCompleted: false,
        academicYear: '2026-27',
        updatedAt: now.subtract(const Duration(days: 2)),
        createdAt: now.subtract(const Duration(days: 14)),
      ),
    );
    await HandoffItem.db.insertRow(
      session,
      HandoffItem(
        clubId: codeCraft.id!,
        itemType: 'report',
        title: 'Autumn Hackathon 2026 — Post-Mortem',
        content:
            '142 participants, 31 shipped demos. Key lesson: lock Wi-Fi backup hotspots 48h prior and keep judging rubric to 4 clear criteria. Total budget spent: ₹38,400 / ₹42,000.',
        externalUrl:
            'https://docs.google.com/document/d/autumn-hack-report-demo',
        authorName: 'Priya Nair',
        isCompleted: true,
        academicYear: '2026-27',
        updatedAt: now.subtract(const Duration(days: 10)),
        createdAt: now.subtract(const Duration(days: 30)),
      ),
    );
    await HandoffItem.db.insertRow(
      session,
      HandoffItem(
        clubId: codeCraft.id!,
        itemType: 'doc',
        title: 'Sponsor Pitch Deck & Venue Template',
        content:
            'Approved PDF deck, faculty permission email template, and projector checklist for Innovation Lab 204 bookings.',
        externalUrl:
            'https://drive.google.com/drive/folders/codecraft-handoff-demo',
        authorName: 'Siddharth Rao',
        isCompleted: false,
        academicYear: '2026-27',
        updatedAt: now.subtract(const Duration(days: 5)),
        createdAt: now.subtract(const Duration(days: 20)),
      ),
    );
    await HandoffItem.db.insertRow(
      session,
      HandoffItem(
        clubId: codeCraft.id!,
        itemType: 'checklist',
        title: 'Transfer GitHub Org & Serverpod Cloud Ownership',
        content:
            'Promote incoming VP Tech to Owner before final-year convocation. Rotate deploy tokens immediately after transfer.',
        externalUrl: null,
        authorName: 'Priya Nair',
        isCompleted: false,
        academicYear: '2026-27',
        updatedAt: now.subtract(const Duration(days: 1)),
        createdAt: now.subtract(const Duration(days: 7)),
      ),
    );
    await HandoffItem.db.insertRow(
      session,
      HandoffItem(
        clubId: codeCraft.id!,
        itemType: 'handover_note',
        title: 'Best Contacts for Auditorium & AV Support',
        content:
            'Book Lab 204 at least 10 days ahead via the Student Council sheet. Always test HDMI adapter on the left podium port 30 mins before doors open.',
        externalUrl: null,
        authorName: 'Priya Nair',
        isCompleted: false,
        academicYear: '2026-27',
        updatedAt: now.subtract(const Duration(days: 3)),
        createdAt: now.subtract(const Duration(days: 12)),
      ),
    );
  }

  static Future<(CampusUser, CampusUser, CampusUser)> _ensureDemoUsers(
    Session session, {
    int? defaultManagedClubId,
  }) async {
    final managedId =
        defaultManagedClubId ??
        (await Club.db.findFirstRow(
          session,
          where: (t) => t.slug.equals('codecraft-society'),
        ))?.id;

    final student = await _ensureUser(
      session,
      name: 'Aarav Sharma',
      email: 'student@campus.edu',
      role: 'student',
      department: 'Computer Science',
      graduationYear: 2028,
      managedClubId: null,
    );
    final lead = await _ensureUser(
      session,
      name: 'Priya Nair',
      email: 'lead@campus.edu',
      role: 'club_lead',
      department: 'Computer Science',
      graduationYear: 2027,
      managedClubId: managedId,
    );
    final admin = await _ensureUser(
      session,
      name: 'Prof. Meera Verma',
      email: 'admin@campus.edu',
      role: 'admin',
      department: 'Clubs Council',
      graduationYear: 2027,
      managedClubId: null,
    );
    return (student, lead, admin);
  }

  static Future<CampusUser> _ensureUser(
    Session session, {
    required String name,
    required String email,
    required String role,
    required String department,
    required int graduationYear,
    required int? managedClubId,
  }) async {
    final existing = await CampusUser.db.findFirstRow(
      session,
      where: (t) => t.email.equals(email),
    );
    if (existing != null) return existing;

    final salt = AuthHelper.generateToken(12);
    final hash = AuthHelper.hashPassword(demoPassword, salt);
    return CampusUser.db.insertRow(
      session,
      CampusUser(
        name: name,
        email: email,
        passwordHash: hash,
        passwordSalt: salt,
        role: role,
        department: department,
        graduationYear: graduationYear,
        managedClubId: managedClubId,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }
}
