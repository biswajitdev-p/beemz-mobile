part of 'model.dart';


@JsonSerializable()
class ReportSubjectData {
  @JsonKey(name:"_id")
  String id;
  String subject;
  @JsonKey(name:"reportType")
  int reportType;

  ReportSubjectData({
    required this.id,
    required this.subject,
    required this.reportType,
  });

  factory ReportSubjectData.fromJson(Map<String, dynamic> json) => _$ReportSubjectDataFromJson(json);

  Map<String, dynamic> toJson() => _$ReportSubjectDataToJson(this);
}
