import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/item_model.dart';
import '../providers/item_service.dart';
import '../widgets/custom_description.dart';
import '../widgets/custom_image.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/load_screen.dart';
import '../widgets/validators.dart';

class EditSection extends ConsumerStatefulWidget {
  final Item item;

  const EditSection({super.key, required this.item});

  @override
  ConsumerState<EditSection> createState() => _EditSectionState();
}

class _EditSectionState extends ConsumerState<EditSection> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _descriptionController;
  late TextEditingController _priceController;
  late TextEditingController _quantityController;
  String? _imagePath;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController(text: widget.item.name);
    _descriptionController = TextEditingController(text: widget.item.description);
    _priceController = TextEditingController(text: widget.item.price.toString());
    _quantityController = TextEditingController(text: widget.item.quantity.toString());
    _imagePath = widget.item.imagePath;


    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  Future<void> _updateItem() async {
    if (_formKey.currentState!.validate()) {
      // Show loading page
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const LoadingPage(),
      );

      try {
        final updatedItem = Item(
          id: widget.item.id,
          name: _nameController.text.trim(),
          description: _descriptionController.text.trim(),
          price: double.parse(_priceController.text.trim()),
          quantity: int.parse(_quantityController.text.trim()),
          imagePath: _imagePath,
        );

        await Future.delayed(const Duration(seconds: 8));

        await ref.read(itemServiceProvider).updateItem(updatedItem);

        if (mounted) {

          Navigator.pop(context);


          Navigator.pop(context);

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Item updated successfully!'),
              backgroundColor: Colors.green,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          // Close loading dialog
          Navigator.pop(context);

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error updating item: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {

    if (_isLoading) {
      return const LoadingPage();
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Edit Item'), centerTitle: true),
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
                      initialImagePath: _imagePath,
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
                      onPressed: _updateItem,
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
                      child: const Center(child: Text('UPDATE')),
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