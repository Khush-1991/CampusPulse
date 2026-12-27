import 'package:flutter/foundation.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

import '../client.dart';

/// Central reactive controller wired directly to Serverpod backend endpoints.
class AppController extends ChangeNotifier {
  String? _token;
  UserProfile? _user;
  bool _isDarkMode = false;
  int _tabIndex = 0;

  bool _isLoading = true;
  bool _isAuthBusy = false;
  String? _error;

  CampusStats? _stats;
  List<Club> _clubs = [];
  List<Club> _allClubsAdmin = [];
  List<EventDetail> _events = [];
  Set<int> _bookmarkedClubIds = {};
  List<EventDetail> _myRsvps = [];
  List<CampusEvent> _myAttendance = [];

  String _eventTimeframe = 'all';
  String _eventCategory = 'All';
  String _clubCategory = 'All';
  String _clubSearch = '';
  String _recruitmentFilter = 'all';
  String? _pendingCheckInCode;

  // Getters
  String? get token => _token;
  UserProfile? get user => _user;
  bool get isSignedIn => _user != null && _token != null;
  bool get isAdmin => _user?.role == 'admin';
  bool get isClubLead => _user?.role == 'club_lead' || isAdmin;
  bool get isDarkMode => _isDarkMode;
  int get tabIndex => _tabIndex;
  bool get isLoading => _isLoading;
  bool get isAuthBusy => _isAuthBusy;
  String? get error => _error;
  CampusStats? get stats => _stats;
  List<Club> get clubs => _clubs;
  List<Club> get allClubsAdmin => _allClubsAdmin;
  List<EventDetail> get events => _events;
  Set<int> get bookmarkedClubIds => _bookmarkedClubIds;
  List<EventDetail> get myRsvps => _myRsvps;
  List<CampusEvent> get myAttendance => _myAttendance;
  String get eventTimeframe => _eventTimeframe;
  String get eventCategory => _eventCategory;
  String get clubCategory => _clubCategory;
  String get clubSearch => _clubSearch;
  String get recruitmentFilter => _recruitmentFilter;
  String? get pendingCheckInCode => _pendingCheckInCode;

  bool canManageClub(int clubId) {
    if (!isSignedIn) return false;
    if (isAdmin) return true;
    return _user!.role == 'club_lead' && _user!.managedClubId == clubId;
  }

  void setTab(int index) {
    _tabIndex = index;
    notifyListeners();
  }

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  void consumeCheckInCode(String code) {
    _pendingCheckInCode = code.trim().toUpperCase();
    _tabIndex = 3; // Check-in tab
    notifyListeners();
  }

  void clearPendingCheckInCode() {
    _pendingCheckInCode = null;
  }

  String formatError(Object err) {
    if (err is ApiException) return err.message;
    final msg = err.toString();
    if (msg.contains('statusCode: 500') ||
        msg.contains('Internal server error')) {
      return 'Server is temporarily busy. Please tap Retry in a moment.';
    }
    if (msg.contains('XMLHttpRequest') || msg.contains('Failed to fetch')) {
      return 'Could not reach the CampusPulse server. Please check that it is running.';
    }
    return msg
        .replaceFirst(RegExp(r'^minified:[A-Za-z0-9_]+:\s*'), '')
        .replaceFirst('Exception: ', '');
  }

  Future<void> initialize() async {
    final deepCode = Uri.base.queryParameters['checkin'];
    if (deepCode != null && deepCode.trim().isNotEmpty) {
      _pendingCheckInCode = deepCode.trim().toUpperCase();
      _tabIndex = 3;
    }
    await refreshAll();
  }

  Future<void> refreshAll() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      final results = await Future.wait([
        client.event.stats(),
        client.club.list(
          category: _clubCategory,
          search: _clubSearch,
          recruitmentStatus: _recruitmentFilter,
          includePending: false,
        ),
        client.event.list(
          token: _token,
          category: _eventCategory,
          timeframe: _eventTimeframe,
        ),
        if (isAdmin) client.club.list(includePending: true),
      ]);

      _stats = results[0] as CampusStats;
      _clubs = results[1] as List<Club>;
      _events = results[2] as List<EventDetail>;
      if (isAdmin) {
        _allClubsAdmin = results[3] as List<Club>;
      } else {
        _allClubsAdmin = _clubs;
      }

      if (isSignedIn) {
        await _refreshUserCollections();
      } else {
        _bookmarkedClubIds = {};
        _myRsvps = [];
        _myAttendance = [];
      }
    } catch (e) {
      _error = formatError(e);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _refreshUserCollections() async {
    final t = _token;
    if (t == null) return;
    final results = await Future.wait([
      client.club.myBookmarkIds(t),
      client.event.myRsvps(t),
      client.event.myAttendance(t),
    ]);
    _bookmarkedClubIds = (results[0] as List<int>).toSet();
    _myRsvps = results[1] as List<EventDetail>;
    _myAttendance = results[2] as List<CampusEvent>;
  }

  Future<void> refreshEvents({String? timeframe, String? category}) async {
    if (timeframe != null) _eventTimeframe = timeframe;
    if (category != null) _eventCategory = category;
    notifyListeners();
    try {
      _events = await client.event.list(
        token: _token,
        category: _eventCategory,
        timeframe: _eventTimeframe,
      );
      _error = null;
    } catch (e) {
      _error = formatError(e);
    }
    notifyListeners();
  }

  Future<void> refreshClubs({
    String? category,
    String? search,
    String? recruitmentStatus,
  }) async {
    if (category != null) _clubCategory = category;
    if (search != null) _clubSearch = search;
    if (recruitmentStatus != null) _recruitmentFilter = recruitmentStatus;
    notifyListeners();
    try {
      _clubs = await client.club.list(
        category: _clubCategory,
        search: _clubSearch,
        recruitmentStatus: _recruitmentFilter,
        includePending: false,
      );
      if (isAdmin) {
        _allClubsAdmin = await client.club.list(includePending: true);
      }
      _error = null;
    } catch (e) {
      _error = formatError(e);
    }
    notifyListeners();
  }

  Future<String?> demoSignIn(String role) async {
    _isAuthBusy = true;
    notifyListeners();
    try {
      final res = await client.auth.demoLogin(role);
      _token = res.token;
      _user = res.user;
      await refreshAll();
      return null;
    } catch (e) {
      return formatError(e);
    } finally {
      _isAuthBusy = false;
      notifyListeners();
    }
  }

  Future<String?> login(String email, String password) async {
    _isAuthBusy = true;
    notifyListeners();
    try {
      final res = await client.auth.login(email, password);
      _token = res.token;
      _user = res.user;
      await refreshAll();
      return null;
    } catch (e) {
      return formatError(e);
    } finally {
      _isAuthBusy = false;
      notifyListeners();
    }
  }

  Future<String?> register({
    required String name,
    required String email,
    required String password,
    required String department,
    required int graduationYear,
  }) async {
    _isAuthBusy = true;
    notifyListeners();
    try {
      final res = await client.auth.register(
        name,
        email,
        password,
        department,
        graduationYear,
      );
      _token = res.token;
      _user = res.user;
      await refreshAll();
      return null;
    } catch (e) {
      return formatError(e);
    } finally {
      _isAuthBusy = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    final t = _token;
    _token = null;
    _user = null;
    _bookmarkedClubIds = {};
    _myRsvps = [];
    _myAttendance = [];
    notifyListeners();
    if (t != null) {
      try {
        await client.auth.logout(t);
      } catch (_) {}
    }
    await refreshAll();
  }

  Future<EventDetail> toggleRsvp(int eventId) async {
    final t = _token;
    if (t == null) {
      throw ApiException(message: 'Please sign in to RSVP.');
    }
    final detail = await client.event.toggleRsvp(t, eventId);
    await refreshAll();
    return detail;
  }

  Future<bool> toggleBookmark(int clubId) async {
    final t = _token;
    if (t == null) {
      throw ApiException(message: 'Please sign in to bookmark clubs.');
    }
    final isBookmarked = await client.club.toggleBookmark(t, clubId);
    if (isBookmarked) {
      _bookmarkedClubIds.add(clubId);
    } else {
      _bookmarkedClubIds.remove(clubId);
    }
    notifyListeners();
    return isBookmarked;
  }

  Future<CheckInResult> checkInWithCode(String code) async {
    final t = _token;
    if (t == null) {
      throw ApiException(message: 'Please sign in to check in.');
    }
    final result = await client.event.checkIn(t, code);
    await refreshAll();
    return result;
  }
}
