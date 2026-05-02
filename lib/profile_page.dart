import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:file_picker/file_picker.dart';
import 'package:share_plus/share_plus.dart' show Share, XFile;
import 'bet_controller.dart';
import 'theme.dart';
import 'profile_controller.dart';
import 'miao_dialog.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});
  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String _name = '点我可修改';
  String _bio = '无论干啥都不能亏待自己OvO';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    setState(() {
      _name = p.getString('profile_name') ?? '点我可修改';
      _bio = p.getString('profile_bio') ?? '无论干啥都不能亏待自己OvO';
    });
  }

  Future<void> _save() async {
    final p = await SharedPreferences.getInstance();
    await p.setString('profile_name', _name);
    await p.setString('profile_bio', _bio);
  }

  void _editField(String title, String current, Function(String) onSave) {
    final ctrl = TextEditingController(text: current);
    showDialog(
      context: context,
      builder: (ctx) => MiaoDialog(
        icon: Icons.edit,
        iconSize: 24,
        scrollable: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF5D4037),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: const Color(0xFF6D3B1E).withOpacity(0.2),
                ),
              ),
              child: TextField(
                controller: ctrl,
                autofocus: true,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.all(12),
                ),
                style: const TextStyle(color: Color(0xFF5D4037), fontSize: 15),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text(
                    '取消',
                    style: TextStyle(color: Color(0xFF8D6E63), fontSize: 16),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {
                    onSave(ctrl.text.trim());
                    Navigator.pop(ctx);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF8B4513),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                  ),
                  child: const Text(
                    '保存',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _export() async {
    final ctrl = Get.find<BetController>();
    final data = ctrl.betList
        .map(
          (b) => {
            'title': b.title,
            'reward': b.rewardText,
            'punishment': b.punishmentText,
            'status': b.status,
            'note': b.resultNote ?? '',
            'createdAt': b.createdAt.toIso8601String(),
          },
        )
        .toList();
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/bets_export.json');
    await file.writeAsString(jsonEncode(data));
    await Share.shareXFiles([XFile(file.path)], text: '与己赌约 - 导出数据');
  }

  Future<void> _import() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['json'],
    );
    if (result == null || result.files.single.path == null) return;
    try {
      final content = await File(result.files.single.path!).readAsString();
      final list = jsonDecode(content) as List;
      final betCtrl = Get.find<BetController>();
      for (final item in list) {
        await betCtrl.addBet(item['title'], item['reward'], item['punishment']);
      }
      Get.snackbar(
        '导入成功',
        '共导入 ${list.length} 条赌约',
        backgroundColor: Colors.white,
        colorText: AppColors.textColor,
      );
    } catch (_) {
      Get.snackbar(
        '格式错误',
        '请选择正确的 JSON 文件',
        backgroundColor: Colors.white,
        colorText: AppColors.errorColor,
      );
    }
  }

  Future<void> _deleteAll() async {
    final ctrl = Get.find<BetController>();
    if (ctrl.betList.isEmpty) {
      Get.snackbar(
        '提示',
        '暂无赌约可删除',
        backgroundColor: Colors.white,
        colorText: AppColors.textColor,
      );
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => MiaoDialog(
        icon: Icons.warning_amber_rounded,
        iconSize: 32,
        buttonText: '确认删除',
        cancelText: '取消',
        onPressed: () => Navigator.pop(ctx, true),
        onCancel: () => Navigator.pop(ctx, false),
        child: Text(
          '确定要删除所有赌约吗？\n此操作不可恢复，共 ${ctrl.betList.length} 条。',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 15, height: 1.8),
        ),
      ),
    );

    if (confirmed == true) {
      await ctrl.deleteAllBets();
      Get.snackbar(
        '已清空',
        '所有赌约已删除',
        backgroundColor: Colors.white,
        colorText: AppColors.textColor,
      );
    }
  }

  void _showInfoDialog() {
    showDialog(
      context: context,
      builder: (ctx) => MiaoDialog(
        icon: Icons.pets,
        iconSize: 28,
        buttonText: '已阅',
        onPressed: () => Navigator.pop(ctx),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              '与己赌约',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF5D4037),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              '对自己许下的每一个承诺',
              style: TextStyle(fontSize: 13, color: Color(0xFF8D6E63)),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.7),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: const Color(0xFF6D3B1E).withOpacity(0.4),
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.person, size: 18, color: Color(0xFF5D4037)),
                      SizedBox(width: 6),
                      Text(
                        '作者信息',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF5D4037),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(
                        Icons.badge_outlined,
                        size: 16,
                        color: Color(0xFF8D6E63),
                      ),
                      SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '名字',
                            style: TextStyle(
                              fontSize: 11,
                              color: Color(0xFF8D6E63),
                            ),
                          ),
                          Text(
                            '小呆',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF5D4037),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(
                        Icons.video_camera_front_outlined,
                        size: 16,
                        color: Color(0xFF8D6E63),
                      ),
                      SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '抖音号',
                            style: TextStyle(
                              fontSize: 11,
                              color: Color(0xFF8D6E63),
                            ),
                          ),
                          Text(
                            'mmtx01',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF5D4037),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF3E0),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: const Color(0xFFB8864E).withOpacity(0.2),
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        color: Color(0xFF5D4037),
                        size: 18,
                      ),
                      SizedBox(width: 8),
                      Text(
                        '软件简介',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF5D4037),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Text(
                    '「与己赌约」是一款跟自己对赌的工具。\n设定赌约、约定奖惩，赢了奖励自己，输了也要完成自己的惩罚哦。\n\n软件完全离线，无广告，甚至无更新，不进行任何联网操作，大家可以放心使用！不过希望大家在使用的同时给作者点点关注，后续会出现更多作品。',
                    style: TextStyle(
                      fontSize: 13,
                      color: Color(0xFF8D6E63),
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static const _cardShadow = [
    BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 3)),
  ];

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.find<BetController>();
    final profileCtrl = Get.find<ProfileController>();
    final total = ctrl.betList.length;
    final wins = ctrl.betList.where((b) => b.status == 1).length;
    final losses = ctrl.betList.where((b) => b.status == 2).length;
    final active = ctrl.betList.where((b) => b.status == 0).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('个人中心'),
        centerTitle: true,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: _showInfoDialog,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ===== 个人资料卡片 =====
            Container(
              margin: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF8E1),
                borderRadius: BorderRadius.circular(15),
                boxShadow: _cardShadow,
              ),
              child: Column(
                children: [
                  // 背景图
                  GestureDetector(
                    onTap: () async {
                      await profileCtrl.pickBg();
                      setState(() {});
                    },
                    child: Obx(
                      () => Container(
                        height: 130,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(15),
                          ),
                          image: profileCtrl.bgPath.value != null
                              ? DecorationImage(
                                  image: FileImage(
                                    File(profileCtrl.bgPath.value!),
                                  ),
                                  fit: BoxFit.cover,
                                )
                              : null,
                        ),
                        child: profileCtrl.bgPath.value == null
                            ? const Center(
                                child: Text(
                                  '点击更换背景图 🖼️',
                                  style: TextStyle(
                                    color: AppColors.grayTextColor,
                                  ),
                                ),
                              )
                            : null,
                      ),
                    ),
                  ),
                  // 头像+名字+签名
                  Transform.translate(
                    offset: const Offset(0, -30),
                    child: Column(
                      children: [
                        GestureDetector(
                          onTap: () async {
                            await profileCtrl.pickAvatar();
                            setState(() {});
                          },
                          child: Obx(
                            () => CircleAvatar(
                              radius: 36,
                              backgroundColor: Colors.grey.shade200,
                              backgroundImage:
                                  profileCtrl.avatarPath.value != null
                                  ? FileImage(
                                      File(profileCtrl.avatarPath.value!),
                                    )
                                  : null,
                              child: profileCtrl.avatarPath.value == null
                                  ? const Icon(
                                      Icons.person,
                                      size: 36,
                                      color: AppColors.grayTextColor,
                                    )
                                  : null,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        GestureDetector(
                          onTap: () => _editField('修改名字', _name, (v) {
                            setState(() => _name = v);
                            _save();
                          }),
                          child: Text(
                            _name,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF5D4037),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        GestureDetector(
                          onTap: () => _editField('修改签名', _bio, (v) {
                            setState(() => _bio = v);
                            _save();
                          }),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            child: Text(
                              _bio,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Color(0xFF8D6E63),
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            // ===== 统计卡片 =====
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 10),
              padding: const EdgeInsets.symmetric(vertical: 20),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF8E1),
                borderRadius: BorderRadius.circular(15),
                boxShadow: _cardShadow,
              ),
              child: Row(
                children: [
                  _StatItem(value: total, label: '总赌约'),
                  _Divider(),
                  _StatItem(value: wins, label: '赢了'),
                  _Divider(),
                  _StatItem(value: losses, label: '输了'),
                  _Divider(),
                  _StatItem(value: active, label: '进行中'),
                ],
              ),
            ),
            const SizedBox(height: 10),
            // ===== 导入导出 =====
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                children: [
                  _ActionTile(
                    icon: Icons.upload_outlined,
                    label: '导出赌约',
                    sub: '保存为 JSON 文件 但不导出语音和图片',
                    color: AppColors.primaryColor,
                    onTap: _export,
                  ),
                  const SizedBox(height: 10),
                  _ActionTile(
                    icon: Icons.download_outlined,
                    label: '导入赌约',
                    sub: '从 JSON 文件内导入',
                    color: const Color(0xFF3D7A5E),
                    onTap: _import,
                  ),
                  const SizedBox(height: 10),
                  _ActionTile(
                    icon: Icons.delete_outline,
                    label: '删除所有赌约',
                    sub: '清空全部赌约记录',
                    color: AppColors.errorColor,
                    onTap: _deleteAll,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final int value;
  final String label;
  const _StatItem({required this.value, required this.label});
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            '$value',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xFF5D4037),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: Color(0xFF8D6E63)),
          ),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) =>
      Container(width: 1, height: 36, color: Colors.black12);
}

class _ActionTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String sub;
  final Color color;
  final VoidCallback onTap;
  const _ActionTile({
    required this.icon,
    required this.label,
    required this.sub,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF8E1),
          borderRadius: BorderRadius.circular(15),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF5D4037),
                  ),
                ),
                Text(
                  sub,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF8D6E63),
                  ),
                ),
              ],
            ),
            const Spacer(),
            const Icon(Icons.chevron_right, color: Color(0xFF8D6E63)),
          ],
        ),
      ),
    );
  }
}
