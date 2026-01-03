import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';

class CategoryManagmentScreen extends ConsumerStatefulWidget {
  const CategoryManagmentScreen({super.key});

  @override
  ConsumerState<CategoryManagmentScreen> createState() => _CategoryManagmentScreenState();
}
class _CategoryManagmentScreenState extends ConsumerState<CategoryManagmentScreen> {

  void showAddCategoryPopup(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (_) => const Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.all(16),
      child: AddCategoryPopup(),
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          /// 🔶 Top Bar (Search + Add)
          Container(
            padding: const EdgeInsets.all(14),
            decoration: const BoxDecoration(
              color: Color(0xFFFFA54A),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 44,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.search, color: Colors.grey),
                        SizedBox(width: 8),
                        Text(
                          "Search..",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                InkWell(
                  onTap: (){
                    showAddCategoryPopup(context);
                  },
                  child: Container(
                    height: 44,
                    width: 44,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.add, color: Colors.orange),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          /// 🔶 Grid Cards
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: GridView.builder(
                itemCount: 8,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.25,
                ),
                itemBuilder: (context, index) {
                  return const CategoryCard();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
class CategoryCard extends ConsumerStatefulWidget {
  const CategoryCard({super.key});

  @override
  ConsumerState<CategoryCard> createState() => _CategoryCardState();
}
class _CategoryCardState extends ConsumerState<CategoryCard> {
    void showAddCategoryPopup(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (_) => const Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.all(16),
      child: AddCategoryPopup(),
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFFFA54A)),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Top row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "Category : Sagar Gupta",
                style: TextStyle(fontWeight: FontWeight.w600,fontSize: 12),
              ),
              Icon(Icons.more_vert),
            ],
          ),

          const SizedBox(height: 8),

          /// Status row
          Row(
            children: [
              const Text("Status : "),
              Switch(
                value: true,
                onChanged: (v) {},
                activeColor: Colors.green,
              ),
            ],
          ),

          const Spacer(),

          /// Bottom icons
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children:  [
              InkWell(
                onTap: (){
showAddCategoryPopup(context);
                },
                child: Icon(Icons.edit, size: 20)),
              SizedBox(width: 10),
              Icon(Icons.delete, size: 20, color: Colors.red),
            ],
          ),
        ],
      ),
    );
  }
}


class AddCategoryPopup extends StatefulWidget {
  const AddCategoryPopup({super.key});

  @override
  State<AddCategoryPopup> createState() => _AddCategoryPopupState();
}

class _AddCategoryPopupState extends State<AddCategoryPopup> {
  String? selectedValue;

  InputDecoration _decoration() {
    return InputDecoration(
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.orange),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.orange),
      ),
    );
  }
  void showAddCategoryPopup(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (_) => const Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.all(16),
      child: AddCategoryPopup(),
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 360,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF4EC),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Header
          Row(
            children: [
              const Icon(Icons.add_circle, color: Colors.orange),
              const SizedBox(width: 8),
              const Text(
                "Add New Category",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              InkWell(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.close, color: Colors.red),
              ),
            ],
          ),

          const SizedBox(height: 20),

          /// Category Name
          TextField(
            decoration: _decoration().copyWith(
              hintText: "Category Name",
            ),
          ),

          const SizedBox(height: 14),

          /// Dropdown
          DropdownButtonFormField<String>(
            decoration: _decoration(),
            hint: const Text("Text"),
            value: selectedValue,
            items: const [
              DropdownMenuItem(value: "A", child: Text("Option A")),
              DropdownMenuItem(value: "B", child: Text("Option B")),
            ],
            onChanged: (v) {
              setState(() => selectedValue = v);
            },
          ),

          const SizedBox(height: 20),

          /// Save Button
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 34, vertical: 12),
              ),
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(
                "Save",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
