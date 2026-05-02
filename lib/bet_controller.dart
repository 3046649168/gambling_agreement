import 'package:get/get.dart';
import 'database.dart';
import 'package:drift/drift.dart' as drift;

class BetController extends GetxController {
  final _db = AppDatabase();
  final betList = <Bet>[].obs;

  DateTime? _filterStartDate;
  DateTime? _filterEndDate;
  String? _filterSearchQuery;
  int? _filterStatus; // null=all, 0=进行中, 1=赢了, 2=输了

  // 暴露当前筛选状态，供 UI 读取
  String? get currentSearchQuery => _filterSearchQuery;
  DateTime? get currentStartDate => _filterStartDate;
  DateTime? get currentEndDate => _filterEndDate;
  int? get currentStatus => _filterStatus;

  bool get hasActiveFilter =>
      _filterStartDate != null ||
      _filterEndDate != null ||
      (_filterSearchQuery != null && _filterSearchQuery!.isNotEmpty) ||
      _filterStatus != null;

  @override
  void onInit() {
    super.onInit();
    loadBets();
  }

  Future<void> loadBets() async {
    var bets = await _db.select(_db.bets).get();

    // Apply date filter if exists
    if (_filterStartDate != null) {
      bets = bets.where((t) => t.createdAt.isAfter(_filterStartDate!) ||
        t.createdAt.isAtSameMomentAs(_filterStartDate!)).toList();
    }
    if (_filterEndDate != null) {
      final endOfDay = DateTime(
        _filterEndDate!.year,
        _filterEndDate!.month,
        _filterEndDate!.day,
        23, 59, 59
      );
      bets = bets.where((t) => t.createdAt.isBefore(endOfDay) ||
        t.createdAt.isAtSameMomentAs(endOfDay)).toList();
    }

    // Apply search filter if exists
    if (_filterSearchQuery != null && _filterSearchQuery!.isNotEmpty) {
      final searchLower = _filterSearchQuery!.toLowerCase();
      bets = bets.where((bet) => bet.title.toLowerCase().contains(searchLower)).toList();
    }

    // Apply status filter if exists
    if (_filterStatus != null) {
      bets = bets.where((bet) => bet.status == _filterStatus).toList();
    }

    betList.assignAll(bets.reversed.toList());
  }

  void applyFilter({String? startDate, String? endDate, String? searchQuery, int? status}) {
    _filterStartDate = startDate != null ? _parseDate(startDate) : null;
    _filterEndDate = endDate != null ? _parseDate(endDate) : null;
    _filterSearchQuery = searchQuery;
    _filterStatus = status;
    loadBets();
  }

  DateTime? _parseDate(String dateStr) {
    try {
      final parts = dateStr.split('/');
      if (parts.length == 3) {
        return DateTime(
          int.parse(parts[0]),
          int.parse(parts[1]),
          int.parse(parts[2]),
        );
      }
    } catch (e) {
      // ignore parsing errors
    }
    return null;
  }

  void clearFilter() {
    _filterStartDate = null;
    _filterEndDate = null;
    _filterSearchQuery = null;
    _filterStatus = null;
    loadBets();
  }

  Future<void> addBet(String title, String reward, String punishment) async {
    await _db.into(_db.bets).insert(BetsCompanion(
      title: drift.Value(title),
      rewardText: drift.Value(reward),
      punishmentText: drift.Value(punishment),
    ));
    await loadBets();
  }

  Future<void> deleteBet(int id) async {
    await (_db.delete(_db.bets)..where((t) => t.id.equals(id))).go();
    await loadBets();
  }

  Future<void> deleteAllBets() async {
    await _db.delete(_db.bets).go();
    await loadBets();
  }

  Future<void> settleBet(int id, int status, String note, String? imagePath, {String? audioPath}) async {
    await (_db.update(_db.bets)..where((t) => t.id.equals(id))).write(BetsCompanion(
      status: drift.Value(status),
      resultNote: drift.Value(note),
      resultImagePath: drift.Value(imagePath),
      resultAudioPath: drift.Value(audioPath),
    ));
    await loadBets();
  }

  Future<void> updateBet(int id, String title, String reward, String punishment) async {
    await (_db.update(_db.bets)..where((t) => t.id.equals(id))).write(BetsCompanion(
      title: drift.Value(title),
      rewardText: drift.Value(reward),
      punishmentText: drift.Value(punishment),
    ));
    await loadBets();
  }

  Future<void> updateBetFull(
    int id,
    String title,
    String reward,
    String punishment,
    int? status,
    String? note,
    String? imagePath, {
    String? audioPath,
  }) async {
    await (_db.update(_db.bets)..where((t) => t.id.equals(id))).write(BetsCompanion(
      title: drift.Value(title),
      rewardText: drift.Value(reward),
      punishmentText: drift.Value(punishment),
      status: status != null ? drift.Value(status) : const drift.Value.absent(),
      resultNote: note != null ? drift.Value(note) : const drift.Value.absent(),
      resultImagePath: imagePath != null ? drift.Value(imagePath) : const drift.Value.absent(),
      resultAudioPath: audioPath != null ? drift.Value(audioPath) : const drift.Value.absent(),
    ));
    await loadBets();
  }
}
