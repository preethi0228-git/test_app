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
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.system,
      home: const RegistrationForm(),
    );
  }
}

/////// REGISTRATION ///////

class RegistrationForm extends StatefulWidget {
  const RegistrationForm({super.key});

  @override
  State<RegistrationForm> createState() => _RegistrationFormState();
}

class _RegistrationFormState extends State<RegistrationForm> {
  final _formKey = GlobalKey<FormState>();

  bool _obscurePassword = true;

  String gender = "Male";
  String country = "Select Country";

  DateTime? selectedDate;

  final List<String> countries = [
    "Select Country",
    "India",
    "USA",
    "UK",
    "Canada"
  ];

  Future<void> pickDate() async {
    DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (date != null) {
      setState(() => selectedDate = date);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Join the Binge Club 🍿")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: ListView(
            children: [

              Text("Create your profile 🎬",
                  style: Theme.of(context).textTheme.titleLarge),

              const SizedBox(height: 20),

              /// NAME
              TextFormField(
                decoration: const InputDecoration(labelText: "Full Name"),
              ),

              const SizedBox(height: 10),

              /// PHONE
              TextFormField(
                decoration: const InputDecoration(labelText: "Phone Number"),
                keyboardType: TextInputType.phone,
                validator: (v) {
                  if (v == null || v.isEmpty) return "Phone required";
                  if (v.length < 10) return "Enter valid number";
                  return null;
                },
              ),

              const SizedBox(height: 10),

              /// EMAIL
              TextFormField(
                decoration: const InputDecoration(labelText: "Email"),
                validator: (v) {
                  if (v == null || v.isEmpty) return "Email required";
                  if (!v.contains("@")) return "Invalid email";
                  return null;
                },
              ),

              const SizedBox(height: 10),

              /// PASSWORD
              TextFormField(
                obscureText: _obscurePassword,
                decoration: InputDecoration(
                  labelText: "Password",
                  suffixIcon: Semantics(
                    label: _obscurePassword
                        ? "Show password"
                        : "Hide password",
                    button: true,
                    child: IconButton(
                      tooltip: _obscurePassword
                          ? "Show password"
                          : "Hide password",
                      icon: Icon(_obscurePassword
                          ? Icons.visibility
                          : Icons.visibility_off),
                      onPressed: () {
                        setState(() =>
                            _obscurePassword = !_obscurePassword);
                      },
                    ),
                  ),
                ),
                validator: (v) {
                  if (v == null || v.isEmpty) return "Password required";
                  if (v.length < 6) return "Min 6 characters";
                  return null;
                },
              ),

              const SizedBox(height: 10),

              /// DOB
              ListTile(
                title: Text(selectedDate == null
                    ? "Select Date of Birth"
                    : "DOB: ${selectedDate!.toLocal()}".split(' ')[0]),
                trailing: const Icon(Icons.calendar_today),
                onTap: pickDate,
              ),

              const SizedBox(height: 10),

              /// AGE (18+ VALIDATION)
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Age",
                  helperText: "Must be 18 or above",
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Age required";
                  }

                  final age = int.tryParse(value);

                  if (age == null) {
                    return "Enter valid number";
                  }

                  if (age < 18) {
                    return "You must be 18+";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 10),

              /// GENDER
              const Text("Gender"),
              RadioListTile(
                value: "Male",
                groupValue: gender,
                title: const Text("Male"),
                onChanged: (v) => setState(() => gender = v.toString()),
              ),
              RadioListTile(
                value: "Female",
                groupValue: gender,
                title: const Text("Female"),
                onChanged: (v) => setState(() => gender = v.toString()),
              ),

              const SizedBox(height: 10),

              /// COUNTRY
              DropdownButtonFormField<String>(
                value: country,
                items: countries
                    .map((c) =>
                        DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (v) => setState(() => country = v!),
                decoration: const InputDecoration(labelText: "Country"),
                validator: (value) {
                  if (value == "Select Country") {
                    return "Please select a country";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const HomePage(),
                      ),
                    );
                  }
                },
                child: const Text("Continue 🚀"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/////// HOME PAGE ///////

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedPlatform = "Netflix";

  final platforms = ["Netflix", "Amazon Prime", "Disney+ Hotstar"];

  final data = {
    "Netflix": ["Stranger Things", "Wednesday", "Dark"],
    "Amazon Prime": ["The Boys", "Mirzapur", "Reacher"],
    "Disney+ Hotstar": ["Loki", "Avengers", "MS Dhoni"],
  };

  final descriptions = {
    "Netflix":
        "Netflix is a global streaming platform offering a wide variety of TV shows, movies, anime, and documentaries. It is famous for originals like Stranger Things. Great for binge watching with smart recommendations.",
    "Amazon Prime":
        "Amazon Prime Video provides a mix of movies, series, and exclusive originals like The Boys. It also offers regional content and latest rentals.",
    "Disney+ Hotstar":
        "Disney+ Hotstar streams Disney, Marvel, and Indian content. Known for Loki and live sports streaming. Perfect for family entertainment.",
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Browse Shows 🎬")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text("Select Platform",
                style: Theme.of(context).textTheme.titleMedium),

            const SizedBox(height: 10),

            SizedBox(
              height: 60,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: platforms.map((p) {
                  final isSelected = p == selectedPlatform;

                  return GestureDetector(
                    onTap: () {
                      setState(() => selectedPlatform = p);
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 10),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Theme.of(context).colorScheme.primary
                            : Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: Text(
                          p,
                          style: TextStyle(
                            color:
                                isSelected ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 20),

            Text(descriptions[selectedPlatform]!),

            const SizedBox(height: 20),

            Text("Movies",
                style: Theme.of(context).textTheme.titleMedium),

            const SizedBox(height: 10),

            ...data[selectedPlatform]!.map((movie) {
              return ListTile(
                title: Text(movie),
                trailing: const Icon(Icons.arrow_forward),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ReviewPage(movie: movie),
                    ),
                  );
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}

/////// REVIEW PAGE ///////

class ReviewPage extends StatefulWidget {
  final String movie;
  const ReviewPage({super.key, required this.movie});

  @override
  State<ReviewPage> createState() => _ReviewPageState();
}

class _ReviewPageState extends State<ReviewPage> {
  final controller = TextEditingController();
  double rating = 3;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.movie)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            Text("Rating: ${rating.toInt()} ⭐"),
            Slider(
              value: rating,
              min: 1,
              max: 5,
              divisions: 4,
              onChanged: (v) => setState(() => rating = v),
            ),

            const SizedBox(height: 10),

            const Text("Write your review"),

            TextField(
              controller: controller,
              maxLength: 150,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                        "Review submitted ⭐ ${rating.toInt()}"),
                  ),
                );
                Navigator.pop(context);
              },
              child: const Text("Submit"),
            )
          ],
        ),
      ),
    );
  }
}