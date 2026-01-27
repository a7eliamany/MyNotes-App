import 'package:flutter/material.dart';
import 'package:mynotes/data/themeMode_cubit/theme_mode_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

darkthemebuttonshowmenu(BuildContext context, Offset tapPosition) {
  var controller = context.read<ThemeModeCubit>();
  final RenderBox overlay =
      Overlay.of(context).context.findRenderObject() as RenderBox;

  final RelativeRect position = RelativeRect.fromRect(
    Rect.fromPoints(tapPosition, tapPosition),
    Offset.zero & overlay.size,
  );
  showMenu(
    position: position,
    context: context,
    items: [
      //Dark mode
      PopupMenuItem(
        child: Text("Dark"),
        onTap: () async {
          showMenu(
            position: position,
            context: context,
            items: [
              PopupMenuItem(
                child: CustomPopupMenuItem(
                  text: 'AliceBlue',
                  value: 1,
                  onTap: () async {
                    await controller.changeDarkThemeValue(1);
                  },
                  color: Color(0xFF0A3B52),
                ),
              ),
              PopupMenuItem(
                child: CustomPopupMenuItem(
                  text: 'BurgundyDark',
                  value: 2,
                  onTap: () async {
                    await controller.changeDarkThemeValue(2);
                  },
                  color: Color(0xFFB23A48),
                ),
              ),
              PopupMenuItem(
                child: CustomPopupMenuItem(
                  text: 'DarkPeanut',
                  value: 3,
                  onTap: () async {
                    await controller.changeDarkThemeValue(3);
                  },
                  color: Color(0xFF752A13),
                ),
              ),
            ],
          );
          await controller.changeTheme(value: 1);
        },
      ),

      //light
      PopupMenuItem(
        child: Text("Light"),
        onTap: () async {
          showMenu(
            position: position,
            context: context,
            items: [
              PopupMenuItem(
                child: CustomPopupMenuItem(
                  text: 'kAliceBlue',
                  value: 4,
                  onTap: () async {
                    await controller.changeLightThemeValue(1);
                  },
                  color: Color(0xFF0A3B52),
                ),
              ),
              PopupMenuItem(
                child: CustomPopupMenuItem(
                  text: 'Peanut',
                  value: 5,
                  onTap: () async {
                    await controller.changeLightThemeValue(2);
                  },
                  color: Color(0xFF752A13),
                ),
              ),
            ],
          );

          controller.changeTheme(value: 2);
        },
      ),
    ],
  );
}

class CustomPopupMenuItem extends StatelessWidget {
  final Function()? onTap;
  final String text;
  final Color? color;
  final int value;
  const CustomPopupMenuItem({
    super.key,
    this.onTap,
    required this.text,
    this.color,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuItem<int>(
      value: value,
      onTap: onTap,
      child: Row(
        children: [
          Text(text),
          const SizedBox(width: 5),
          Container(height: 15, width: 15, color: color),
        ],
      ),
    );
  }
}
