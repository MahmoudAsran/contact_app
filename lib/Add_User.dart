import 'dart:io';
import 'package:contact_app/CustomTextField.dart';
import 'package:contact_app/contact.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class AddUser extends StatefulWidget {
  final Function(Contact) onAdd;

  const AddUser({
    super.key,
    required this.onAdd,
  });

  @override
  State<AddUser> createState() => _AddUserState();
}

class _AddUserState extends State<AddUser> {
  File? _selectedImage;
  final ImagePicker _picker = ImagePicker();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  Future<void> _pickImage() async {
    final XFile? pickedImage = await _picker.pickImage(
      source: ImageSource.gallery,
    );

    if (pickedImage != null) {
      setState(() {
        _selectedImage = File(pickedImage.path);
      });
    }
  }

  void _submitUser() {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final phone = _phoneController.text.trim();

    if (name.isEmpty || email.isEmpty || phone.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields')),
      );
      return;
    }

    final newContact = Contact(
      name: name,
      email: email,
      phone: phone,
      image: _selectedImage,
    );

    widget.onAdd(newContact);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: 32,
        left: 24,
        right: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildUserImageSection(),
            const SizedBox(height: 24),
            _buildTextFields(),
            const SizedBox(height: 16),
            _buildSubmitButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildUserImageSection() {
    return Row(
      children: [
        GestureDetector(
          onTap: _pickImage,
          child: Container(
            width: 100,
            height: 100,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white54),
              borderRadius: BorderRadius.circular(20),
            ),
            child: _selectedImage != null
                ? ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.file(
                _selectedImage!,
                fit: BoxFit.cover,
              ),
            )
                : Image.asset(
              'assets/images/photo.png',
              fit: BoxFit.contain,
            ),
          ),
        ),
        const SizedBox(width: 16),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'User Name',
              style: TextStyle(
                color: Color(0xFFFFF1D4),
                fontSize: 16,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'example@email.com',
              style: TextStyle(
                color: Color(0xFFFFF1D4),
                fontSize: 16,
              ),
            ),
            SizedBox(height: 8),
            Text(
              '+200000000000',
              style: TextStyle(
                color: Color(0xFFFFF1D4),
                fontSize: 16,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTextFields() {
    return Column(
      children: [
        CustomTextField(
          hint: 'Enter User Name',
          controller: _nameController,
        ),
        CustomTextField(
          hint: 'Enter User Email',
          controller: _emailController,
        ),
        CustomTextField(
          hint: 'Enter User Phone',
          controller: _phoneController,
        ),
      ],
    );
  }

  Widget _buildSubmitButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFF7EFD6),
          foregroundColor: const Color(0xFF29384D),
          overlayColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
        onPressed: _submitUser,
        child: const Text(
          'Enter user',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.normal,
          ),
        ),
      ),
    );
  }
}