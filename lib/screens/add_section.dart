import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/item_service.dart';
import '../widgets/custom_description.dart';
import '../widgets/custom_image.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/validators.dart';

class AddSection extends ConsumerStatefulWidget {
  const AddSection({super.key});

  @override
  ConsumerState<AddSection> createState() => _AddSectionState();
}

class _AddSectionState extends ConsumerState<AddSection> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _quantityController = TextEditingController();
  String? _imagePath;

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  Future<void> _addItem() async {
    if (_formKey.currentState!.validate()) {
      try {
        await ref.read(itemServiceProvider).addItem(
          _nameController.text.trim(),
          double.parse(_priceController.text.trim()),
          int.parse(_quantityController.text.trim()),
          _descriptionController.text.trim(),
          _imagePath ?? '',
        );

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Item added successfully!'),
              backgroundColor: Colors.green,
            ),
          );
          Navigator.pop(context);
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error adding item: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Item'), centerTitle: true),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: SingleChildScrollView(
            child: Center(
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    CustomImagePicker(
                      onImageSelected: (path) {
                        setState(() {
                          _imagePath = path;
                        });
                      },
                    ),
                    const SizedBox(height: 10),
                    CustomTextfield(
                      controller: _nameController,
                      textHint: 'Name',
                      validator: Validators.validateName,
                    ),
                    const SizedBox(height: 10),
                    CustomDescription(
                      textHint: 'Description',
                      controller: _descriptionController,
                      validator: Validators.validateDescription,
                    ),
                    const SizedBox(height: 10),
                    CustomTextfield(
                      controller: _priceController,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      textHint: 'Price',
                      validator: Validators.validatePrice,
                    ),
                    const SizedBox(height: 10),
                    CustomTextfield(
                      controller: _quantityController,
                      keyboardType: TextInputType.number,
                      textHint: 'Quantity',
                      validator: Validators.validateQuantity,
                    ),
                    const SizedBox(height: 25),
                    ElevatedButton(
                      onPressed: _addItem,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 100, vertical: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        elevation: 5,
                      ),
                      child: const Center(child: Text('ADD')),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}