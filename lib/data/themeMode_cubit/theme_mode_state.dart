
class ThemeModeState {
  final bool? isDarkMode;
  final int? darkthemevalue;
  final int? lightthemevalue;

  const ThemeModeState({
    this.isDarkMode,
    this.darkthemevalue,
    this.lightthemevalue,
  
  });

  ThemeModeState copyWith({
    bool? isDarkMode,
    int? darkthemevalue,
    int? lightthemevalue,
  }) {
    return ThemeModeState(
      isDarkMode: isDarkMode ?? this.isDarkMode,
      darkthemevalue: darkthemevalue ?? this.darkthemevalue,
      lightthemevalue: lightthemevalue ?? this.lightthemevalue,
    );
  }
}

final class ThemeModeInitial extends ThemeModeState {
  const ThemeModeInitial({
    super.isDarkMode,
    super.darkthemevalue,
    super.lightthemevalue,
  });
}
