import 'package:flutter/material.dart';

class BulkAddressModel {
  TextEditingController businessNameController;
  TextEditingController businessLocationNameController;
  TextEditingController physicalAddressController;
  TextEditingController descriptionController;
  TextEditingController emailController;
  TextEditingController mobileController;
  double latitude;
  double longitude;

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
