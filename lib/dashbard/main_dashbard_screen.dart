import 'package:flutter/material.dart';
import 'package:tcs_invantory_managment_system/dashbard/brand_managment/brand_managment_screen.dart';
import 'package:tcs_invantory_managment_system/dashbard/category_managment/category_managment_screen.dart';
import 'package:tcs_invantory_managment_system/dashbard/customer_management/customer_management_screen.dart';
import 'package:tcs_invantory_managment_system/dashbard/employee_managment/employee_managment_screen.dart';
import 'package:tcs_invantory_managment_system/dashbard/quality_managment/quality_managment_screen.dart';

class HomeWithAnimatedDrawer extends StatefulWidget {
  const HomeWithAnimatedDrawer({super.key});

  @override
  State<HomeWithAnimatedDrawer> createState() => _HomeWithAnimatedDrawerState();
}

class _HomeWithAnimatedDrawerState extends State<HomeWithAnimatedDrawer>with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> slideAnim;
  late Animation<double> scaleAnim;
  late Animation<double> bottomAnim;  
  bool isOpen = false;
  String selectedPage = "Dashboard";

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );

    slideAnim = Tween<double>(begin: -270, end: 0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    scaleAnim = Tween<double>(begin: 1.0, end: 0.92).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    bottomAnim = Tween<double>(begin: 60, end: 0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutBack,
      ),
    );
  }

  void toggleDrawer() {
    if (isOpen) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
    setState(() => isOpen = !isOpen);
  }

  void selectPage(String pageName) {
    setState(() {
      selectedPage = pageName;
      toggleDrawer(); // Close drawer after selecting
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          /// ---------------- DRAWER ----------------
          AnimatedBuilder(
            animation: _controller,
            builder: (_, __) {
              return Transform.translate(
                offset: Offset(slideAnim.value, bottomAnim.value),
                child: AnimatedDrawerWidget(
                  isOpen: isOpen,
                  selectedPage: selectedPage,
                  onPageSelected: selectPage,
                ),
              );
            },
          ),

          /// ---------------- MAIN SCREEN ----------------
          AnimatedBuilder(
            animation: _controller,
            builder: (_, __) {
              return Transform.scale(
                scale: scaleAnim.value,
                child: Transform.translate(
                  offset: Offset(isOpen ? 260 : 0, isOpen ? 20 : 0),
                  child: GestureDetector(
                    onTap: () {
                      if (isOpen) toggleDrawer();
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(isOpen ? 22 : 0),
                      child: MainScreenWidget(
                        isDrawerOpen: isOpen,
                        onMenuPressed: toggleDrawer,
                        selectedPage: selectedPage,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class MainScreenWidget extends StatelessWidget {
  final bool isDrawerOpen;
  final VoidCallback onMenuPressed;
  final String selectedPage;

  const MainScreenWidget({
    super.key,
    required this.isDrawerOpen,
    required this.onMenuPressed,
    required this.selectedPage,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFA54A),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFA54A),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.black),
          onPressed: onMenuPressed,
        ),
        title: Text(
          selectedPage, // Show selected page as title
          style: const TextStyle(color: Colors.black),
        ),
      ),
      body: _buildPageContent(selectedPage),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.black,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildPageContent(String page) {
    switch (page) {
      case "Dashboard":
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.dashboard, size: 80, color: Colors.black),
              const SizedBox(height: 20),
              Text(
                "Dashboard",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                "Welcome to Dashboard",
                style: TextStyle(fontSize: 16),
              ),
            ],
          ),
        );

      case "Customer Management":
        return CustomerManagementScreen();

      case "Employee Registration":
        return EmployeeManagmentScreen();

      case "Quality Management":
        return QualityManagementScreen();

      case "Category Management":
        return CategoryManagmentScreen();
      case "Brand Management":
        return BrandManagementScreen();

      case "Product Management":
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.inventory, size: 80, color: Colors.black),
              const SizedBox(height: 20),
              Text(
                "Product Management",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        );

      case "Inventory":
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.store, size: 80, color: Colors.black),
              const SizedBox(height: 20),
              Text(
                "Inventory Management",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              _buildInfoCard("Total Products: 245", Icons.inventory),
              _buildInfoCard("Low Stock: 12", Icons.warning),
              _buildInfoCard("Out of Stock: 5", Icons.block),
            ],
          ),
        );

      case "Quotation":
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.request_quote, size: 80, color: Colors.black),
              const SizedBox(height: 20),
              Text(
                "Quotation System",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        );

      case "Delivery Challan":
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.local_shipping, size: 80, color: Colors.black),
              const SizedBox(height: 20),
              Text(
                "Delivery Challan",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        );

      case "Reports":
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.bar_chart, size: 80, color: Colors.black),
              const SizedBox(height: 20),
              Text(
                "Reports & Analytics",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              _buildInfoCard("Sales Report", Icons.trending_up),
              _buildInfoCard("Inventory Report", Icons.assessment),
              _buildInfoCard("Customer Report", Icons.pie_chart),
            ],
          ),
        );

      case "Order Book":
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.book, size: 80, color: Colors.black),
              const SizedBox(height: 20),
              Text(
                "Order Book",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        );

      default:
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                selectedPage,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              const Text(
                "Page content will be displayed here",
                style: TextStyle(fontSize: 16),
              ),
            ],
          ),
        );
    }
  }

  Widget _buildInfoCard(String text, IconData icon) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: ListTile(
        leading: Icon(icon, color: Colors.black),
        title: Text(text),
        trailing: const Icon(Icons.arrow_forward),
      ),
    );
  }
}

class AnimatedDrawerWidget extends StatelessWidget {
  final bool isOpen;
  final String selectedPage;
  final Function(String) onPageSelected;

  const AnimatedDrawerWidget({
    super.key,
    required this.isOpen,
    required this.selectedPage,
    required this.onPageSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          bottomRight: Radius.circular(60),
        ),
        child: Container(
          width: 270,
          height: double.infinity,
          color: const Color(0xFF121212),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              _buildHeader(),
              const SizedBox(height: 30),

              // Menu Items
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      _drawerItem(Icons.dashboard, "Dashboard"),
                      _drawerItem(Icons.people, "Customer Management"),
                      _drawerItem(Icons.person_add, "Employee Registration"),
                      _drawerItem(Icons.verified, "Quality Management"),
                      _drawerItem(Icons.category, "Category Management"),
                      _drawerItem(Icons.branding_watermark, "Brand Management"),
                      _drawerItem(Icons.inventory, "Product Management"),
                      _drawerItem(Icons.store, "Inventory"),
                      _drawerItem(Icons.request_quote, "Quotation"),
                      _drawerItem(Icons.local_shipping, "Delivery Challan"),
                      _drawerItem(Icons.bar_chart, "Reports"),
                      _drawerItem(Icons.book, "Order Book"),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children:[
        Icon(Icons.circle, color: Colors.orange, size: 26),
        SizedBox(width: 10),
        Text(
          "Ceramic Studio",
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _drawerItem(IconData icon, String title) {
    bool isSelected = selectedPage == title;

    return GestureDetector(
      onTap: () => onPageSelected(title),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.orange.withOpacity(0.3) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
          child: Row(
            children: [
              Icon(
                icon,
                color: isSelected ? Colors.orange : Colors.white,
                size: 20,
              ),
              const SizedBox(width: 15),
              Text(
                title,
                style: TextStyle(
                  color: isSelected ? Colors.orange : Colors.white,
                  fontSize: 15,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
              const Spacer(),
              if (isSelected)
                const Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.orange,
                  size: 14,
                ),
            ],
          ),
        ),
      ),
    );
  }
}