import 'package:flutter/material.dart';
import 'package:login_mendoza/Login.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<RegisterPage> {

  final TextEditingController _fullnameController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  final TextEditingController _genderController = TextEditingController();
  final TextEditingController _civilStatusController = TextEditingController();
  final TextEditingController _birthdateController = TextEditingController();

  void _register (){
    if (_fullnameController.text.isEmpty ||
        _usernameController.text.isEmpty ||
        _passwordController.text.isEmpty ||
        _confirmPasswordController.text.isEmpty ||
        _genderController.text.isEmpty ||
        _civilStatusController.text.isEmpty ||
        _birthdateController.text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please fill in all fields')),
          );
          return;
        }
        if (_passwordController.text != _confirmPasswordController.text) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Passwords do not match')),
            );
            return;
        }
        Navigator.push(context,
        MaterialPageRoute(builder: (context) => const LoginPage()
        ),
      );
      }

      InputDecoration _inputDecoration(String label, IconData icon) {
        return InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        );
      }

  Widget build(BuildContext context) {
     resizeToAvoidBottomInset: true;
       return Scaffold(
        appBar: AppBar(
          title: const Text('Mendoza Activity 4 - Register'),
        ),
        body: Center(
          child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: _fullnameController,
                decoration: _inputDecoration('Full Name', Icons.person),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _usernameController,
                decoration: _inputDecoration('Username', Icons.account_circle),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _passwordController,
                decoration: _inputDecoration('Password', Icons.lock),
                obscureText: true,
              ), 
              const SizedBox(height: 15),
              TextField(  
                controller: _confirmPasswordController,
                decoration: _inputDecoration('Confirm Password', Icons.lock),
                obscureText: true,
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _genderController,
                decoration: _inputDecoration('Gender', Icons.wc),
              ), 
              const SizedBox(height: 15),
              TextField(
                controller: _civilStatusController,
                decoration: _inputDecoration('Civil Status', Icons.info),
              ),  
              const SizedBox(height: 15),
              TextField(
                controller: _birthdateController,
                decoration: _inputDecoration('Birthdate', Icons.cake),
                onTap: () async {
                  DateTime? pickedDate = await showDatePicker(
                    context: context,
                    initialDate: DateTime(2025),
                    firstDate: DateTime(2000),
                    lastDate: DateTime.now(),
                  );
                  if (pickedDate != null) {
                    setState(() {
                      _birthdateController.text =
                          "${pickedDate.year}-${pickedDate.month}-${pickedDate.day}";
                    });
                  }
                },
              ),
              const SizedBox(height: 25),

              ElevatedButton(onPressed: _register,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.lightBlue,
                  minimumSize: const Size.fromHeight(50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Register',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              ),
            ] 
          )
        )
        )
       );

      }
}