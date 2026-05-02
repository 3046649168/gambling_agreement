import 'dart:io';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:path_provider/path_provider.dart' as pp;
import 'bet_controller.dart';
import 'database.dart';
import 'theme.dart';
import 'profile_controller.dart';

import 'profile_page.dart';
import 'miao_dialog.dart';

void main() {
  Get.put(BetController());
  Get.put(ProfileController());
  runApp(const MyApp());
}

class CuteStyle {
  static const bgColor = AppColors.gameBackground;
  static const cardColor = AppColors.gameCardBackground;
  static const primaryColor = AppColors.primaryColor;
  static const accentColor = Color(0xFFB2E2F2);
  static const greenColor = Color(0xFFC1E1C1);
  static const textColor = AppColors.textColor;

  static BoxDecoration stickerDecoration = BoxDecoration(
    color: cardColor,
    borderRadius: BorderRadius.circular(20),
    border: Border.all(color: AppColors.gameCardBorder, width: 1),
    boxShadow: const [
      BoxShadow(
        color: AppColors.gameCardShadow,
        blurRadius: 10,
        offset: Offset(4, 4),
      ),
    ],
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const HomePage(),
    );
  }
}

void _showCreateSheet(BuildContext context) {
  final titleCtrl = TextEditingController();
  final rewardCtrl = TextEditingController();
  final punishCtrl = TextEditingController();

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.gameBackground,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (ctx) => SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          24,
          20,
          24,
          MediaQuery.of(ctx).viewInsets.bottom + 32,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              '📔 新的赌约',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: CuteStyle.textColor,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              '写下你的赌约',
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),
            const SizedBox(height: 20),
            _StickyNote(
              label: '🎯 我想打赌...',
              ctrl: titleCtrl,
              color: CuteStyle.accentColor,
              delay: 0,
            ),
            const SizedBox(height: 12),
            _StickyNote(
              label: '🎁 赢了奖励自己...',
              ctrl: rewardCtrl,
              color: AppColors.primaryColor,
              delay: 0,
            ),
            const SizedBox(height: 12),
            _StickyNote(
              label: '❌ 输了就认罚...',
              ctrl: punishCtrl,
              color: CuteStyle.greenColor,
              delay: 0,
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () {
                  if (titleCtrl.text.trim().isEmpty) {
                    Get.snackbar(
                      '提示',
                      '赌约内容不能为空哦 📝',
                      backgroundColor: Colors.white,
                      colorText: CuteStyle.textColor,
                    );
                    return;
                  }
                  Get.find<BetController>().addBet(
                    titleCtrl.text.trim(),
                    rewardCtrl.text.trim().isEmpty
                        ? '自由奖励'
                        : rewardCtrl.text.trim(),
                    punishCtrl.text.trim().isEmpty
                        ? '自定惩罚'
                        : punishCtrl.text.trim(),
                  );
                  Navigator.pop(ctx);
                },
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(26),
                  ),
                ),
                child: const Text(
                  '盖章生效',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ));
}

void _showEditSheet(BuildContext context, Bet bet) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.gameBackground,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (ctx) => _BetEditSheet(bet: bet),
  );
}

// ===== 首页 =====
class HomePage extends GetView<BetController> {
  const HomePage({super.key});

  void _showFilterDialog(BuildContext context) {
    final startCtrl = TextEditingController(text: controller.currentStartDate != null
        ? '${controller.currentStartDate!.year}/${controller.currentStartDate!.month.toString().padLeft(2, '0')}/${controller.currentStartDate!.day.toString().padLeft(2, '0')}'
        : '');
    final endCtrl = TextEditingController(text: controller.currentEndDate != null
        ? '${controller.currentEndDate!.year}/${controller.currentEndDate!.month.toString().padLeft(2, '0')}/${controller.currentEndDate!.day.toString().padLeft(2, '0')}'
        : '');
    final searchCtrl = TextEditingController(text: controller.currentSearchQuery ?? '');
    int? selectedStatus = controller.currentStatus; // null=all

    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 20),
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.topCenter,
          children: [
            Container(
              margin: const EdgeInsets.only(top: 28),
              constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.88),
              decoration: BoxDecoration(
                color: MiaoDialog.bgColor,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: MiaoDialog.borderColor, width: 2),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 48, 20, 0),
                    child: StatefulBuilder(
                      builder: (context, setDialogState) => Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // 搜索框
                          SizedBox(
                            height: 44,
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: const Color(0xFF6D3B1E).withOpacity(0.3), width: 1),
                              ),
                              child: TextField(
                                controller: searchCtrl,
                                decoration: InputDecoration(
                                  hintText: '搜索赌约内容...',
                                  hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                                  prefixIcon: const Icon(Icons.search, color: Color(0xFF6D3B1E), size: 20),
                                  border: InputBorder.none,
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                                ),
                                style: const TextStyle(color: Color(0xFF5D4037), fontSize: 14),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            '状态筛选',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF5D4037),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              _StatusFilterChip(
                                label: '全部',
                                selected: selectedStatus == null,
                                color: const Color(0xFF6D3B1E),
                                onTap: () => setDialogState(() => selectedStatus = null),
                              ),
                              const SizedBox(width: 8),
                              _StatusFilterChip(
                                label: '进行中',
                                selected: selectedStatus == 0,
                                color: const Color(0xFF2E7D32),
                                onTap: () => setDialogState(() => selectedStatus = 0),
                              ),
                              const SizedBox(width: 8),
                              _StatusFilterChip(
                                label: '赢了',
                                selected: selectedStatus == 1,
                                color: const Color(0xFFFF8F00),
                                onTap: () => setDialogState(() => selectedStatus = 1),
                              ),
                              const SizedBox(width: 8),
                              _StatusFilterChip(
                                label: '输了',
                                selected: selectedStatus == 2,
                                color: const Color(0xFFC62828),
                                onTap: () => setDialogState(() => selectedStatus = 2),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            '时间范围',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF5D4037),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () async {
                                    final date = await showDatePicker(
                                      context: context,
                                      initialDate: DateTime.now(),
                                      firstDate: DateTime(2020),
                                      lastDate: DateTime(2030),
                                      builder: (context, child) {
                                        return Theme(
                                          data: ThemeData.light().copyWith(
                                            colorScheme: const ColorScheme.light(
                                              primary: Color(0xFFFFB74D),
                                            ),
                                          ),
                                          child: child!,
                                        );
                                      },
                                    );
                                    if (date != null) {
                                      setDialogState(() {
                                        startCtrl.text = '${date.year}/${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')}';
                                      });
                                    }
                                  },
                                  child: Container(
                                    height: 44,
                                    padding: const EdgeInsets.symmetric(horizontal: 12),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(color: const Color(0xFF6D3B1E).withOpacity(0.3)),
                                    ),
                                    child: Row(
                                      children: [
                                        const Icon(Icons.calendar_today_outlined, size: 18, color: Color(0xFF6D3B1E)),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            startCtrl.text.isEmpty ? '开始日期' : startCtrl.text,
                                            style: TextStyle(
                                              color: startCtrl.text.isEmpty ? Colors.grey : const Color(0xFF5D4037),
                                              fontSize: 14,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                child: Text('至', style: TextStyle(color: Color(0xFF6D3B1E), fontSize: 14)),
                              ),
                              Expanded(
                                child: GestureDetector(
                                  onTap: () async {
                                    final date = await showDatePicker(
                                      context: context,
                                      initialDate: DateTime.now(),
                                      firstDate: DateTime(2020),
                                      lastDate: DateTime(2030),
                                      builder: (context, child) {
                                        return Theme(
                                          data: ThemeData.light().copyWith(
                                            colorScheme: const ColorScheme.light(
                                              primary: Color(0xFFFFB74D),
                                            ),
                                          ),
                                          child: child!,
                                        );
                                      },
                                    );
                                    if (date != null) {
                                      setDialogState(() {
                                        endCtrl.text = '${date.year}/${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')}';
                                      });
                                    }
                                  },
                                  child: Container(
                                    height: 44,
                                    padding: const EdgeInsets.symmetric(horizontal: 12),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(color: const Color(0xFF6D3B1E).withOpacity(0.3)),
                                    ),
                                    child: Row(
                                      children: [
                                        const Icon(Icons.calendar_today_outlined, size: 18, color: Color(0xFF6D3B1E)),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            endCtrl.text.isEmpty ? '结束日期' : endCtrl.text,
                                            style: TextStyle(
                                              color: endCtrl.text.isEmpty ? Colors.grey : const Color(0xFF5D4037),
                                              fontSize: 14,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  // 底部按钮行
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                    child: Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 48,
                            child: OutlinedButton(
                              onPressed: () {
                                controller.clearFilter();
                                Navigator.pop(ctx);
                              },
                              style: OutlinedButton.styleFrom(
                                foregroundColor: const Color(0xFF5D4037),
                                side: const BorderSide(color: Color(0xFF6D3B1E), width: 2),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              child: const Text('清除筛选', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: SizedBox(
                            height: 48,
                            child: ElevatedButton(
                              onPressed: () {
                                final search = searchCtrl.text.trim();
                                final start = startCtrl.text;
                                final end = endCtrl.text;
                                if (start.isNotEmpty || end.isNotEmpty || search.isNotEmpty || selectedStatus != null) {
                                  controller.applyFilter(
                                    startDate: start.isEmpty ? null : start,
                                    endDate: end.isEmpty ? null : end,
                                    searchQuery: search.isEmpty ? null : search,
                                    status: selectedStatus,
                                  );
                                } else {
                                  controller.clearFilter();
                                }
                                Navigator.pop(ctx);
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFFFAB76),
                                foregroundColor: const Color(0xFF5D4037),
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                  side: const BorderSide(color: Color(0xFF6D3B1E), width: 2),
                                ),
                              ),
                              child: const Text('应用筛选', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // 顶部图标
            Positioned(
              top: 0,
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: MiaoDialog.bgColor,
                  shape: BoxShape.circle,
                  border: Border.all(color: MiaoDialog.borderColor, width: 2),
                ),
                child: const Icon(Icons.filter_alt_outlined, color: Color(0xFF5D4037), size: 28),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.settings, color: Colors.black),
          onPressed: () => _showFilterDialog(context),
        ),
        title: const Text('与己赌约'),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: () => Get.to(() => const ProfilePage()),
              child: const _AvatarIcon(),
            ),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.betList.isEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Text('📄', style: TextStyle(fontSize: 64)),
                SizedBox(height: 16),
                Text(
                  '还没有赌约...\n点击右下角创建赌约！',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Color(0xFF888888), fontSize: 16),
                ),
              ],
            ),
          ).animate().fade(duration: 500.ms).scale();
        }
        return ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
          itemCount: controller.betList.length,
          itemBuilder: (context, index) {
            final bet = controller.betList[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
              ),
              child: _BetCard(bet: bet, index: index),
            );
          },
        );
      }),
      floatingActionButton:
          FloatingActionButton(
                backgroundColor: Colors.white,
                onPressed: () => _showCreateSheet(context),
                child: const Icon(Icons.edit, color: Colors.black),
              )
              .animate(onPlay: (c) => c.repeat())
              .shimmer(delay: const Duration(seconds: 3), duration: 1200.ms),
    );
  }
}

// ===== 赌约卡片 =====
class _BetCard extends StatelessWidget {
  final Bet bet;
  final int index;
  const _BetCard({required this.bet, required this.index});

  Color get _winColor => const Color(0xFFFF8F00);
  Color get _loseColor => const Color(0xFFC62828);
  Color get _activeColor => const Color(0xFF2E7D32);

  Color get _statusColor {
    if (bet.status == 0) return _activeColor;
    if (bet.status == 1) return _winColor;
    return _loseColor;
  }

  String get _statusLabel {
    if (bet.status == 0) return '进行中';
    return bet.status == 1 ? '赢了' : '输了';
  }

  String _formatDate(DateTime dt) =>
      '${dt.year}/${dt.month.toString().padLeft(2, '0')}/${dt.day.toString().padLeft(2, '0')}  ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';

  void _showSettleDialog(BuildContext context, Bet bet) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.gameBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) => _SettleSheet(bet: bet),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> settledSection = [];
    final bool hasNote =
        bet.resultNote != null && bet.resultNote!.trim().isNotEmpty;
    if (hasNote || bet.resultImagePath != null || bet.resultAudioPath != null) {
      settledSection = <Widget>[
        const SizedBox(height: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (hasNote)
              Text(
                bet.resultNote!,
                style: const TextStyle(
                  fontStyle: FontStyle.italic,
                  color: Color(0xFF666666),
                  fontSize: 13,
                ),
              ),
            if (bet.resultImagePath != null) ...[
              const SizedBox(height: 10),
              GestureDetector(
                onTap: () => showDialog(
                  context: context,
                  builder: (_) => Dialog(
                    backgroundColor: Colors.transparent,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Center(
                          child: SizedBox(
                            width: MediaQuery.of(context).size.width * 0.9,
                            height: MediaQuery.of(context).size.height * 0.7,
                            child: FittedBox(
                              fit: BoxFit.contain,
                              clipBehavior: Clip.none,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.file(
                                  File(bet.resultImagePath!),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          top: 8,
                          right: 8,
                          child: GestureDetector(
                            onTap: () => Navigator.of(context).pop(),
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: Colors.black54,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Icon(
                                Icons.close,
                                color: Colors.white,
                                size: 20,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 200),
                    child: Image.file(
                      File(bet.resultImagePath!),
                      width: double.infinity,
                      fit: BoxFit.scaleDown,
                    ),
                  ),
                ),
              ),
            ],
            if (bet.resultAudioPath != null) ...[
              const SizedBox(height: 8),
              _AudioPlayer(audioPath: bet.resultAudioPath!),
            ],
          ],
        ),
      ];
    }

    return InkWell(
          onTap: () => _showEditSheet(context, bet),
          borderRadius: BorderRadius.circular(16),
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: _statusColor.withAlpha(31),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        const Text(
                          '赌约内容：',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF888888),
                          ),
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: _statusColor.withAlpha(26),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            _statusLabel,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: _statusColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      bet.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1A1A1A),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: _InfoChip(
                            icon: '🎁',
                            label: '赢',
                            text: bet.rewardText,
                            color: _winColor,
                            highlighted: bet.status == 1,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _InfoChip(
                            icon: '❌',
                            label: '输',
                            text: bet.punishmentText,
                            color: _loseColor,
                            highlighted: bet.status == 2,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Text(
                          '🗓️ ${_formatDate(bet.createdAt)}',
                          style: const TextStyle(
                            color: Color(0xFFAAAAAA),
                            fontSize: 11,
                          ),
                        ),
                        const Spacer(),
                        if (bet.status == 0)
                          GestureDetector(
                            onTap: () => _showSettleDialog(context, bet),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: _statusColor,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: const Text(
                                '去结算 →',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                    if (bet.status != 0) ...settledSection,
                  ],
                ),
              ),
            ),
          ),
        )
        .animate()
        .slideX(
          begin: -0.06,
          duration: 350.ms,
          delay: Duration(milliseconds: index * 60),
        )
        .fadeIn();
  }
}

// ===== 信息小卡片 =====
class _InfoChip extends StatelessWidget {
  final String icon;
  final String label;
  final String text;
  final Color color;
  final bool highlighted;
  const _InfoChip({
    required this.icon,
    required this.label,
    required this.text,
    required this.color,
    this.highlighted = true,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveColor = highlighted ? color : const Color(0xFFCCCCCC);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: effectiveColor.withAlpha(highlighted ? 20 : 8),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: effectiveColor.withAlpha(highlighted ? 51 : 25),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(icon, style: const TextStyle(fontSize: 11)),
              const SizedBox(width: 3),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: effectiveColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            text,
            style: TextStyle(
              fontSize: 12,
              color: highlighted
                  ? const Color(0xFF444444)
                  : const Color(0xFFAAAAAA),
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

// ===== 结算弹窗 =====
class _SettleSheet extends StatefulWidget {
  final Bet bet;
  const _SettleSheet({required this.bet});
  @override
  State<_SettleSheet> createState() => _SettleSheetState();
}

class _SettleSheetState extends State<_SettleSheet> {
  final noteCtrl = TextEditingController();
  String? imagePath;
  String? audioPath;
  int selectedStatus = 1;
  final recorder = FlutterSoundRecorder();
  final player = FlutterSoundPlayer();
  bool isRecording = false;
  bool isPlaying = false;
  int recordSeconds = 0;
  Timer? recordTimer;

  @override
  void dispose() {
    recordTimer?.cancel();
    recorder.closeRecorder();
    player.closePlayer();
    super.dispose();
  }

  Future<void> _startRecording() async {
    final status = await Permission.microphone.request();
    if (!status.isGranted) {
      Get.snackbar(
        '权限不足',
        '请授予麦克风权限',
        backgroundColor: Colors.white,
        colorText: AppColors.textColor,
      );
      return;
    }
    await recorder.openRecorder();
    final dir = await pp.getApplicationDocumentsDirectory();
    final path =
        '${dir.path}/note_${DateTime.now().millisecondsSinceEpoch}.aac';
    await recorder.startRecorder(toFile: path, codec: Codec.aacADTS);
    setState(() {
      isRecording = true;
      audioPath = path;
      recordSeconds = 0;
    });
    recordTimer = Timer.periodic(const Duration(seconds: 1), (t) async {
      if (!mounted) {
        t.cancel();
        return;
      }
      setState(() => recordSeconds++);
      if (recordSeconds >= 60) {
        t.cancel();
        await recorder.stopRecorder();
        await recorder.closeRecorder();
        if (mounted)
          setState(() {
            isRecording = false;
            recordSeconds = 0;
          });
      }
    });
  }

  Future<void> _stopRecording() async {
    recordTimer?.cancel();
    await recorder.stopRecorder();
    await recorder.closeRecorder();
    setState(() {
      isRecording = false;
      recordSeconds = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          24,
          24,
          24,
          MediaQuery.of(context).viewInsets.bottom + 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              '📋 结算时刻',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: CuteStyle.textColor,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: _ChoiceChip(
                    label: '赢了',
                    selected: selectedStatus == 1,
                    color: const Color(0xFFFF8F00),
                    onTap: () => setState(() => selectedStatus = 1),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _ChoiceChip(
                    label: '输了',
                    selected: selectedStatus == 2,
                    color: const Color(0xFFC62828),
                    onTap: () => setState(() => selectedStatus = 2),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFD7A87A), width: 1.5),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.fromLTRB(14, 13, 0, 0),
                    child: Text('✏️', style: TextStyle(fontSize: 18)),
                  ),
                  Expanded(
                    child: TextField(
                      controller: noteCtrl,
                      decoration: const InputDecoration(
                        hintText: '写点什么...',
                        hintStyle: TextStyle(
                          color: AppColors.grayTextColor,
                          fontSize: 15,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: 10,
                        ),
                      ),
                      style: const TextStyle(
                        color: AppColors.textColor,
                        fontSize: 15,
                      ),
                      maxLines: 4,
                      minLines: 1,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      final img = await ImagePicker().pickImage(
                        source: ImageSource.gallery,
                      );
                      if (img != null) {
                        final dir = await pp.getApplicationDocumentsDirectory();
                        final folder = Directory('${dir.path}/bet_images');
                        if (!await folder.exists())
                          await folder.create(recursive: true);
                        final saved = await File(img.path).copy(
                          '${folder.path}/${DateTime.now().millisecondsSinceEpoch}.jpg',
                        );
                        setState(() => imagePath = saved.path);
                      }
                    },
                    icon: const Icon(Icons.photo_outlined, size: 18),
                    label: Text(
                      imagePath != null ? '已选照片 ✅' : '添加照片',
                      style: const TextStyle(fontSize: 13),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFFD7A87A)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: isRecording ? _stopRecording : _startRecording,
                    icon: Icon(
                      isRecording
                          ? Icons.stop_circle_outlined
                          : Icons.mic_outlined,
                      size: 18,
                      color: isRecording ? Colors.red : null,
                    ),
                    label: Text(
                      isRecording
                          ? '停止 ${60 - recordSeconds}s'
                          : (audioPath != null ? '重新录' : '添加语音'),
                      style: const TextStyle(fontSize: 13),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(
                        color: isRecording
                            ? Colors.red
                            : const Color(0xFFD7A87A),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                  ),
                ),
              ],
            ),
            if (audioPath != null && !isRecording) ...[
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: () async {
                  if (isPlaying) {
                    await player.stopPlayer();
                    await player.closePlayer();
                    setState(() => isPlaying = false);
                  } else {
                    await player.openPlayer();
                    await player.startPlayer(
                      fromURI: audioPath,
                      codec: Codec.aacADTS,
                      whenFinished: () async {
                        await player.closePlayer();
                        if (mounted) setState(() => isPlaying = false);
                      },
                    );
                    setState(() => isPlaying = true);
                  }
                },
                icon: Icon(isPlaying ? Icons.stop : Icons.play_arrow, size: 18),
                label: Text(
                  isPlaying ? '停止播放' : '预览语音',
                  style: const TextStyle(fontSize: 13),
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFFD7A87A)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(
                    vertical: 8,
                    horizontal: 16,
                  ),
                ),
              ),
            ],
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () {
                  Get.find<BetController>().settleBet(
                    widget.bet.id,
                    selectedStatus,
                    noteCtrl.text,
                    imagePath,
                    audioPath: audioPath,
                  );
                  Navigator.pop(context);
                },
                child: const Text(
                  '盖章生效',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ===== 状态筛选标签 =====
class _StatusFilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final Color color;
  final VoidCallback onTap;
  const _StatusFilterChip({
    required this.label,
    required this.selected,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: 200.ms,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: selected ? color.withOpacity(0.15) : Colors.white,
          border: Border.all(
            color: selected ? color : Colors.grey[300]!,
            width: selected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.bold : FontWeight.normal,
            color: selected ? color : Colors.grey,
          ),
        ),
      ),
    );
  }
}

// ===== 选择按钮 =====
class _ChoiceChip extends StatelessWidget {
  final String label;
  final bool selected;
  final Color color;
  final VoidCallback onTap;
  const _ChoiceChip({
    required this.label,
    required this.selected,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: 200.ms,
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: selected ? color.withOpacity(0.15) : Colors.white,
          border: Border.all(
            color: selected ? color : Colors.grey[300]!,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: selected ? color : Colors.grey,
            ),
          ),
        ),
      ),
    );
  }
}

// ===== 修改结果弹窗 =====
// ===== 统一编辑弹窗（进行中/已结算通用） =====
class _BetEditSheet extends StatefulWidget {
  final Bet bet;
  const _BetEditSheet({required this.bet});
  @override
  State<_BetEditSheet> createState() => _BetEditSheetState();
}

class _BetEditSheetState extends State<_BetEditSheet> {
  late final TextEditingController _titleCtrl;
  late final TextEditingController _rewardCtrl;
  late final TextEditingController _punishCtrl;
  late final TextEditingController _noteCtrl;
  String? _imagePath;
  String? _audioPath;
  late int _selectedStatus;
  final _recorder = FlutterSoundRecorder();
  final _player = FlutterSoundPlayer();
  bool _isRecording = false;
  bool _isPlaying = false;
  int _recordSeconds = 0;
  Timer? _recordTimer;

  bool get _isSettled => widget.bet.status != 0;

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.bet.title);
    _rewardCtrl = TextEditingController(text: widget.bet.rewardText);
    _punishCtrl = TextEditingController(text: widget.bet.punishmentText);
    _noteCtrl = TextEditingController(text: widget.bet.resultNote ?? '');
    _imagePath = widget.bet.resultImagePath;
    _audioPath = widget.bet.resultAudioPath;
    _selectedStatus = widget.bet.status;
  }

  @override
  void dispose() {
    _recordTimer?.cancel();
    _recorder.closeRecorder();
    _player.closePlayer();
    super.dispose();
  }

  Future<void> _startRecording() async {
    final status = await Permission.microphone.request();
    if (!status.isGranted) {
      Get.snackbar('权限不足', '请授予麦克风权限', backgroundColor: Colors.white, colorText: AppColors.textColor);
      return;
    }
    await _recorder.openRecorder();
    final dir = await pp.getApplicationDocumentsDirectory();
    final path = '${dir.path}/note_${DateTime.now().millisecondsSinceEpoch}.aac';
    await _recorder.startRecorder(toFile: path, codec: Codec.aacADTS);
    setState(() { _isRecording = true; _audioPath = path; _recordSeconds = 0; });
    _recordTimer = Timer.periodic(const Duration(seconds: 1), (t) async {
      if (!mounted) { t.cancel(); return; }
      setState(() => _recordSeconds++);
      if (_recordSeconds >= 60) {
        t.cancel();
        await _recorder.stopRecorder();
        await _recorder.closeRecorder();
        if (mounted) setState(() { _isRecording = false; _recordSeconds = 0; });
      }
    });
  }

  Future<void> _stopRecording() async {
    _recordTimer?.cancel();
    await _recorder.stopRecorder();
    await _recorder.closeRecorder();
    setState(() { _isRecording = false; _recordSeconds = 0; });
  }

  void _save() {
    if (_titleCtrl.text.trim().isEmpty) {
      Get.snackbar('提示', '赌约内容不能为空哦 📝', backgroundColor: Colors.white, colorText: CuteStyle.textColor);
      return;
    }
    final reward = _rewardCtrl.text.trim().isEmpty ? '自由奖励' : _rewardCtrl.text.trim();
    final punish = _punishCtrl.text.trim().isEmpty ? '自定惩罚' : _punishCtrl.text.trim();
    if (_isSettled) {
      Get.find<BetController>().updateBetFull(
        widget.bet.id,
        _titleCtrl.text.trim(),
        reward,
        punish,
        _selectedStatus,
        _noteCtrl.text,
        _imagePath,
        audioPath: _audioPath,
      );
    } else {
      Get.find<BetController>().updateBet(widget.bet.id, _titleCtrl.text.trim(), reward, punish);
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.fromLTRB(24, 24, 24, MediaQuery.of(context).viewInsets.bottom + 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(2))),
            const SizedBox(height: 20),
            Text(
              _isSettled ? '✏️ 修改赌约' : '✏️ 修改赌约',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: CuteStyle.textColor),
            ),
            const SizedBox(height: 20),

            // 赌约内容（进行中 & 已结算都显示）
            _StickyNote(label: '🎯 我想打赌...', ctrl: _titleCtrl, color: CuteStyle.accentColor, delay: 0),
            const SizedBox(height: 12),
            _StickyNote(label: '🎁 赢了奖励自己...', ctrl: _rewardCtrl, color: AppColors.primaryColor, delay: 0),
            const SizedBox(height: 12),
            _StickyNote(label: '❌ 输了就认罚...', ctrl: _punishCtrl, color: CuteStyle.greenColor, delay: 0),

            // 已结算才有输赢/备注/照片/语音
            if (_isSettled) ...[
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: _ChoiceChip(
                      label: '赢了',
                      selected: _selectedStatus == 1,
                      color: const Color(0xFFFF8F00),
                      onTap: () => setState(() => _selectedStatus = 1),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _ChoiceChip(
                      label: '输了',
                      selected: _selectedStatus == 2,
                      color: const Color(0xFFC62828),
                      onTap: () => setState(() => _selectedStatus = 2),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFD7A87A), width: 1.5),
                  boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))],
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(padding: EdgeInsets.fromLTRB(14, 13, 0, 0), child: Text('✏️', style: TextStyle(fontSize: 18))),
                    Expanded(
                      child: TextField(
                        controller: _noteCtrl,
                        decoration: const InputDecoration(
                          hintText: '写点什么...',
                          hintStyle: TextStyle(color: AppColors.grayTextColor, fontSize: 15),
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                        ),
                        style: const TextStyle(color: AppColors.textColor, fontSize: 15),
                        maxLines: 4,
                        minLines: 1,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        final img = await ImagePicker().pickImage(source: ImageSource.gallery);
                        if (img != null) {
                          final dir = await pp.getApplicationDocumentsDirectory();
                          final folder = Directory('${dir.path}/bet_images');
                          if (!await folder.exists()) await folder.create(recursive: true);
                          final saved = await File(img.path).copy('${folder.path}/${DateTime.now().millisecondsSinceEpoch}.jpg');
                          setState(() => _imagePath = saved.path);
                        }
                      },
                      icon: const Icon(Icons.photo_outlined, size: 18),
                      label: Text(_imagePath != null ? '已选照片 ✅' : '添加照片', style: const TextStyle(fontSize: 13)),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Color(0xFFD7A87A)),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _isRecording ? _stopRecording : _startRecording,
                      icon: Icon(_isRecording ? Icons.stop_circle_outlined : Icons.mic_outlined, size: 18, color: _isRecording ? Colors.red : null),
                      label: Text(
                        _isRecording ? '停止 ${60 - _recordSeconds}s' : (_audioPath != null ? '重新录' : '添加语音'),
                        style: const TextStyle(fontSize: 13),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: _isRecording ? Colors.red : const Color(0xFFD7A87A)),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                      ),
                    ),
                  ),
                ],
              ),
              if (_audioPath != null && !_isRecording) ...[
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: () async {
                    if (_isPlaying) {
                      await _player.stopPlayer();
                      await _player.closePlayer();
                      setState(() => _isPlaying = false);
                    } else {
                      await _player.openPlayer();
                      await _player.startPlayer(
                        fromURI: _audioPath,
                        codec: Codec.aacADTS,
                        whenFinished: () async {
                          await _player.stopPlayer();
                          if (mounted) setState(() { _isPlaying = false; });
                        },
                      );
                      setState(() => _isPlaying = true);
                    }
                  },
                  icon: Icon(_isPlaying ? Icons.stop : Icons.play_arrow, size: 18),
                  label: Text(_isPlaying ? '停止播放' : '预览语音', style: const TextStyle(fontSize: 13)),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFFD7A87A)),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  ),
                ),
              ],
            ],

            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  flex: 1,
                  child: OutlinedButton(
                    onPressed: () {
                      Get.dialog(
                        MiaoDialog(
                          icon: Icons.warning_amber_rounded,
                          iconSize: 32,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text(
                                '确认删除',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF5D4037),
                                ),
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                '确定要删除这条赌约吗？删除后无法恢复。',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Color(0xFF5D4037),
                                ),
                              ),
                            ],
                          ),
                          buttonText: '删除',
                          onPressed: () {
                            Get.find<BetController>().deleteBet(widget.bet.id);
                            Get.back();
                            Navigator.pop(context);
                          },
                          cancelText: '取消',
                        ),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.red),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text('删除', style: TextStyle(color: Colors.red)),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 1,
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.grey),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text('取消', style: TextStyle(color: Colors.grey)),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 2,
                  child: ElevatedButton(
                    onPressed: _save,
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text('保存', style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ===== 创建页 =====
class CreatePage extends StatelessWidget {
  CreatePage({super.key});
  final titleCtrl = TextEditingController();
  final rewardCtrl = TextEditingController();
  final punishCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: AppColors.primaryTextColor),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 40),
        child: Column(
          children: [
            const Text(
              '📔 新的赌约',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: CuteStyle.textColor,
              ),
            ).animate().slideY(begin: -0.2).fadeIn(),
            const SizedBox(height: 8),
            const Text(
              '写下你的赌约',
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ).animate().fadeIn(delay: 100.ms),
            const SizedBox(height: 32),
            _StickyNote(
              label: '🎯 我想打赌...',
              ctrl: titleCtrl,
              color: CuteStyle.accentColor,
              delay: 0,
            ),
            const SizedBox(height: 16),
            _StickyNote(
              label: '🎁 赢了奖励自己...',
              ctrl: rewardCtrl,
              color: AppColors.primaryColor,
              delay: 100,
            ),
            const SizedBox(height: 16),
            _StickyNote(
              label: '❌ 输了就认罚...',
              ctrl: punishCtrl,
              color: CuteStyle.greenColor,
              delay: 200,
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 58,
              child: ElevatedButton(
                onPressed: () {
                  if (titleCtrl.text.trim().isEmpty) {
                    Get.snackbar(
                      '提示',
                      '赌约内容不能为空哦 📝',
                      backgroundColor: Colors.white,
                      colorText: CuteStyle.textColor,
                    );
                    return;
                  }
                  Get.find<BetController>().addBet(
                    titleCtrl.text.trim(),
                    rewardCtrl.text.trim().isEmpty
                        ? '自由奖励'
                        : rewardCtrl.text.trim(),
                    punishCtrl.text.trim().isEmpty
                        ? '自定惩罚'
                        : punishCtrl.text.trim(),
                  );
                  Get.back();
                },
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text(
                  '盖章生效',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ).animate().scale(
              delay: 300.ms,
              duration: 400.ms,
              curve: Curves.elasticOut,
            ),
          ],
        ),
      ),
    );
  }
}

// ===== 语音播放器 =====
class _AudioPlayer extends StatefulWidget {
  final String audioPath;
  const _AudioPlayer({required this.audioPath});
  @override
  State<_AudioPlayer> createState() => _AudioPlayerState();
}

class _AudioPlayerState extends State<_AudioPlayer> {
  final _player = FlutterSoundPlayer();
  StreamSubscription? _sub;
  bool _playing = false;
  Duration _totalDuration = const Duration(seconds: 0);
  Duration _currentPosition = const Duration(seconds: 0);

  @override
  void initState() {
    super.initState();
    _loadDuration();
  }

  void _loadDuration() {
    try {
      _totalDuration = _getAacDuration(widget.audioPath);
    } catch (_) {}
  }

  Duration _getAacDuration(String path) {
    final file = File(path);
    final bytes = file.readAsBytesSync();
    if (bytes.length < 8) return Duration.zero;

    int frameCount = 0;
    int i = 0;
    while (i < bytes.length - 3) {
      if ((bytes[i] == 0xFF) && (bytes[i + 1] & 0xF0) == 0xF0) {
        final frameLength =
            (((bytes[i + 3] & 0x03) << 11) |
                (bytes[i + 4] << 3) |
                ((bytes[i + 5] >> 5) & 0x07)) &
            0x07FF;
        if (frameLength > 0 && frameLength < bytes.length - i) {
          frameCount++;
          i += frameLength;
          continue;
        }
      }
      i++;
    }

    const samplingRates = [
      96000,
      88200,
      64000,
      48000,
      44100,
      32000,
      24000,
      22050,
      16000,
      12000,
      11025,
      8000,
      7350,
    ];
    int samplingRate = 44100;
    for (int j = 0; j < bytes.length - 1 && j < 100; j++) {
      if ((bytes[j] == 0xFF) && (bytes[j + 1] & 0xF0) == 0xF0) {
        final idx = (bytes[j + 2] >> 2) & 0x0F;
        if (idx < samplingRates.length) samplingRate = samplingRates[idx];
        break;
      }
    }

    if (frameCount > 0) {
      return Duration(
        milliseconds: (frameCount * 1024 * 1000 / samplingRate).round(),
      );
    }
    return Duration(
      seconds: (bytes.length * 8 / 128000).round().clamp(1, 99999),
    );
  }

  @override
  void dispose() {
    _sub?.cancel();
    _player.closePlayer();
    super.dispose();
  }

  Future<void> _toggle() async {
    if (_playing) {
      await _player.stopPlayer();
      _sub?.cancel();
      if (mounted)
        setState(() {
          _playing = false;
          _currentPosition = Duration.zero;
        });
    } else {
      await _player.openPlayer();
      await _player.setSubscriptionDuration(const Duration(milliseconds: 100));

      await _player.startPlayer(
        fromURI: widget.audioPath,
        codec: Codec.aacADTS,
        whenFinished: () async {
          await _player.stopPlayer();
          _sub?.cancel();
          if (mounted)
            setState(() {
              _playing = false;
              _currentPosition = Duration.zero;
            });
        },
      );
      _sub = _player.onProgress!.listen((pos) {
        if (mounted) {
          setState(() {
            _currentPosition = pos.position;
            if (_totalDuration == Duration.zero &&
                pos.duration.inMilliseconds > 0) {
              _totalDuration = pos.duration;
            }
          });
        }
      });
      if (mounted) setState(() => _playing = true);
    }
  }

  String get _durationText {
    if (_playing) {
      return '${_currentPosition.inSeconds}s';
    }
    final d = _totalDuration.inSeconds > 0
        ? _totalDuration
        : const Duration(seconds: 0);
    return '${d.inSeconds}s';
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggle,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            _playing ? Icons.stop_rounded : Icons.play_arrow_rounded,
            color: const Color.fromARGB(255, 117, 86, 69),
            size: 18,
          ),
          const SizedBox(width: 4),
          Text(
            _durationText,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Color(0xFF6B3E26),
            ),
          ),
        ],
      ),
    );
  }
}

// ===== 输入框 =====
class _StickyNote extends StatelessWidget {
  final String label;
  final TextEditingController ctrl;
  final Color color;
  final int delay;
  const _StickyNote({
    required this.label,
    required this.ctrl,
    required this.color,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.primaryColor.withOpacity(0.4),
          width: 1.5,
        ),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: TextField(
        controller: ctrl,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(
            color: AppColors.textColor,
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
          floatingLabelStyle: TextStyle(
            color: AppColors.primaryColor,
            fontWeight: FontWeight.bold,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.zero,
        ),
        style: const TextStyle(color: AppColors.textColor, fontSize: 15),
        maxLines: 2,
        minLines: 1,
      ),
    );
  }
}

// ===== 头像图标（AppBar用）=====
class _AvatarIcon extends StatelessWidget {
  const _AvatarIcon();

  @override
  Widget build(BuildContext context) {
    final profileCtrl = Get.find<ProfileController>();
    return Obx(
      () => CircleAvatar(
        radius: 18,
        backgroundColor: AppColors.homeBackground,
        backgroundImage: profileCtrl.avatarPath.value != null
            ? FileImage(File(profileCtrl.avatarPath.value!))
            : null,
        child: profileCtrl.avatarPath.value == null
            ? const Icon(Icons.person, size: 20, color: Colors.black)
            : null,
      ),
    );
  }
}
