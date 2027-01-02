
import 'package:flutter/material.dart';
import 'home_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {

  final TextEditingController nameController =
      TextEditingController();

  final TextEditingController emailController =
      TextEditingController();

  final TextEditingController phoneController =
      TextEditingController();

  final TextEditingController passwordController =
      TextEditingController();

  final TextEditingController confirmPasswordController =
      TextEditingController();

  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;
  String? selectedCountry;
String? selectedGender;
DateTime? selectedDate;
  bool isValidEmail(String email) {
  return RegExp(
    r'^[\w.-]+@[\w.-]+\.[a-zA-Z]{2,}$',
  ).hasMatch(email);
}

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
  return Scaffold(
  backgroundColor: const Color(0xFFFFF5F7),

 body: SafeArea(
  child: SingleChildScrollView(
  child: Padding(
 padding: const EdgeInsets.all(24),

 child: Column(
 crossAxisAlignment: CrossAxisAlignment.start,
  children: [

 const SizedBox(height: 40),

 const Center(
 child: Text(
 'BLUSHORA',
  style: TextStyle(
  fontSize: 30,
 fontWeight: FontWeight.bold,
  color: Color(0xFFB76E79),
  ),
      ),
                ),
  const SizedBox(height: 40),

  const Text(
 'Create Account',
 style: TextStyle(
 fontSize: 27,
 fontWeight: FontWeight.bold,
 ),
                ),

   const SizedBox(height: 30),

const Text('Full Name'),
 const SizedBox(height: 10),

                TextFormField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    hintText: 'Enter your full name',
                    prefixIcon: Icon(Icons.person_outline),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 20),

                const Text('Email Address'),
                const SizedBox(height: 10),

                TextFormField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    hintText: 'Enter your email address',
                    prefixIcon: Icon(Icons.email_outlined),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(),
                  ),
                ),

                const SizedBox(height: 25),
const Text('Phone Number'),
const SizedBox(height: 10),

TextFormField(
  controller: phoneController,
  keyboardType: TextInputType.phone,
  decoration: const InputDecoration(
    hintText: 'Enter your phone number',
    prefixIcon: Icon(Icons.phone_outlined),
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(),
  ),
),

const SizedBox(height: 25),

const Text('Country'),
const SizedBox(height: 10),

DropdownButtonFormField<String>(
  decoration: const InputDecoration(
    hintText: 'Select your country',
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(),
  ),
  initialValue: selectedCountry,
  items: ['India', 'UAE', 'USA', 'UK']
      .map((country) {
    return DropdownMenuItem<String>(
      value: country,
      child: Text(country),
    );
  }).toList(),
  onChanged: (value) {
    setState(() {
      selectedCountry = value;
    });
  },
),

const SizedBox(height: 25),
// Gender Section
const Text('Gender'),
const SizedBox(height: 10),

RadioListTile<String>(
  title: const Text('Male'),
  value: 'Male',
  groupValue: selectedGender,
  onChanged: (value) {
    setState(() {
      selectedGender = value;
    });
  },
),

RadioListTile<String>(
  title: const Text('Female'),
  value: 'Female',
  groupValue: selectedGender,
  onChanged: (value) {
    setState(() {
      selectedGender = value;
    });
  },
),

RadioListTile<String>(
  title: const Text('Other'),
  value: 'Other',
  groupValue: selectedGender,
  onChanged: (value) {
    setState(() {
      selectedGender = value;
    });
  },
),

const SizedBox(height: 20),

// Date Picker Section
const Text('Date of Birth'),
const SizedBox(height: 10),

InkWell(
  onTap: () async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime(2005, 1, 1),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null) {
      setState(() {
        selectedDate = pickedDate;
      });
    }
  },
  child: InputDecorator(
    decoration: const InputDecoration(
      hintText: 'Select your date of birth',
      prefixIcon: Icon(Icons.calendar_today),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(),
    ),
    child: Text(
      selectedDate == null
          ? 'Select your date of birth'
          : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
    ),
  ),
),

const SizedBox(height: 25),
const Text('Password'),
const SizedBox(height: 10),

TextFormField(
  controller: passwordController,
  obscureText: !isPasswordVisible,
  decoration: InputDecoration(
    hintText: 'Enter your password',
    prefixIcon: const Icon(Icons.lock_outline),
    suffixIcon: IconButton(
      icon: Icon(
        isPasswordVisible
            ? Icons.visibility
            : Icons.visibility_off,
      ),
      onPressed: () {
        setState(() {
          isPasswordVisible = !isPasswordVisible;
        });
      },
    ),
    filled: true,
    fillColor: Colors.white,
    border: const OutlineInputBorder(),
  ),
),

const SizedBox(height: 25),

const Text('Confirm Password'),
const SizedBox(height: 10),

TextFormField(
  controller: confirmPasswordController,
  obscureText: !isConfirmPasswordVisible,
  decoration: InputDecoration(
    hintText: 'Confirm your password',
    prefixIcon: const Icon(Icons.lock_outline),
    suffixIcon: IconButton(
      icon: Icon(
        isConfirmPasswordVisible
            ? Icons.visibility
            : Icons.visibility_off,
      ),
      onPressed: () {
        setState(() {
          isConfirmPasswordVisible =
              !isConfirmPasswordVisible;
        });
      },
    ),
    filled: true,
    fillColor: Colors.white,
    border: const OutlineInputBorder(),
  ),
),

const SizedBox(height: 25),

SizedBox(
  width: double.infinity,
  child: ElevatedButton(
    onPressed: () {
      if (nameController.text.isEmpty ||
          emailController.text.isEmpty ||
          phoneController.text.isEmpty ||
          passwordController.text.isEmpty ||
          confirmPasswordController.text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Please fill all fields'),
          ),
        );
        return;
      }

      if (passwordController.text !=
          confirmPasswordController.text) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Passwords do not match'),
          ),
        );
        return;
      }

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const HomeScreen(),
        ),
      );
    },
    child: const Text('Sign Up'),
  ),
),

const SizedBox(height: 20),
],
),
),
),
),
);
}
}
