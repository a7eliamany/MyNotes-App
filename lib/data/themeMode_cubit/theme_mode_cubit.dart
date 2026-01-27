import 'package:flutter/material.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:mynotes/data/themeMode_cubit/theme_mode_state.dart';
import 'package:mynotes/themes/darktheme.dart';
import 'package:mynotes/themes/lighttheme.dart';

class ThemeModeCubit extends HydratedCubit<ThemeModeState> {
  ThemeModeCubit()
    : super(
        const ThemeModeInitial(
          isDarkMode: false,
          darkthemevalue: 1,
          lightthemevalue: 1,
        ),
      );

  ThemeData get currentDarkTheme {
    switch (state.darkthemevalue) {
      case 2:
        return burgundyDarkTheme;
      case 3:
        return darkPeanutTheme;
      default:
        return detailedDarkTheme;
    }
  }

  ThemeData get currentLightTheme {
    switch (state.lightthemevalue) {
      case 2:
        return lightPeanutTheme;
      default:
        return detailedLightTheme;
    }
  }

  ThemeMode get themeMode{
    return state.isDarkMode! ? ThemeMode.dark : ThemeMode.light;
  }

  

  // change Theme for button
  changeTheme({int? value})  {
     if(value == null){
      final newDarkMode = !(state.isDarkMode ?? false);
      emit(state.copyWith(isDarkMode: newDarkMode ));
     }else {
      emit(state.copyWith(isDarkMode: (value == 1) ? true : false ));
     }
    
  }
  // change darkThemeValue 
  
  changeDarkThemeValue(int value){
    emit(state.copyWith(darkthemevalue: value));
  }
  changeLightThemeValue(int value){
    emit(state.copyWith(lightthemevalue: value));
  }
  
  @override
  ThemeModeState? fromJson(Map<String, dynamic> json) {
     return ThemeModeInitial(
      isDarkMode: json['isDarkMode'] as bool?,
      darkthemevalue: json['darkThemeValue'] as int?,
      lightthemevalue: json['lightThemeValue'] as int?
     );
  }
  
  @override
  Map<String, dynamic>? toJson(ThemeModeState state) {
    
    return{
      "isDarkMode" : state.isDarkMode,
      "darkThemeValue" : state.darkthemevalue,
      "lightThemeValue" : state.lightthemevalue
    };
  }

  
}
