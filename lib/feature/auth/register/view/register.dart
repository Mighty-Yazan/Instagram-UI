import 'package:flutter/material.dart';
import 'package:youtube_explaination/feature/auth/login/view/login.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';
import '../provider/register_provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController usernameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final registerProvider = Provider.of<RegisterProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Login",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.deepPurple.shade400,
                Colors.purple.shade300,
                Colors.purple.shade700,
              ],
            ),
          ),
        ),
      ),
      // floatingActionButton: FloatingActionButton(onPressed: (){},),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Text(
                  "Welcome to our app!",
                  style: TextStyle(color: Colors.blue, fontSize: 35),
                ),
                SizedBox(height: 30),
                TextField(
                  controller: usernameController,
                  obscureText: true,
                  decoration: InputDecoration(
                    label: Text("Username"),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    icon: Icon(Icons.person),
                    hintText: "Jeff bozo",
                    iconColor: Colors.deepPurple,
                  ),
                ),
                SizedBox(height: 30),
                TextField(
                  controller: emailController,
                  decoration: InputDecoration(
                    label: Text("Email"),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    icon: Icon(Icons.email),
                    hintText: "yazan123456@gmail.com",
                    iconColor: Colors.deepPurple,
                  ),
                ),
                SizedBox(height: 30),
                TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    label: Text("Password"),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    icon: Icon(Icons.password),
                    hintText: "12345678",
                    iconColor: Colors.deepPurple,
                  ),
                ),
                SizedBox(height: 30),
                TextField(
                  controller: phoneController,
                  obscureText: true,
                  decoration: InputDecoration(
                    label: Text("Confirm Password"),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    icon: Icon(Icons.check),
                    hintText: "12345678",
                    iconColor: Colors.deepPurple,
                  ),
                ),
                SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () {
                    print("Email is: ${emailController.text}");
                    print("Password is: ${passwordController.text}");
                  },
                  child: Text("Sign Up!"),
                ),
                SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Already have an account?"),
                    registerProvider.isLoading
                        ? CircularProgressIndicator()
                        : ElevatedButton(
                      onPressed: () async {

                        registerProvider.Register(
                          phone: phoneController.text,
                          password: passwordController.text,
                          username: usernameController.text,
                          email: emailController.text
                        );
                      },
                      child: Text("login"),
                    ),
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
