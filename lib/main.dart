import "package:flutter/material.dart";
import "package:provider/provider.dart";
import "controllers/contact_controller.dart";
import "app.dart";

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ContactController(),
      child: const App(),
    ),
  );
}
