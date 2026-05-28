import 'package:flutter/material.dart';


void main() {
  runApp(const AppSky());
}
class TelaLogin extends StatelessWidget {
  const TelaLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const AppSky()),
            );
          },
          child: const Text('Entrar'),
        ),
      ),
    );
  }
}

class AppSky extends StatelessWidget {
  const AppSky({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sky Finance',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const LoginScreen(),
    );
  }
}


//
// ================= LOGIN =================
//


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});


  @override
  State<LoginScreen> createState() => _LoginScreenState();
}


class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();


  final TextEditingController senhaController = TextEditingController();


  void fazerLogin() {
    String email = emailController.text;
    String senha = senhaController.text;


    if (email == "admin" && senha == "123") {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Email ou senha inválidos')));
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),


      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),


          child: Column(
            children: [
              const Icon(Icons.account_balance, size: 100, color: Colors.blue),


              const SizedBox(height: 20),


              const Text(
                'Sky Finance',
                style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
              ),


              const SizedBox(height: 10),


              const Text(
                'Faça login para continuar',
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),


              const SizedBox(height: 40),


              // EMAIL
              TextField(
                controller: emailController,


                decoration: InputDecoration(
                  hintText: 'Email',


                  prefixIcon: const Icon(Icons.email),


                  filled: true,
                  fillColor: Colors.white,


                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),


                    borderSide: BorderSide.none,
                  ),
                ),
              ),


              const SizedBox(height: 20),


              // SENHA
              TextField(
                controller: senhaController,


                obscureText: true,


                decoration: InputDecoration(
                  hintText: 'Senha',


                  prefixIcon: const Icon(Icons.lock),


                  filled: true,
                  fillColor: Colors.white,


                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),


                    borderSide: BorderSide.none,
                  ),
                ),
              ),


              const SizedBox(height: 10),


              // ESQUECI SENHA
              Align(
                alignment: Alignment.centerRight,


                child: TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ForgotPasswordScreen(),
                      ),
                    );
                  },


                  child: const Text('Esqueci minha senha'),
                ),
              ),


              const SizedBox(height: 10),


              // BOTÃO LOGIN
              SizedBox(
                width: double.infinity,
                height: 55,


                child: ElevatedButton(
                  onPressed: fazerLogin,


                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,


                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),


                  child: const Text(
                    'Entrar',


                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),


              const SizedBox(height: 25),


              // CRIAR CONTA
              Row(
                mainAxisAlignment: MainAxisAlignment.center,


                children: [
                  const Text('Não possui conta?'),


                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CreateAccountScreen(),
                        ),
                      );
                    },


                    child: const Text('Criar conta'),
                  ),
                ],
              ),


              const SizedBox(height: 20),


              const Text(
                'Login teste:\nadmin / 123',
                textAlign: TextAlign.center,


                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


//
// ============ CRIAR CONTA ============
//


class CreateAccountScreen extends StatelessWidget {
  const CreateAccountScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Criar Conta'),
        backgroundColor: Colors.blue,
      ),


      body: Padding(
        padding: const EdgeInsets.all(25),


        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'Nome',


                prefixIcon: const Icon(Icons.person),


                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
            ),


            const SizedBox(height: 20),


            TextField(
              decoration: InputDecoration(
                hintText: 'Email',


                prefixIcon: const Icon(Icons.email),


                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
            ),


            const SizedBox(height: 20),


            TextField(
              obscureText: true,


              decoration: InputDecoration(
                hintText: 'Senha',


                prefixIcon: const Icon(Icons.lock),


                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
            ),


            const SizedBox(height: 30),


            SizedBox(
              width: double.infinity,
              height: 55,


              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Conta criada com sucesso')),
                  );
                },


                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),


                child: const Text(
                  'Cadastrar',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


//
// ======== ESQUECI SENHA ========
//


class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recuperar Senha'),
        backgroundColor: Colors.blue,
      ),


      body: Padding(
        padding: const EdgeInsets.all(25),


        child: Column(
          children: [
            const SizedBox(height: 30),


            const Text(
              'Digite seu email para recuperar a senha',
              textAlign: TextAlign.center,


              style: TextStyle(fontSize: 18),
            ),


            const SizedBox(height: 30),


            TextField(
              decoration: InputDecoration(
                hintText: 'Email',


                prefixIcon: const Icon(Icons.email),


                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
            ),


            const SizedBox(height: 30),


            SizedBox(
              width: double.infinity,
              height: 55,


              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Link enviado para o email')),
                  );
                },


                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),


                child: const Text(
                  'Enviar',


                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


//
// ================= HOME =================
//


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),


      appBar: AppBar(
        backgroundColor: Colors.blue,


        title: const Text('Sky Finance', style: TextStyle(color: Colors.white)),
      ),


      body: const Center(
        child: Text(
          'Bem-vindo ao Sky Finance',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
