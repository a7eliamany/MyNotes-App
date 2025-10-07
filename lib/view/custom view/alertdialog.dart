import 'package:flutter/material.dart';
import 'package:mynotes/data/data.dart';
import 'package:provider/provider.dart';

class ChooseColorAlertDialog extends StatefulWidget {
  const ChooseColorAlertDialog({super.key});

  @override
  State<ChooseColorAlertDialog> createState() => _AlertDialogWidgetState();
}

class _AlertDialogWidgetState extends State<ChooseColorAlertDialog> {
  @override
  Widget build(BuildContext context) {
    return Consumer<Notesprovider>(
      builder: (context, controller, widg) {
        return AlertDialog(
          title: const Text("Choose Note Color"),
          content: SizedBox(
            height: 200,
            child: GridView.builder(
              itemCount: controller.myColors.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 11,
                mainAxisSpacing: 15,
              ),
              itemBuilder: (context, i) {
                return InkWell(
                  borderRadius: const BorderRadius.all(Radius.circular(100)),
                  onTap: () {
                    controller.noteColor = controller.myColorsName[i];
                    controller.mynotivy();
                    Navigator.of(context).pop();
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: controller.myColors[i],
                      borderRadius: const BorderRadius.all(
                        Radius.circular(100),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
