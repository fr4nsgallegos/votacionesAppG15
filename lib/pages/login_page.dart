import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:votacionesappg15/services/auth_service.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    bool _isLoading = false;
    String? _errorMessage;

    Future<void> _signInWithGoogle() async {
      setState(() {
        _isLoading = true;
        _errorMessage = null;
      });
      try {
        await AuthService.instance.signInWithGoogle();
      } on FirebaseAuthException catch (error) {
        print(error);
      } on GoogleSignInException catch (error) {
        print(error);
      } catch (e) {
      } finally {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
      }
    }

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: emailController,
                decoration: InputDecoration(labelText: "Correo"),
              ),
              TextField(
                controller: passwordController,
                decoration: InputDecoration(labelText: "Contraseña"),
              ),
              SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {
                  AuthService.instance.registerWithEmailAndPassword(
                    emailController.text,
                    passwordController.text,
                    context,
                  );
                },
                child: Text("Crear cuenta"),
              ),
              ElevatedButton(
                onPressed: () {
                  AuthService.instance.loginWithEmailAndPassword(
                    emailController.text,
                    passwordController.text,
                    context,
                  );
                },
                child: Text("Iniciar sesión"),
              ),
              ElevatedButton(
                onPressed: () {
                  _isLoading ? null : _signInWithGoogle();
                },
                child: Text(
                  _isLoading ? "Ingresando....." : "Iniciar con google",
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
