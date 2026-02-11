import 'package:flutter/material.dart';
import 'package:helpers/helpers.dart';

class PermissionDialog extends StatelessWidget {
  final String description;
  final IconData icon;

  const PermissionDialog({super.key, required this.description, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.hardEdge,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 360),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Material(
              color: context.colorScheme.primary,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 40),
                child: Icon(icon, size: 48, color: context.colorScheme.onPrimary),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
              child: Text(description, style: context.textTheme.titleMedium,),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    style: TextButton.styleFrom(disabledForegroundColor: context.colorScheme.error.withOpacity(0.38)),
                    onPressed: () => Navigator.of(context).pop(false),
                    child: const Text("Not now"),
                  ),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(true),
                    child: Text("Continue"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Future<T?> showPermissionDialog<T>({
  required BuildContext context,
  required String description,
  required IconData icon,
}) {
  return showGeneralDialog<T>(
    context: context,
    routeSettings: const RouteSettings(name: "/permission_dialog"),
    barrierDismissible: false,
    barrierLabel: "permission_dialog",
    pageBuilder: (context, animation, secondaryAnimation) => SafeArea(
      child: PermissionDialog(icon: icon, description: description),
    ),
    transitionDuration: const Duration(milliseconds: 100),
    transitionBuilder: (context, animation, secondaryAnimation, child) => FadeTransition(
      opacity: animation,
      child: child,
    ),
  );
}
