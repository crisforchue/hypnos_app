import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'pantalla_main.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailcontroller = TextEditingController();
  final TextEditingController passwordcontroller = TextEditingController();

  String? savedEmail;

  @override
  void initState() {
    super.initState();
    var box = Hive.box('userBox');
    setState(() {
      savedEmail = box.get('email', defaultValue: null);
    });
  }

  void saveUserEmail() {
    var box = Hive.box('userBox');
    box.put('email', emailcontroller.text);

    setState(() {
      savedEmail = emailcontroller.text;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF20013D),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                
                const Text(
                  "Hyp\nnos",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 50,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFBDC2FF),
                    height: 1.0,
                  ),
                ),

                const SizedBox(height: 80),

                
                const Icon(
                  Icons.nightlight_round_rounded,
                  size: 100,
                  color: Colors.white,
                ),

                const SizedBox(height: 60),

              
                Text(
                  savedEmail != null ? "¡Buen sueño, $savedEmail!" : "",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  "Tu descanso es lo mas \nimportante para mi.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    color: Color.fromARGB(255, 201, 206, 255),
                  ),
                ),

                const SizedBox(height: 50),

                // Campo de texto para email
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFE3C1FF),
                      border: Border.all(color: const Color(0xFFD7A7FF)),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: TextField(
                        controller: emailcontroller,
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Usuario',
                          hintStyle: TextStyle(color: Colors.white70),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                // Campo de texto para contraseña
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFD7A7FF),
                      border: Border.all(color: const Color(0xFFD7A7FF)),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: TextField(
                        controller: passwordcontroller,
                        obscureText: true,
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Contraseña',
                          hintStyle: TextStyle(color: Colors.white70),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25.0),
                  child: GestureDetector(
                    onTap: () {
                      saveUserEmail();
                      FocusScope.of(context).unfocus();

                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const PantallaMain(),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(25),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Center(
                        child: Text(
                          'Entra ya!',
                          style: TextStyle(
                            color: Color(0xFF925DE6),
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "¿No estas dentro del club?",
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      " Registrate ! ",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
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
