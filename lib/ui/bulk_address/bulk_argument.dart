import 'package:flutter/material.dart';

class BulkArgument {
  final List<BulkAddressModel> bulkAddressModel;

  BulkArgument({
    this.bulkAddressModel = const [],
  });
}

class BulkAddressModel {
  final TextEditingController businessNameController;
  final TextEditingController businessLocationNameController;
  final TextEditingController physicalAddressController;
  final TextEditingController descriptionController;
  final TextEditingController emailController;
  final TextEditingController mobileController;
  dynamic latitude;
  dynamic longitude;

  BulkAddressModel(
      {required this.businessNameController,
      required this.businessLocationNameController,
      required this.descriptionController,
      required this.emailController,
      required this.mobileController,
      required this.physicalAddressController,
      required this.latitude,
      required this.longitude});
}
