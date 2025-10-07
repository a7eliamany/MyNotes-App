import 'package:flutter/material.dart';
import 'package:mynotes/data/data.dart';
import 'package:mynotes/main.dart';
import 'package:mynotes/themes/darktheme.dart';
import 'package:mynotes/themes/lighttheme.dart';
import 'package:provider/provider.dart';

darkthemebuttonshowmenu(BuildContext context, Offset tapPosition) {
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
      ////////////////DArk mode
      PopupMenuItem(
        child: Text("Dark"),
        onTap: () async {
          showMenu(
            position: position,
            context: context,
            items: [
              PopupMenuItem(
                value: 1,
                onTap: () async {
                  await sharedPreferences!.setInt("darkthemevalue", 1);
                  context.read<Darkmode>().current_darkthemedata =
                      detailedDarkTheme;
                  context.read<Darkmode>().moode = true;
                  context.read<Darkmode>().changedarkmode();
                },
                child: Row(
                  children: [
                    Text("AliceBlue"),
                    SizedBox(width: 5),
                    Container(height: 15, width: 15, color: Color(0xFF0A3B52)),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 2,
                onTap: () async {
                  context.read<Darkmode>().current_darkthemedata =
                      burgundyDarkTheme;
                  context.read<Darkmode>().moode = true;
                  context.read<Darkmode>().changedarkmode();
                  await sharedPreferences!.setInt("darkthemevalue", 2);
                },
                child: Row(
                  children: [
                    Text("BurgundyDark"),
                    SizedBox(width: 5),
                    Container(height: 15, width: 15, color: Color(0xFFB23A48)),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 3,
                onTap: () async {
                  context.read<Darkmode>().current_darkthemedata =
                      darkPeanutTheme;
                  context.read<Darkmode>().moode = true;
                  context.read<Darkmode>().changedarkmode();
                  await sharedPreferences!.setInt("darkthemevalue", 3);
                },
                child: Row(
                  children: [
                    Text("DarkPeanut"),
                    SizedBox(width: 5),
                    Container(height: 15, width: 15, color: Color(0xFF752A13)),
                  ],
                ),
              ),
            ],
          );

          await sharedPreferences!.setBool("darkmode", true);
        },
      ),
      ///////////////////light
      PopupMenuItem(
        child: Text("Light"),
        onTap: () async {
          showMenu(
            position: position,
            context: context,
            items: [
              PopupMenuItem(
                value: 1,
                onTap: () async {
                  context.read<Darkmode>().current_lighthemedata =
                      detailedLightTheme;
                  context.read<Darkmode>().moode = false;
                  context.read<Darkmode>().changedarkmode();
                  await sharedPreferences!.setInt("lightthemevalue", 1);
                },
                child: Row(
                  children: [
                    Text("kAliceBlue"),
                    SizedBox(width: 5),
                    Container(height: 15, width: 15, color: Color(0xFF0A3B52)),
                  ],
                ),
              ),

              PopupMenuItem(
                value: 2,
                onTap: () async {
                  context.read<Darkmode>().current_lighthemedata =
                      lightPeanutTheme;
                  context.read<Darkmode>().moode = false;
                  context.read<Darkmode>().changedarkmode();
                  await sharedPreferences!.setInt("lightthemevalue", 2);
                },
                child: Row(
                  children: [
                    Text("Peanut"),
                    SizedBox(width: 5),
                    Container(height: 15, width: 15, color: Color(0xFF752A13)),
                  ],
                ),
              ),
            ],
          );

          await sharedPreferences!.setBool("darkmode", false);
        },
      ),
    ],
  );
}
