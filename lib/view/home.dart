import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mynotes/Custom/custom_widgets.dart';
import 'package:mynotes/data/folderCubit/folders_cubit.dart';
import 'package:mynotes/data/folderCubit/folders_state.dart';
import 'package:mynotes/data/themeMode_cubit/theme_mode_cubit.dart';
import 'package:mynotes/view/SETTINGS/foldersisttings.dart';
import 'package:mynotes/view/custom%20view/floatsbutton.dart';
import 'package:mynotes/view/homecontent.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          CustomIconButton(icon: Icon(Icons.search_rounded , color: Colors.white,)),
          CustomIconButton(
            icon: Icon(Icons.dark_mode),
            onPressed: () async {
              await context.read<ThemeModeCubit>().changeTheme();
            },
          ),
          PopupMenuButton(
            itemBuilder: (context) => [
              PopupMenuItem(value: 1, child: Text("Delete All")),
              PopupMenuItem(value: 2, child: Text("Settings")),
            ],
            onSelected: (value) async {
              (value == 1)
                  ? deleteall(context)
                  : Navigator.of(context).pushNamed("settings");
            },
          ),
        ],
        title: Text(
          "Home",
          style: GoogleFonts.alice(textStyle: TextStyle(fontSize: 30)),
        ),
      ),
      body: BlocBuilder<FoldersCubit, FoldersState>(
        builder: (context, state) {
          if (state is FoldersLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (state is FoldersLoaded) {
            return ListView(children: [FolersGetview(data: state.folderData)]);
          } else {
            return Text("Error");
          }
        },
      ),

      floatingActionButton: HomeFloat(),
    );
  }
}

// class Search extends SearchDelegate {
//   @override
//   List<Widget>? buildActions(BuildContext context) {
//     return [
//       IconButton(
//         onPressed: () {
//           query = "";
//         },
//         icon: Icon(Icons.close),
//       ),
//     ];
//   }

//   @override
//   Widget? buildLeading(BuildContext context) {
//     return IconButton(
//       onPressed: () {
//         close(context, null);
//       },
//       icon: Icon(Icons.arrow_back),
//     );
//   }

//   @override
//   Widget buildResults(BuildContext context) {
//     var controller = context.watch<Folderprovider>();
//     List filterfolder = [];
//     filterfolder = controller.foldersdata
//         .where((element) => element["name"].contains(query))
//         .toList();

//     return ListView(children: [FolersGetview(data: filterfolder)]);
//   }

//   @override
//   Widget buildSuggestions(BuildContext context) {
//     var controller = context.watch<Folderprovider>();
//     List filterfolder = [];
//     filterfolder = controller.foldersdata
//         .where((element) => element["name"].contains(query))
//         .toList();
//     return ListView(children: [FolersGetview(data: filterfolder)]);
//   }
// }
