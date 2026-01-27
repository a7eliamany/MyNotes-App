import 'package:equatable/equatable.dart';

sealed class NotesState extends Equatable {}

class NotesLoading extends NotesState {
  @override
  List<Object?> get props => [];
}

class NotesLoaded extends NotesState {
  final List notesData;
  NotesLoaded({required this.notesData});
  
  @override
  List<Object?> get props => [notesData];
}
