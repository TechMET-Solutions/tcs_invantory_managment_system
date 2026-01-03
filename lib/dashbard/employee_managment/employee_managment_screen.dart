import 'package:flutter/material.dart';

class EmployeeManagmentScreen extends StatelessWidget {
  const EmployeeManagmentScreen({super.key});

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
                                child: AddEmployeePopup(),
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
        border: Border.all(color: const Color(0xFFFFA54A)),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// TOP ROW (Name + menu)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    _rowText("Name", "Sumit Pathak"),
                    SizedBox(height: 4),
                    _rowText("Email", "Sagar"),
                    SizedBox(height: 4),
                    _rowText("Mobile No.", "+91 9876543210"),
                    SizedBox(height: 4),
                    _rowText("Birthdate", "12/12/2000"),
                  ],
                ),
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: const [
                  Icon(Icons.more_vert),
                  SizedBox(height: 6),
                  _rowText("Salary", "₹ 10.xxx"),
                  SizedBox(height: 4),
                  _rowText("Expense", "₹ 10.xxx"),
                ],
              ),
            ],
          ),

          const SizedBox(height: 6),

          const _rowText("Commission", "9%"),

          const SizedBox(height: 10),

          /// BUTTONS
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              _chipButton("Rating"),
              const SizedBox(width: 8),
              _chipButton("Feedback"),
            ],
          ),
        ],
      ),
    );
  }
}

/// ---------- Helper Widgets ----------

class _rowText extends StatelessWidget {
  final String title;
  final String value;

  const _rowText(this.title, this.value);

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: const TextStyle(color: Colors.black),
        children: [
          TextSpan(
            text: "$title : ",
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
          TextSpan(text: value),
        ],
      ),
    );
  }
}

Widget _chipButton(String text) {
  return OutlinedButton(
    style: OutlinedButton.styleFrom(
      foregroundColor: Colors.orange,
      side: const BorderSide(color: Colors.orange),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
    ),
    onPressed: () {},
    child: Text(text),
  );
}

   Widget _outlineBtn(String title) {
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


class AddEmployeePopup extends StatefulWidget {
  const AddEmployeePopup({super.key});

  @override
  State<AddEmployeePopup> createState() => _AddEmployeePopupState();
}

class _AddEmployeePopupState extends State<AddEmployeePopup> {
  final TextEditingController birthDateCtrl = TextEditingController();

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
                  "Add Employee",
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

            _label("Password *"),
            TextField(
              obscureText: true,
              decoration: _inputDecoration(),
            ),

            _label("Commission (%) *"),
            TextField(
              keyboardType: TextInputType.number,
              decoration: _inputDecoration(),
            ),

            /// Birthdate
            _label("Birthdate *"),
            TextField(
              controller: birthDateCtrl,
              readOnly: true,
              decoration: _inputDecoration(
                suffix: const Icon(Icons.calendar_today),
              ),
              onTap: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(1970),
                  lastDate: DateTime.now(),
                );
                if (date != null) {
                  birthDateCtrl.text =
                      "${date.day}-${date.month}-${date.year}";
                }
              },
            ),

            _label("Salary *"),
            TextField(
              keyboardType: TextInputType.number,
              decoration: _inputDecoration(),
            ),

            _label("Expense *"),
            TextField(
              keyboardType: TextInputType.number,
              decoration: _inputDecoration(),
            ),

            _label("Advance Paid *"),
            TextField(
              keyboardType: TextInputType.number,
              decoration: _inputDecoration(),
            ),

            _label("Upload Aadhar Photo *"),
            TextField(
              readOnly: true,
              decoration: _inputDecoration(
                suffix: const Icon(Icons.upload),
              ),
              onTap: () {
                // pick aadhar image
              },
            ),

            _label("Upload Pancard Photo *"),
            TextField(
              readOnly: true,
              decoration: _inputDecoration(
                suffix: const Icon(Icons.upload),
              ),
              onTap: () {
                // pick pancard image
              },
            ),

            const SizedBox(height: 22),

            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 36, vertical: 12),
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
