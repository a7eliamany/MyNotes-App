import 'package:flutter/material.dart';
import 'package:mynotes/global.dart';

class ChooseColorAlertDialog extends StatefulWidget {
  const ChooseColorAlertDialog({super.key});

  @override
  State<ChooseColorAlertDialog> createState() => _AlertDialogWidgetState();
}

class _AlertDialogWidgetState extends State<ChooseColorAlertDialog> {
  @override
  Widget build(BuildContext context) {
    return  AlertDialog(
          title: const Text("Choose Note Color"),
          content: SizedBox(
            height: 200,
            width: double.maxFinite,
            child: GridView.builder(
              itemCount: colors.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 11,
                mainAxisSpacing: 15,
              ),
              itemBuilder: (context, i) {
                return InkWell(
                  borderRadius: const BorderRadius.all(Radius.circular(100)),
                  onTap: () {
                    currentColor = colorsname[i];
                    Navigator.of(context).pop();
                  },
                  child:
                   Container(
                    decoration: BoxDecoration(
                      color: colors[i],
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
    
  }
}
