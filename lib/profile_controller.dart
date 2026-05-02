import 'dart:io';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileController extends GetxController {
  final avatarPath = Rxn<String>();
  final bgPath = Rxn<String>();

  @override
  void onInit() {
    super.onInit();
    _load();
  }

  Future<void> _load() async {
    final p = await SharedPreferences.getInstance();
    avatarPath.value = p.getString('profile_avatar');
    bgPath.value = p.getString('profile_bg');
  }

  Future<void> _save() async {
    final p = await SharedPreferences.getInstance();
    if (avatarPath.value != null) await p.setString('profile_avatar', avatarPath.value!);
    if (bgPath.value != null) await p.setString('profile_bg', bgPath.value!);
  }

  Future<void> pickAvatar() async {
    final img = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (img == null) return;
    final appDir = await getApplicationDocumentsDirectory();
    final folder = Directory('${appDir.path}/profile');
    if (!await folder.exists()) await folder.create(recursive: true);
    final saved = await File(img.path).copy('${folder.path}/avatar.jpg');
    avatarPath.value = saved.path;
    await _save();
  }

  Future<void> pickBg() async {
    final img = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (img == null) return;
    final appDir = await getApplicationDocumentsDirectory();
    final folder = Directory('${appDir.path}/profile');
    if (!await folder.exists()) await folder.create(recursive: true);
    final saved = await File(img.path).copy('${folder.path}/background.jpg');
    bgPath.value = saved.path;
    await _save();
  }
}
