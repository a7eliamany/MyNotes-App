import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mynotes/Custom/custom_widgets.dart';
import 'package:mynotes/data/notesCubit/notes_cubit.dart';
import 'package:mynotes/data/notesCubit/notes_state.dart';
import 'package:mynotes/view/custom%20view/notes_view.dart';
import 'package:mynotes/view/custom%20view/floatsbutton.dart';

class FolderContetnt extends StatelessWidget {
  final Map data;
  const FolderContetnt({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    Future.microtask(() => context.read<NotesCubit>().getnotesdata());
    return Scaffold(
      appBar: AppBar(
        title: SizeText(content: data['name'], size: 30),
        actions: [
          CustomIconButton(icon: Icon(Icons.search_rounded), onPressed: () {}),
        ],
      ),
      body: ListView(
        children: [
          BlocBuilder<NotesCubit, NotesState>(
            builder: (context, state) {
              if (state is NotesLoading) {
                return Center(child: CircularProgressIndicator());
              } else if (state is NotesLoaded) {
                return NotesView(data: state.notesData);
              } else {
                return Center(child: Text("Error"));
              }
            },
          ),
        ],
      ),
      floatingActionButton: AddNoteFloatingActionButton(),
    );
  }
}

// class Search extends SearchDelegate {
//   List filternotes = [];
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
//     var controller = context.watch<Notesprovider>();

//     filternotes = controller.notesdata
//         .where((element) => element["title"].contains(query))
//         .toList();

//     return query.isEmpty ? Text("") : NoteSearch(data: filternotes);
//   }

//   @override
//   Widget buildSuggestions(BuildContext context) {
//     var controller = context.watch<Notesprovider>();

//     filternotes = controller.notesdata
//         .where((element) => element["title"].contains(query))
//         .toList();
//     return NoteSearch(data: filternotes);
//   }
// }
