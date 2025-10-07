import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:mynotes/data/data.dart';
import 'package:provider/provider.dart';

class CurvedNavigatorBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Consumer<Folderprovider>(
      builder: (context, controller, i) {
        return CurvedNavigationBar(
          onTap: (val) async {
            controller.mynotivy();
          },
          animationDuration: Duration(milliseconds: 300),
          animationCurve: Curves.easeInOutCubicEmphasized,

          height: 50,
          backgroundColor: scheme.background, // لون خلفية الشاشة
          color: scheme.primary, // لون شريط الناف بار نفسه
          buttonBackgroundColor: scheme.secondary, // لون الزر النشط
          items: [Icon(Icons.home), Icon(Icons.settings)],
        );
      },
    );
  }
}
