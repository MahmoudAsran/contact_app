import 'dart:io';
import 'package:contact_app/add_user.dart';
import 'package:contact_app/contact.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static const String routeName = "Home";

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Contact> contacts = [];

  void _openAddUserSheet() {
    showModalBottomSheet(
      backgroundColor: const Color(0xFF29384D),
      context: context,
      isScrollControlled: true,
      builder: (context) => AddUser(
        onAdd: (newContact) {
          setState(() => contacts.add(newContact));
          Navigator.pop(context);
        },
      ),
    );
  }

  void _deleteContact(int index) {
    setState(() => contacts.removeAt(index));
  }

  void _deleteAllContacts() {
    setState(() => contacts.clear());
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xFF29384D),
        body: contacts.isEmpty ? _buildEmptyState() : _buildContactsGrid(),
        floatingActionButton: _buildFloatingActionButtons(),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          _buildAppLogo(),
          const SizedBox(height: 160),
          _buildEmptyIllustration(),
          _buildEmptyText(),
        ],
      ),
    );
  }

  Widget _buildAppLogo() {
    return const Align(
      alignment: Alignment.topLeft,
      child: Padding(
        padding: EdgeInsets.only(left: 25, top: 25),
        child: Image(
          image: AssetImage("assets/images/route.png"),
          width: 120,
          height: 40,
        ),
      ),
    );
  }

  Widget _buildEmptyIllustration() {
    return const Align(
      alignment: Alignment.center,
      child: Image(
        image: AssetImage("assets/images/animation.png"),
        width: 250,
        height: 250,
      ),
    );
  }

  Widget _buildEmptyText() {
    return const Text(
      "There is No Contacts Added Here",
      style: TextStyle(
        fontSize: 20,
        color: Color(0xFFFFF1D4),
        fontWeight: FontWeight.w400,
      ),
    );
  }

  Widget _buildContactsGrid() {
    return GridView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: contacts.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 0.75,
      ),
      itemBuilder: (context, index) => _buildContactCard(index),
    );
  }

  Widget _buildContactCard(int index) {
    final contact = contacts[index];

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF7EFD6),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildContactImage(contact),
          _buildContactInfo(contact),
          _buildDeleteButton(index),
        ],
      ),
    );
  }

  Widget _buildContactImage(Contact contact) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          child: SizedBox(
            height: 130,
            width: double.infinity,
            child: contact.image != null
                ? Image.file(contact.image!, fit: BoxFit.cover)
                : const Image(
              image: AssetImage('assets/images/photo.png'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          left: 8,
          bottom: 8,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFF7EFD6),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              contact.name,
              style: const TextStyle(
                color: Color(0xFF29384D),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildContactInfo(Contact contact) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildInfoRow(Icons.email, contact.email),
          const SizedBox(height: 6),
          _buildInfoRow(Icons.phone, contact.phone),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF29384D), size: 16),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(color: Color(0xFF29384D), fontSize: 13),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildDeleteButton(int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          onPressed: () => _deleteContact(index),
          icon: const Icon(Icons.delete, color: Colors.white),
          label: const Text(
            "Delete",
            style: TextStyle(color: Colors.white),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFEE403D),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(vertical: 8),
          ),
        ),
      ),
    );
  }

  Widget _buildFloatingActionButtons() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (contacts.isNotEmpty) ...[
          FloatingActionButton(
            heroTag: "deleteBtn",
            backgroundColor: const Color(0xFFEE403D),
            onPressed: _deleteAllContacts,
            child: const Icon(Icons.delete),
          ),
          const SizedBox(height: 12),
        ],
        FloatingActionButton(
          heroTag: "addBtn",
          backgroundColor: const Color(0xFFFFF1D4),
          onPressed: _openAddUserSheet,
          child: const Icon(Icons.add),
        ),
      ],
    );
  }
}