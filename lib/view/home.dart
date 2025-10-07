import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mynotes/data/data.dart';
import 'package:mynotes/view/SETTINGS/foldersisttings.dart';
import 'package:mynotes/view/custom%20view/floatsbutton.dart';
import 'package:mynotes/view/homecontent.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => MyHome();
}

class MyHome extends State<HomePage> {
  late Folderprovider controller;
  @override
  void initState() {
    controller = context.read<Folderprovider>();
    getdata();
    super.initState();
  }

  getdata() async {
    await controller.getfolderdata();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              showSearch(context: context, delegate: Search());
            },
            icon: Icon(Icons.search_sharp),
          ),
          IconButton(
            // onLongPress: () {
            // darkthemebuttonshowmenu(context);
            // },
            tooltip: context.read<Darkmode>().moode ? "DarkMode" : "LightMode",

            onPressed: () async {
              await context.read<Darkmode>().changedarkmode();
            },
            icon: context.read<Darkmode>().moode
                ? Icon(Icons.dark_mode)
                : Icon(Icons.light_mode),
          ),

          PopupMenuButton(
            itemBuilder: (context) => [
              PopupMenuItem(value: 1, child: Text("Delete All")),

              PopupMenuItem(value: 2, child: Text("Settings")),
            ],
            onSelected: (value) async {
              if (value == 1) {
                deleteall(context);
              } else {
                Navigator.of(context).pushNamed("settings");
              }
            },
          ),
        ],

        title: Text(
          "Home",
          style: GoogleFonts.alice(textStyle: TextStyle(fontSize: 30)),
        ),
      ),
      body: Consumer<Folderprovider>(
        builder: (context, controller, widg) {
          return isloading
              ? Center(child: CircularProgressIndicator())
              : ListView(
                  children: [
                    FolersGetview(data: controller.foldersdata),

                    // MaterialButton(
                    //  onPressed: () async {

                    // },
                    // child: Icon(Icons.access_alarm_rounded),
                    // ),
                  ],
                );
        },
      ),
      floatingActionButton: HomeFloat(),
    );
  }
}

class Search extends SearchDelegate {
  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        onPressed: () {
          query = "";
        },
        icon: Icon(Icons.close),
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () {
        close(context, null);
      },
      icon: Icon(Icons.arrow_back),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    var controller = context.watch<Folderprovider>();
    List filterfolder = [];
    filterfolder = controller.foldersdata
        .where((element) => element["name"].contains(query))
        .toList();

    return ListView(children: [FolersGetview(data: filterfolder)]);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    var controller = context.watch<Folderprovider>();
    List filterfolder = [];
    filterfolder = controller.foldersdata
        .where((element) => element["name"].contains(query))
        .toList();
    return ListView(children: [FolersGetview(data: filterfolder)]);
  }
}
