import 'package:flutter/material.dart';
import 'package:mynotes/data/data.dart';
import 'package:mynotes/view/folder_contetnt.dart';
import 'package:mynotes/view/SETTINGS/foldersisttings.dart';
import 'package:provider/provider.dart';

class FolersGetview extends StatelessWidget {
  final List data;

  const FolersGetview({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Consumer<Folderprovider>(
      builder: (context, controller, widg) {
        return GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            childAspectRatio: (MediaQuery.of(context).size.width > 500)
                ? 1.5
                : 1,
            crossAxisCount: (MediaQuery.of(context).size.width > 450) ? 5 : 3,
          ),
          itemCount: data.length,
          itemBuilder: (BuildContext context, int index) {
            return InkWell(
              splashColor: Colors.transparent,

              borderRadius: BorderRadius.circular(40),
              onLongPress: () {
                onlongpress(context, data[index]);
              },
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => FolderContetnt(data: data[index]),
                  ),
                );
              },

              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.max,
                children: [
                  Center(
                    child: Image.asset(
                      "images/Folder_darkmode.png",
                      height: 50,
                      width: 50,
                    ),
                  ),
                  Text(
                    data[index]['name'],
                    style: TextStyle(
                      fontSize: MediaQuery.of(context).size.width * 0.05,
                    ),
                    softWrap: true,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                  ),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: "${data[index]['notesCount']}",
                          style: TextStyle(color: Colors.grey),
                        ),
                        TextSpan(
                          text: (data[index]['notesCount'] < 2)
                              ? " item"
                              : " items",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
