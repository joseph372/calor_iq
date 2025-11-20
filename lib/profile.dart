import 'package:calor_iq/homepage.dart';
import 'package:flutter/material.dart';
void main() {
  runApp(
    const MaterialApp(debugShowCheckedModeBanner: false, home: ProfileScreen()),
  );
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController ageController = TextEditingController();
  final TextEditingController weightController = TextEditingController();
  final TextEditingController heightController = TextEditingController();

  String? selectedGoal;

  @override
  Widget build(BuildContext context) {
    // this icon button is for close icons
    var iconButton = IconButton(
      icon: const Icon(Icons.close),
      onPressed: () {
        // Handle close button press
      },
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),

          // single child scrollview allow multiple widget like text image inputs and so on , it like a wrapper
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top close icon
                  Align(alignment: Alignment.topLeft, child: iconButton),

                  const SizedBox(height: 10),
                  const Center(
                    child: Text(
                      "Your Profile",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  const Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.circle, size: 10, color: Colors.green),
                        SizedBox(width: 5),
                        Icon(
                          Icons.circle_outlined,
                          size: 10,
                          color: Colors.grey,
                        ),
                        SizedBox(width: 5),
                        Icon(
                          Icons.circle_outlined,
                          size: 10,
                          color: Colors.grey,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),
                  const Text(
                    "Tell us about yourself",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),

                  const SizedBox(height: 20),

                  // Age
                  // we add .number so that your keyboard can dsiplay the number when selected
                  TextFormField(
                    controller: ageController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Age",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your age';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 16),

                  // Weight
                  TextFormField(
                    controller: weightController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Weight (kg)",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your weight';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 16),

                  // Height
                  TextFormField(
                    controller: heightController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Height (cm)",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your height';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 25),
                  const Text(
                    "Weight Goal",
                   style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),

                  const SizedBox(height: 12),

                  Wrap(
                    spacing: 10,
                    children: [
                      ChoiceChip(
                        label: const Text("Lose Weight"),
                        selected: selectedGoal == "Lose Weight",
                        onSelected: (bool selected) {
                          setState(() {
                            selectedGoal = selected ? "Lose Weight" : null;
                          });
                        },
                      ),
                      ChoiceChip(
                        label: const Text("Maintain Weight"),
                        selected: selectedGoal == "Maintain Weight",
                        onSelected: (bool selected) {
                          setState(() {
                            selectedGoal = selected ? "Maintain Weight" : null;
                          });
                        },
                      ),
                      ChoiceChip(
                        label: const Text("Gain Weight"),
                        selected: selectedGoal == "Gain Weight",
                        onSelected: (bool selected) {
                          setState(() {
                            selectedGoal = selected ? "Gain Weight" : null;
                          });
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.tealAccent[700],
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Homepage()),
                        );
                      },
                      child: const Text(
                        "Next",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
