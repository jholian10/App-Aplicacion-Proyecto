import 'package:flutter/material.dart';

class RegistroView extends StatelessWidget {
  const RegistroView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 1, 122, 116),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [

                  /// TITULO
                  const Text(
                    "Crear Cuenta",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    "Regístrate para continuar",
                    style: TextStyle(
                      color: Colors.black54,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 40),

                  /// INPUT NOMBRE
                  _inputField(
                    icon: Icons.person_outline,
                    hint: "Nombre",
                  ),

                  const SizedBox(height: 20),

                  /// INPUT CORREO
                  _inputField(
                    icon: Icons.email_outlined,
                    hint: "Correo electrónico",
                  ),

                  const SizedBox(height: 20),

                  /// INPUT PASSWORD
                  _inputField(
                    icon: Icons.lock_outline,
                    hint: "Contraseña",
                    isPassword: true,
                  ),

                  const SizedBox(height: 35),

                  /// BOTON
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(221, 0, 0, 0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        elevation: 3,
                      ),
                      child: const Text(
                        "Registrarse",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// TEXTO LOGIN
Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    const Text(
      "¿Ya tienes una cuenta? ",
      style: TextStyle(
        color: Color.fromARGB(255, 0, 0, 0),
        fontSize: 14,
      ),
    ),
    GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/login');
      },
      child: const Text(
        "Inicia sesión",
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.blue,
          decoration: TextDecoration.underline,
        ),
      ),
    ),
  ],
)

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// WIDGET INPUT REUTILIZABLE
  static Widget _inputField({
    required IconData icon,
    required String hint,
    bool isPassword = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: TextField(
        obscureText: isPassword,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.black54),
          hintText: hint,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 18),
        ),
      ),
    );
  }
}
