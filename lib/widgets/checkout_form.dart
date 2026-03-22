import 'package:flutter/material.dart';

class CheckoutForm extends StatefulWidget {
  final VoidCallback onPlaceOrder;

  const CheckoutForm({
    super.key,
    required this.onPlaceOrder,
  });

  @override
  State<CheckoutForm> createState() => _CheckoutFormState();
}

class _CheckoutFormState extends State<CheckoutForm> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();

  bool get _isFormValid {
    final phone = _phoneController.text.trim();
    final address = _addressController.text.trim();

    return _nameController.text.trim().isNotEmpty &&
        RegExp(r'^\+?[0-9]{10,13}$').hasMatch(phone) &&
        address.length >= 10;
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      widget.onPlaceOrder();
    }
  }

  @override
  void initState() {
    super.initState();
    _nameController.addListener(_refresh);
    _phoneController.addListener(_refresh);
    _addressController.addListener(_refresh);
  }

  void _refresh() {
    setState(() {});
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            key: const Key('name_field'),
            controller: _nameController,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: const InputDecoration(
              labelText: 'Ім’я',
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Введіть ім’я';
              }
              return null;
            },
          ),
          const SizedBox(height: 12),
          TextFormField(
            key: const Key('phone_field'),
            controller: _phoneController,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(
              labelText: 'Телефон',
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              final phone = value?.trim() ?? '';
              if (phone.isEmpty) {
                return 'Введіть телефон';
              }
              if (!RegExp(r'^\+?[0-9]{10,13}$').hasMatch(phone)) {
                return 'Невірний формат телефону';
              }
              return null;
            },
          ),
          const SizedBox(height: 12),
          TextFormField(
            key: const Key('address_field'),
            controller: _addressController,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: const InputDecoration(
              labelText: 'Адреса',
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              final address = value?.trim() ?? '';
              if (address.isEmpty) {
                return 'Введіть адресу';
              }
              if (address.length < 10) {
                return 'Адреса має містити мінімум 10 символів';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            key: const Key('place_order_button'),
            onPressed: _isFormValid ? _submit : null,
            child: const Text('Place Order'),
          ),
        ],
      ),
    );
  }
}