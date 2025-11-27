import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'primary_button.dart';

class ContactSection extends StatefulWidget {
  final bool isWide;

  const ContactSection({super.key, required this.isWide});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _messageCtrl = TextEditingController();

  bool _sending = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _messageCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _sending = true);

    // 🔁 Web3Forms endpoint
    const endpoint = 'https://api.web3forms.com/submit';

    // 🔁 Replace this with YOUR real access_key from Web3Forms
    const accessKey = '7f69e7f7-d348-487b-8d1c-a5e5f8695728';

    final uri = Uri.parse(endpoint);

    final formData = {
      'access_key': accessKey,
      'name': _nameCtrl.text.trim(),
      'email': _emailCtrl.text.trim(),
      'message': _messageCtrl.text.trim(),
      // You can add custom fields if you want, e.g:
      'subject': 'New enquiry from Tutoring website',
    };

    try {
      final response = await http.post(
        uri,
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(formData),
      );

      if (!mounted) return;

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Thank you! Your message has been sent.'),
          ),
        );
        _nameCtrl.clear();
        _emailCtrl.clear();
        _messageCtrl.clear();
      } else {
        // Debugging: you can print the response body if needed
        // print('Error: ${response.statusCode} - ${response.body}');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Something went wrong (code ${response.statusCode}). Please try again.',
            ),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content:
              Text('Could not send message. Please check your connection.'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _sending = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = widget.isWide ? 500.0 : double.infinity;

    return Center(
      child: SizedBox(
        width: width,
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameCtrl,
                decoration: const InputDecoration(labelText: 'Name'),
                validator: (value) =>
                    (value == null || value.trim().isEmpty)
                        ? 'Please enter your name'
                        : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _emailCtrl,
                decoration: const InputDecoration(labelText: 'Email'),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your email';
                  }
                  if (!value.contains('@')) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _messageCtrl,
                minLines: 4,
                maxLines: 6,
                decoration: const InputDecoration(
                  labelText: 'What do you need help with?',
                  alignLabelWithHint: true,
                ),
                validator: (value) =>
                    (value == null || value.trim().isEmpty)
                        ? 'Please describe your course, level, and topics.'
                        : null,
              ),
              const SizedBox(height: 20),
              Align(
                alignment: Alignment.centerRight,
                child: PrimaryButton(
                  label: _sending ? 'Sending...' : 'Send message',
                  onPressed: _sending ? () {} : _submit,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
