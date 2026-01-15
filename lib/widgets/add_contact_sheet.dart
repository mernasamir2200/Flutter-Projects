import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import "../controllers/contact_controller.dart";
import "../models/contact_model.dart";

class AddContactSheet extends StatefulWidget {
  const AddContactSheet({super.key});

  @override
  State<AddContactSheet> createState() => _AddContactSheetState();
}

class _AddContactSheetState extends State<AddContactSheet> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();

  String? _pickedPath;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: ImageSource.gallery);
    if (file == null) return;
    setState(() => _pickedPath = file.path);
  }

  void _submit() {
    final name = _name.text.trim();
    final email = _email.text.trim();
    final phone = _phone.text.trim();

    if (name.isEmpty || email.isEmpty || phone.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    final contact = ContactModel(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: name,
      email: email,
      phone: phone,
      imagePath: _pickedPath,
    );

    context.read<ContactController>().addContact(contact);
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        decoration: const BoxDecoration(
          color: Color(0xff29384D),
          borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// Preview Card
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xff29384D),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: const Color(0xffFFF1D4),
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(28),
                      ),
                      child: _pickedPath == null
                          ? GestureDetector(
                        onTap: _pickImage,
                        child: Image.asset(
                          "assets/lottie/image.gif",
                          fit: BoxFit.cover,
                        ),
                      )
                          : Image.file(
                        File(_pickedPath!),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _previewText(
                          _name.text.isEmpty ? "User Name" : _name.text,
                        ),
                        const Divider(color: Color(0xffFFF1D4)),
                        _previewText(
                          _email.text.isEmpty
                              ? "example@email.com"
                              : _email.text,
                        ),
                        const Divider(color: Color(0xffFFF1D4)),
                        _previewText(
                          _phone.text.isEmpty
                              ? "+200000000000"
                              : _phone.text,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            /// Fields
            _field(
              hint: "Enter User Name",
              controller: _name,
              onChanged: (_) => setState(() {}),
              isLast: false,
            ),
            const SizedBox(height: 10),

            _field(
              hint: "Enter User Email",
              controller: _email,
              onChanged: (_) => setState(() {}),
              isLast: false,
            ),
            const SizedBox(height: 10),

            _field(
              hint: "Enter User Phone",
              controller: _phone,
              onChanged: (_) => setState(() {}),
              isLast: true,
            ),

            const SizedBox(height: 14),

            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF3E2B6),
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: _submit,
                child: const Text(
                  "Enter user",
                  style: TextStyle(fontSize: 20),
                ),
              ),
            ),

            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  /// ================= Helpers =================

  Widget _field({
    required String hint,
    required TextEditingController controller,
    required Function(String) onChanged,
    required bool isLast,
  }) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      textInputAction:
      isLast ? TextInputAction.done : TextInputAction.next,
      onSubmitted: isLast ? (_) => _submit() : null,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Color(0xffE2F4F6)),
        filled: true,
        fillColor: const Color(0xff29384D),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide:
          const BorderSide(color: Color(0xffFFF1D4), width: 1),
        ),
      ),
    );
  }

  Widget _previewText(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: Color(0xffFFF1D4),
      ),
    );
  }
}
