import 'package:flutter/material.dart';

class MiaoDialog extends StatelessWidget {
  final Widget child;
  final String? buttonText;
  final VoidCallback? onPressed;
  final String? cancelText;
  final VoidCallback? onCancel;
  final IconData icon;
  final double iconSize;
  final double? maxHeight;
  final double? maxHeightRatio;
  final double? maxWidth;
  final EdgeInsets? contentPadding;
  final bool scrollable;

  static const Color bgColor = Color(0xFFFFF8E1);
  static const Color textColor = Color(0xFF5D4037);
  static const Color btnBg = Color(0xFFFFB74D);
  static const Color decorBg = Color(0xFFFFF3E0);
  static const Color borderColor = Color(0xFF6D3B1E);

  const MiaoDialog({
    super.key,
    required this.child,
    this.buttonText,
    this.onPressed,
    this.cancelText,
    this.onCancel,
    this.icon = Icons.pets,
    this.iconSize = 28,
    this.maxHeight,
    this.maxHeightRatio,
    this.maxWidth,
    this.contentPadding,
    this.scrollable = true,
  });

  @override
  Widget build(BuildContext context) {
    final screenH = MediaQuery.of(context).size.height;
    final screenW = MediaQuery.of(context).size.width;
    final maxH = maxHeight ?? (maxHeightRatio != null ? screenH * maxHeightRatio! : screenH * 0.8);
    final maxW = maxWidth ?? screenW * 0.88;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          // 主体卡片
          Container(
            margin: const EdgeInsets.only(top: 28),
            constraints: BoxConstraints(maxWidth: maxW, maxHeight: maxH),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: borderColor, width: 2),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 内容区
                Flexible(
                  child: scrollable
                      ? SingleChildScrollView(
                          padding: contentPadding ?? const EdgeInsets.fromLTRB(20, 48, 20, 20),
                          child: child,
                        )
                      : Padding(
                          padding: contentPadding ?? const EdgeInsets.fromLTRB(20, 48, 20, 20),
                          child: child,
                        ),
                ),
                // 底部按钮
                if (buttonText != null)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                    child: cancelText != null
                        ? Row(
                            children: [
                              Expanded(
                                child: SizedBox(
                                  height: 48,
                                  child: OutlinedButton(
                                    onPressed: () {
                                      if (onCancel != null) {
                                        onCancel!();
                                      } else {
                                        Navigator.of(context).pop();
                                      }
                                    },
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: const Color(0xFF5D4037),
                                      side: const BorderSide(color: Color(0xFF6D3B1E), width: 2),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                    ),
                                    child: Text(cancelText!, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: SizedBox(
                                  height: 48,
                                  child: ElevatedButton(
                                    onPressed: onPressed,
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFFFFAB76),
                                      foregroundColor: textColor,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                        side: const BorderSide(color: borderColor, width: 2),
                                      ),
                                    ),
                                    child: Text(buttonText!, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                  ),
                                ),
                              ),
                            ],
                          )
                        : SizedBox(
                            width: double.infinity,
                            height: 52,
                            child: ElevatedButton(
                              onPressed: onPressed,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFFFAB76),
                                foregroundColor: textColor,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                  side: const BorderSide(color: borderColor, width: 2),
                                ),
                              ),
                              child: Text(buttonText!, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                            ),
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
                color: bgColor,
                shape: BoxShape.circle,
                border: Border.all(color: borderColor, width: 2),
              ),
              child: Icon(icon, color: textColor, size: iconSize),
            ),
          ),
        ],
      ),
    );
  }
}
