import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:mynotes/data/folderCubit/folders_cubit.dart';
import 'package:mynotes/data/notesCubit/notes_cubit.dart';
import 'package:mynotes/data/themeMode_cubit/theme_mode_cubit.dart';
import 'package:mynotes/data/themeMode_cubit/theme_mode_state.dart';
import 'package:mynotes/view/settings.dart';
import 'package:mynotes/view/addnotepage.dart';
import 'package:mynotes/view/home.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

SharedPreferences? sharedPreferences;
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  HydratedBloc.storage = await HydratedStorage.build(
    storageDirectory: HydratedStorageDirectory(
      (await getTemporaryDirectory()).path,
    ),
  );

  sharedPreferences = await SharedPreferences.getInstance();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => FoldersCubit()..getfolderdata()),
        BlocProvider(create: (context) => NotesCubit()),
        BlocProvider(create: (context) => ThemeModeCubit()),
      ],
      child: BlocBuilder<ThemeModeCubit, ThemeModeState>(
        builder: (context, state) {
          return MaterialApp(
            routes: {
              "home": (context) => HomePage(),
              "settings": (context) => Settings(),
              "addNotePage": (context) => AddNotePage(),
            },
            debugShowCheckedModeBanner: false,
            themeMode: context.read<ThemeModeCubit>().themeMode ,
            darkTheme: context.read<ThemeModeCubit>().currentDarkTheme,
            theme: context.read<ThemeModeCubit>().currentLightTheme,
            home: HomePage(),
          );
        },
      ),
    );
  }
}
