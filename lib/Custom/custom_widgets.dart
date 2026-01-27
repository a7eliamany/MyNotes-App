import 'package:flutter/material.dart';
import 'package:mynotes/view/editnotepage.dart';

class SizeText extends StatelessWidget {
  final String content;
  final double size;
  const SizeText({super.key, required this.content, required this.size});

  @override
  Widget build(BuildContext context) {
    return Text(content, style: TextStyle(fontSize: size));
  }
}

class CustomTextFormField extends StatelessWidget {
  final int? maxLines;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final String labelText;
  const CustomTextFormField({
    super.key,
    required this.controller,
    this.validator,
    required this.labelText,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: labelText,
        border: OutlineInputBorder(),
      ),
    );
  }
}

class CustomIconButton extends StatelessWidget {
  final Widget icon;
  final void Function()? onPressed;
  const CustomIconButton({super.key, required this.icon, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return IconButton(onPressed: onPressed, icon: icon);
  }
}

class TitleRow extends StatelessWidget {
  final Map data;
  const TitleRow({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: SelectableText(
            data['title'],
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              decoration: TextDecoration.underline,
              decorationColor: Colors.white,
              color: Colors.white,
            ),
          ),
        ),

        Column(
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: () async {
                    await Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => EditNotePage(data: data),
                      ),
                    );
                  },
                  icon: Icon(Icons.edit, size: 20, color: Colors.white),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
