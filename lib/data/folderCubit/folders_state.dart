import 'package:equatable/equatable.dart';

sealed class FoldersState extends Equatable {}

class FoldersLoading extends FoldersState {
  @override
  List<Object?> get props => [];
}

class FoldersLoaded extends FoldersState {
  final List folderData;
  FoldersLoaded({required this.folderData});
  @override
  List<Object?> get props => [folderData];
}
