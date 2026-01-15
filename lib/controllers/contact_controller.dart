import "package:flutter/material.dart";
import "../models/contact_model.dart";

class ContactController extends ChangeNotifier {
  final List<ContactModel> _contacts = [];

  List<ContactModel> get contacts => List.unmodifiable(_contacts);

  void addContact(ContactModel contact) {
    _contacts.add(contact);
    notifyListeners();
  }

  void removeContact(String id) {
    _contacts.removeWhere((c) => c.id == id);
    notifyListeners();
  }
}
