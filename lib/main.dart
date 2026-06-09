import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProfileEntryScreen(),
    );
  }
}

class ProfileEntryScreen extends StatefulWidget {
  @override
  State<ProfileEntryScreen> createState() => _ProfileEntryScreenState();
}

class _ProfileEntryScreenState extends State<ProfileEntryScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();

  final TextEditingController ageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Please Setup Your Profile")),

      body: Padding(
        padding: const EdgeInsets.all(20),


        child: Form(
          key: _formKey,

          child: Column(
            children: [
              TextFormField(
                controller: nameController,

                decoration: const InputDecoration(
                  labelText: "Your Full Name",
                  prefixIcon: Icon(Icons.emoji_people),
                  border: OutlineInputBorder(),
                ),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter your full name";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: ageController,

                keyboardType: TextInputType.number,

                decoration: const InputDecoration(
                  labelText: "Your Age",
                  prefixIcon: Icon(Icons.calendar_month),
                  border: OutlineInputBorder(),
                ),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter your age";
                  }

                  if (int.tryParse(value) == null) {
                    return "The age must be numeric";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 25),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Navigator.push(
                      context,

                      MaterialPageRoute(
                        builder: (context) => ProfileScreen(
                          name: nameController.text,
                          age: ageController.text,
                        ),
                      ),
                    );
                  }
                },

                child: const Text("Save & Continue"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  final String name;
  final String age;

  const ProfileScreen({super.key, required this.name, required this.age});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Your Profile")),

      body: Center(
        child: Card(
          elevation: 5,

          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              mainAxisSize: MainAxisSize.min,

              children: [
                const Icon(Icons.account_circle_rounded, size: 80),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    const Text(
                      "Name: ",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),

                    Text(name),
                  ],
                ),

                const SizedBox(height: 11),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    const Text(
                      "Age: ",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),

                    Text(age),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
