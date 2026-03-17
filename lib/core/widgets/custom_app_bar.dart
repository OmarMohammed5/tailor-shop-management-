import 'package:flutter/material.dart';
import 'package:tafseel_app/core/theming/colors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSize {
  const CustomAppBar({
    super.key,
    required this.leading,
    required this.actions,
    this.widget,
    this.leadingWidget,
  });
  final bool leading;
  final bool actions;
  final Widget? widget;
  final Widget? leadingWidget;
  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      automaticallyImplyLeading: leading,
      automaticallyImplyActions: actions,
      scrolledUnderElevation: 0,
      centerTitle: true,
      title: widget,
      leading: leadingWidget,
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(1),
        child: Container(
          height: 1,
          color: ColorsManager.mainGreenColor.withValues(alpha: 0.2),
        ),
      ),
    );
  }

  @override
  Widget get child => throw UnimplementedError();

  @override
  Size get preferredSize => Size.fromHeight(60);
}
