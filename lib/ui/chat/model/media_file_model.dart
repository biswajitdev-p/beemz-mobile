import 'package:data/data.dart';
import 'package:equatable/equatable.dart';

class MediaFileModel extends Equatable{
  final List<String> selectedLocalFiles;
  final List<String> tumbnailsList;
  final String type;
  final Message? message;

   const MediaFileModel({required this.selectedLocalFiles, required this.tumbnailsList, required this.type,this.message,});
  
  @override
  List<Object?> get props => [selectedLocalFiles, tumbnailsList,type];
}