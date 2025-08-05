import 'dart:io';

import 'package:contact_app/Add_User.dart';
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
          setState(() {
            contacts.add(newContact);
          });
          Navigator.pop(context);
        },
      ),
    );
  }
  void _deleteAllContacts() {
    setState(() {
      contacts.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          backgroundColor: const Color(0xFF29384D),
          body: contacts.isEmpty
              ? Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                            children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 25, top: 25),
                    child: Image.asset(
                        "assets/images/route.png", width: 120, height: 40),
                  ),
                ),
                const SizedBox(height: 160),
                Align(
                  alignment: Alignment.center,
                  child: Image.asset(
                      "assets/images/animation.png", width: 250, height: 250),
                ),
                SizedBox(height: 10,),

                Center(
                  child: const Text(
                    "There is No Contacts Added Here",
                    style: TextStyle(fontSize: 20, color: Color(0xFFFFF1D4),fontWeight: FontWeight.w400),
                  ),
                ),
                            ],
                          ),
              )
              : GridView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: contacts.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 0.75,
      ),
      itemBuilder: (context, index) {
        final c = contacts[index];
        return Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF7EFD6),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(20)),
                    child: SizedBox(
                      height: 130,
                      width: double.infinity,
                      child: c.image != null
                          ? Image.file(c.image!, fit: BoxFit.cover)
                          : Image.asset(
                          'assets/images/photo.png', fit: BoxFit.cover),
                    ),
                  ),
                  Positioned(
                    left: 8,
                    bottom: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF7EFD6),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        c.name,
                        style: const TextStyle(
                          color: Color(0xFF29384D),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  )
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                            Icons.email, color: Color(0xFF29384D), size: 16),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            c.email,
                            style: const TextStyle(
                                color: Color(0xFF29384D), fontSize: 13),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(
                            Icons.phone, color: Color(0xFF29384D), size: 16),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            c.phone,
                            style: const TextStyle(
                                color: Color(0xFF29384D), fontSize: 13),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          setState(() {
                            contacts.removeAt(index);
                          });
                        },
                        icon: const Icon(Icons.delete, color: Colors.white),
                        label: const Text("Delete", style: TextStyle(
                            color: Colors.white)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFEE403D),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 8),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    ),

        floatingActionButton: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (contacts.isNotEmpty)
              FloatingActionButton(
                heroTag: "deleteBtn",
                backgroundColor: const Color(0xFFEE403D),
                onPressed: _deleteAllContacts,
                child: const Icon(Icons.delete),
              ),
            if (contacts.isNotEmpty)
              const SizedBox(height: 12),

            FloatingActionButton(
              heroTag: "addBtn",
              backgroundColor: const Color(0xFFFFF1D4),
              onPressed: _openAddUserSheet,
              child: const Icon(Icons.add),
            ),
          ],
        ),



      ),
    );
  }
}


