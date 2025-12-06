import 'package:flutter/material.dart';
import '../models/grocery_item.dart';
import '../widgets/grocery_card.dart';

class GroceryListScreen extends StatefulWidget {
  const GroceryListScreen({super.key});

  @override
  State<GroceryListScreen> createState() => _GroceryListScreenState();
}

class _GroceryListScreenState extends State<GroceryListScreen> {
  final List<GroceryItem> _groceryItems = [
    GroceryItem(
      id: '1',
      name: 'Fresh Apples',
      category: 'Fruits',
      price: 2.99,
      imageUrl: 'https://images.unsplash.com/photo-1568702846914-96b305d2aaeb?w=400&h=300&fit=crop',
      description: 'Fresh red apples from local farm',
    ),
    GroceryItem(
      id: '2',
      name: 'Bananas',
      category: 'Fruits',
      price: 1.49,
      imageUrl: 'https://images.unsplash.com/photo-1571771894821-ce9b6c11b08e?w-400&h=300&fit=crop',
      description: 'Organic bananas',
    ),
    GroceryItem(
      id: '3',
      name: 'Carrots',
      category: 'Vegetables',
      price: 1.99,
      imageUrl: 'https://images.unsplash.com/photo-1598170845058-78132e1b46d1?w-400&h=300&fit=crop',
      description: 'Fresh carrots bundle',
    ),
    GroceryItem(
      id: '4',
      name: 'Milk',
      category: 'Dairy',
      price: 3.49,
      imageUrl: 'https://images.unsplash.com/photo-1563636619-e9143da7973b?w=400&h=300&fit=crop',
      description: 'Fresh whole milk 1L',
    ),
    GroceryItem(
      id: '5',
      name: 'Bread',
      category: 'Bakery',
      price: 2.49,
      imageUrl: 'https://images.unsplash.com/photo-1509440159596-0249088772ff?w-400&h=300&fit=crop',
      description: 'Whole wheat bread',
    ),
    GroceryItem(
      id: '6',
      name: 'Eggs',
      category: 'Dairy',
      price: 4.99,
      imageUrl: 'https://images.unsplash.com/photo-1582722872445-44dc5f7e3c8f?w-400&h=300&fit=crop',
      description: 'Free-range eggs (12 pieces)',
    ),
  ];

  final List<String> _categories = [
    'All',
    'Fruits',
    'Vegetables',
    'Dairy',
    'Bakery',
    'Beverages',
  ];

  String _selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    List<GroceryItem> filteredItems = _selectedCategory == 'All'
        ? _groceryItems
        : _groceryItems.where((item) => item.category == _selectedCategory).toList();

    return Column(
      children: [
        SizedBox(
          height: 50,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _categories.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: ChoiceChip(
                  label: Text(_categories[index]),
                  selected: _selectedCategory == _categories[index],
                  selectedColor: Colors.green,
                  onSelected: (selected) {
                    setState(() {
                      _selectedCategory = _categories[index];
                    });
                  },
                ),
              );
            },
          ),
        ),
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(10),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.7,
            ),
            itemCount: filteredItems.length,
            itemBuilder: (context, index) {
              return GroceryCard(
                item: filteredItems[index],
                onAddToCart: () {
                  _showAddedToCartSnackbar(filteredItems[index].name);
                },
              );
            },
          ),
        ),
      ],
    );
  }

  void _showAddedToCartSnackbar(String itemName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$itemName added to cart!'),
        duration: const Duration(seconds: 2),
        action: SnackBarAction(
          label: 'UNDO',
          textColor: Colors.white,
          onPressed: () {},
        ),
      ),
    );
  }
}