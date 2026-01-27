import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mynotes/data/folderCubit/folders_cubit.dart';
import 'package:mynotes/data/themeMode_cubit/theme_mode_cubit.dart';
import 'package:mynotes/data/themeMode_cubit/theme_mode_state.dart';
import 'package:mynotes/package/permissionhandler.dart';
import 'package:mynotes/view/SETTINGS/darkthemebutton.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Settings',
          style: GoogleFonts.alice(textStyle: TextStyle(fontSize: 30)),
        ),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(padding: const EdgeInsets.all(10), child: Text("Theme")),
          SizedBox(height: 5),
          SizedBox(
            width: double.infinity,
            child: InkWell(
              onTapDown: (TapDownDetails details) {
                darkthemebuttonshowmenu(context, details.globalPosition);
              },
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Choose your Theme:",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    BlocBuilder<ThemeModeCubit, ThemeModeState>(
                      builder: (context, state) {
                        return Text(state.isDarkMode! ? "Dark" : "Light");
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
          Divider(thickness: .5),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Text("Data"),
          ),
          Column(
            children: [
              SizedBox(
                width: double.infinity,
                child: InkWell(
                  onTap: () async {
                    var snacbar = ScaffoldMessenger.of(context);
                    await exportDB();
                    snacbar.showSnackBar(
                      SnackBar(
                        duration: Duration(seconds: 1),
                        content: Text("Exported"),
                        showCloseIcon: true,
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      children: [
                        
                        Text(
                          "Export",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(width: 5),
                        Icon(Icons.upload),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: double.infinity,
                child: InkWell(
                  onTap: () async {
                    var snacbar = ScaffoldMessenger.of(context);
                    var state = context.read<FoldersCubit>();
                    await importDB();
                    await state.getfolderdata();
                    snacbar.showSnackBar(
                      SnackBar(
                        duration: Duration(seconds: 1),
                        content: Text("Imported"),
                        showCloseIcon: true,
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(
                      children: [
                        Text(
                          "Import",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(width: 5),
                        Icon(Icons.download),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Divider(thickness: .5),
          Padding(
            padding: EdgeInsets.fromLTRB(10, 1, 1, 25),
            child: Text("About"),
          ),
          SizedBox(
            width: double.infinity,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Version",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text("1.0.0"),
                ],
              ),
            ),
          ),
          SizedBox(height: 50),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Export File Path : ",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SelectableText('/storage/emulated/0/Download/MyNotes'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
