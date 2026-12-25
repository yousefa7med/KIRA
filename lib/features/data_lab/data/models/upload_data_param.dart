class UploadDataParam {
  final String dataSetName;
  final String industry;
  final String businessdomain;
  final String countryName;

  UploadDataParam({
    required this.dataSetName,
    required this.industry,
    required this.businessdomain,
    required this.countryName,
  });

  UploadDataParam copyWith({
    String? dataSetName,
    String? industry,
    String? businessdomain,
    String? countryName,
  }) => UploadDataParam(
    dataSetName: dataSetName ?? this.dataSetName,
    industry: industry ?? this.industry,
    businessdomain: businessdomain ?? this.businessdomain,
    countryName: countryName ?? this.countryName,
  );
}
