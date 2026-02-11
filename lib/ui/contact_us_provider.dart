part of 'contact_us_view.dart';

class ContactUsProvider extends BaseProvider {
  final AuthRepository _authRepository = Singletons.I<AuthRepository>();

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController subjectController = TextEditingController();
  TextEditingController messageController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey();

  ContactUsProvider(super.context) {
    nameController.text = pref.userData?.fullName ?? "";
    emailController.text = pref.userData?.email ?? "";
  }

  void submitData() {
    if (formKey.currentState!.validate()) {
      var contactUsData = ContactUsData(
        name: nameController.text.toString().trim(),
        email: emailController.text.toString().trim(),
        subject: subjectController.text.toString().trim(),
        message: messageController.text.toString().trim(),
      );

      processData<dynamic>(
        _authRepository.contactUs(contactUsData: contactUsData),
        onSuccess: (data) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("we will answer you soon"),padding: EdgeInsetsDirectional.all(8),),
          );
          clearData();
          Navigator.of(context).pop();
        },
      );
    }
  }

  void clearData() {
    nameController.text = "";
    emailController.text = "";
    messageController.text = "";
    subjectController.text = "";
  }
}
