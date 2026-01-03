import 'package:flutter/material.dart';

class CustomerManagementScreen extends StatelessWidget {
  const CustomerManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            /// ---------------- APP BAR ----------------
            Container(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
              decoration: const BoxDecoration(
                color: Color(0xFFFFA54A),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(28),
                  bottomRight: Radius.circular(28),
                ),
              ),
              child: Column(
                children: [
 
                  const SizedBox(height: 14),

                  /// Search Row
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 42,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.search, size: 20, color: Colors.grey),
                              SizedBox(width: 8),
                              Text(
                                "Search..",
                                style: TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      InkWell(
                        onTap: () {
                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            builder: (context) {
                              return Dialog(
                                backgroundColor: Colors.transparent,
                                insetPadding: const EdgeInsets.all(16),
                                child: AddCustomerPopup(),
                              );
                            },
                          );
                        },
                        child: Container(
                          height: 42,
                          width: 42,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.white),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.add, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            /// ---------------- LIST ----------------
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: 4,
                itemBuilder: (_, index) {
                  return const CustomerCard();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CustomerCard extends StatelessWidget {
  const CustomerCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xFFFFA54A)),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Top row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Customer :  Sumit Pathak",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              Row(
                children: [
                  const Text("Status : "),
                  Switch(
                    value: true,
                    onChanged: (_) {},
                    activeColor: Colors.green,
                  ),
                  const Icon(Icons.more_vert),
                ],
              ),
            ],
          ),

          const SizedBox(height: 6),
          const Text("Employee :  Sagar"),
          const SizedBox(height: 4),
          const Text("Mobile No. :  +91 9876543210"),
          const SizedBox(height: 4),
          const Text("Architect :  Architect 2"),
          const SizedBox(height: 6),

          const Text(
            "Next Follow Up :  2025-12-15 18:30",
            style: TextStyle(fontWeight: FontWeight.w600),
          ),

          const SizedBox(height: 10),

          /// Buttons
          Row(
            children: [
              _outlineBtn("History"),
              const SizedBox(width: 10),
              _outlineBtn("Follow Up"),
            ],
          ),
        ],
      ),
    );
  }

  static Widget _outlineBtn(String title) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xFFFFA54A)),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        title,
        style: const TextStyle(
          color: Color(0xFFFFA54A),
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class AddCustomerPopup extends StatefulWidget {
  const AddCustomerPopup({super.key});

  @override
  State<AddCustomerPopup> createState() => _AddCustomerPopupState();
}

class _AddCustomerPopupState extends State<AddCustomerPopup> {
  final TextEditingController dateController = TextEditingController();

  InputDecoration _inputDecoration({Widget? suffix}) {
    return InputDecoration(
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Colors.orange),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Colors.orange),
      ),
      suffixIcon: suffix,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 420),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF4EC),
        borderRadius: BorderRadius.circular(18),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Header
            Row(
              children: [
                const Icon(Icons.person_add, color: Colors.orange),
                const SizedBox(width: 8),
                const Text(
                  "Add Customer",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                InkWell(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(Icons.close, color: Colors.red),
                ),
              ],
            ),

            const SizedBox(height: 16),

            _label("First Name *"),
            TextField(decoration: _inputDecoration()),

            _label("Last Name *"),
            TextField(decoration: _inputDecoration()),

            _label("Mobile No *"),
            TextField(
              keyboardType: TextInputType.phone,
              decoration: _inputDecoration(),
            ),

            _label("Email *"),
            TextField(
              keyboardType: TextInputType.emailAddress,
              decoration: _inputDecoration(),
            ),

            _label("Select Employee *"),
            DropdownButtonFormField(
              decoration: _inputDecoration(),
              items: const [
                DropdownMenuItem(value: "1", child: Text("Employee 1")),
                DropdownMenuItem(value: "2", child: Text("Employee 2")),
              ],
              onChanged: (v) {},
            ),

            _label("Select Architect *"),
            DropdownButtonFormField(
              decoration: _inputDecoration(),
              items: const [
                DropdownMenuItem(value: "1", child: Text("Architect 1")),
                DropdownMenuItem(value: "2", child: Text("Architect 2")),
              ],
              onChanged: (v) {},
            ),

            _label("User Type *"),
            DropdownButtonFormField(
              decoration: _inputDecoration(),
              items: const [
                DropdownMenuItem(value: "Customer", child: Text("Customer")),
                DropdownMenuItem(value: "Dealer", child: Text("Dealer")),
              ],
              onChanged: (v) {},
            ),

            /// ✅ Date field FIXED
            _label("Date *"),
            TextField(
              controller: dateController,
              readOnly: true,
              decoration: _inputDecoration(
                suffix: const Icon(Icons.calendar_today),
              ),
              onTap: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                );

                if (picked != null) {
                  dateController.text =
                      "${picked.day}-${picked.month}-${picked.year}";
                }
              },
            ),

            _label("Follow-Up Response *"),
            TextField(decoration: _inputDecoration()),

            _label("Notes"),
            TextField(maxLines: 3, decoration: _inputDecoration()),

            const SizedBox(height: 20),
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  "Save",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 6),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
    );
  }
}
