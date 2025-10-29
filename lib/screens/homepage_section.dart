import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:shopapp/widgets/avatar_header.dart';
import '../providers/item_service.dart';
import '../screens/edit_section.dart';
import '../themes/app_theme.dart';
import 'dart:io';

class HomepageSection extends ConsumerStatefulWidget {
  const HomepageSection({super.key});

  @override
  ConsumerState<HomepageSection> createState() => _HomepageSectionState();
}

class _HomepageSectionState extends ConsumerState<HomepageSection> {
  int? _selectedItemId;

  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(itemServiceProvider).loadItems());
  }

  @override
  Widget build(BuildContext context) {
    final itemService = ref.watch(itemServiceProvider);
    final items = itemService.items;
    final colors = context.colors;

    return Scaffold(
      body: SafeArea(
        child: items.isEmpty
            ? Column(
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: AvatarHeader(),
            ),
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Lottie.asset(
                      'assets/lottie/No Item In Box.json',
                      height: 300,
                      width: 300,
                      repeat: true,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'No items yet',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: colors.emptyStateText,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Add your first item!',
                      style: TextStyle(
                        fontSize: 16,
                        color: colors.emptyStateSubtext,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        )
            : SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                const AvatarHeader(),
                const SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: colors.cardBackground,
                    border: Border.all(color: colors.border, width: 1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final item = items[index];
                      final isSelected = _selectedItemId == item.id;

                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: colors.cardBackground,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: colors.border, width: 1),
                          boxShadow: [
                            BoxShadow(
                              color: colors.shadowColor,
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Product Image
                                Container(
                                  width: 70,
                                  height: 90,
                                  decoration: BoxDecoration(
                                    color: colors.imagePlaceholder,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: item.imagePath != null && item.imagePath!.isNotEmpty
                                        ? Image.file(
                                      File(item.imagePath!),
                                      fit: BoxFit.cover,
                                      errorBuilder: (context, error, stackTrace) {
                                        return Icon(
                                          Icons.shopping_bag,
                                          size: 35,
                                          color: colors.iconPlaceholder,
                                        );
                                      },
                                    )
                                        : Icon(
                                      Icons.shopping_bag,
                                      size: 35,
                                      color: colors.iconPlaceholder,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      // Name
                                      Text(
                                        item.name,
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: colors.primaryText,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 4),
                                      // Description
                                      Text(
                                        item.description,
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: colors.secondaryText,
                                          height: 1.3,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 8),
                                      // Price
                                      Text(
                                        '\$${item.price.toStringAsFixed(2)}',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: colors.primaryText,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      // Quantity
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.circle,
                                            size: 8,
                                            color: item.quantity > 0 ? Colors.red : Colors.grey,
                                          ),
                                          const SizedBox(width: 6),
                                          Text(
                                            'In stock: ${item.quantity}',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: item.quantity > 0
                                                  ? colors.stockIndicatorActive
                                                  : colors.stockIndicatorInactive,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                // Toggle Button
                                Container(
                                  width: 32,
                                  height: 32,
                                  decoration: BoxDecoration(
                                    color: colors.toggleButtonBackground,
                                    shape: BoxShape.circle,
                                  ),
                                  child: IconButton(
                                    padding: EdgeInsets.zero,
                                    onPressed: () {
                                      setState(() {
                                        _selectedItemId = isSelected ? null : item.id;
                                      });
                                    },
                                    icon: Icon(
                                      isSelected ? Icons.close : Icons.add,
                                      color: colors.toggleButtonIcon,
                                      size: 18,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            // Edit and Delete
                            if (isSelected)
                              Padding(
                                padding: const EdgeInsets.only(top: 12),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: ElevatedButton.icon(
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) => EditSection(item: item),
                                            ),
                                          );
                                        },
                                        icon: const Icon(Icons.edit, size: 18),
                                        label: const Text('Edit'),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.blue,
                                          foregroundColor: Colors.white,
                                          padding: const EdgeInsets.symmetric(vertical: 12),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: ElevatedButton.icon(
                                        onPressed: () {
                                          _showDeleteConfirmation(context, item.id!);
                                        },
                                        icon: const Icon(Icons.delete, size: 18),
                                        label: const Text('Delete'),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.red,
                                          foregroundColor: Colors.white,
                                          padding: const EdgeInsets.symmetric(vertical: 12),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(8),
                                          ),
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
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, int itemId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Item'),
        content: const Text('Are you sure you want to delete this item?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              ref.read(itemServiceProvider).deleteItem(itemId);
              Navigator.pop(context);
              setState(() {
                _selectedItemId = null;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Item deleted successfully'),
                  backgroundColor: Colors.red,
                ),
              );
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}