import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/contact_controller.dart';
import '../widgets/add_contact_sheet.dart';
import '../widgets/contact_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _openAddSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const AddContactSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final contacts = context.watch<ContactController>().contacts;

    return Scaffold(
      backgroundColor: const Color(0xff29384D),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(
                top: 16,
                left: 16,
                bottom: 8,
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Image.asset(
                  "assets/images/route_logo.png",
                  width: 120,
                ),
              ),
            ),

            /// 🔹 CONTENT
            Expanded(
              child: contacts.isEmpty
                  ? _emptyState()
                  : GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.72,
                ),
                itemCount: contacts.length,
                itemBuilder: (context, index) {
                  return ContactCard(
                    contact: contacts[index],
                  );
                },
              ),
            ),
          ],
        ),
      ),

      /// 🔹 Floating Button
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openAddSheet(context),
        backgroundColor: const Color(0xffFFF1D4),
        child: const Icon(Icons.add, color: Colors.black),
      ),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            "assets/lottie/1.gif",
            width: 260,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 12),
          const Text(
            "There is No Contacts Added Here",
            style: TextStyle(
              color: Color(0xffFFF1D4),
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
