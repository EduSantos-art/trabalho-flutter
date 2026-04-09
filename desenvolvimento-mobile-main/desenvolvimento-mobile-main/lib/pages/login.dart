import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:my_app_teste/pages/registrar_usuario.dart';

class LoginPage extends StatefulWidget {
  LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _obscureText = true;

  final _formKey = GlobalKey<FormState>();

  TextEditingController _emailControler = new TextEditingController();
  TextEditingController _senhaControler = new TextEditingController();

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(10.0),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color.fromARGB(255, 30, 1, 63),
              const Color.fromARGB(255, 118, 2, 196),
              Color.fromARGB(255, 107, 4, 128),
              const Color.fromARGB(255, 186, 3, 192),
            ],
            begin: AlignmentGeometry.topCenter,
            end: AlignmentGeometry.bottomCenter,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10.0,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        "assets/img/logo_v1.png",
                        height: 175.0,
                        width: 175.0,
                        color: Color.fromRGBO(80, 2, 63, 1),
                      ),
                      SizedBox(height: 20.0),
                      TextFormField(
                        controller: _emailControler,
                        decoration: InputDecoration(
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                            borderSide: BorderSide(
                              color: const Color.fromARGB(255, 59, 69, 75),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10.0),
                            borderSide: BorderSide(color: const Color.fromARGB(255, 59, 69, 75)),
                          ),
                          labelText: "E-mail",
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          prefixIcon: IconButton(
                            onPressed: () {},
                            icon: FaIcon(
                              FontAwesomeIcons.user,
                              color: Colors.black,
                            ),
                          ),
                          suffixIcon: IconButton(
                            onPressed: () {
                              _emailControler.clear();
                            },
                            icon: FaIcon(
                              FontAwesomeIcons.xmark,
                              color: Colors.black45,
                            ),
                          ),
                        ),
                        validator: (value) {
                          if(value == null || value.isEmpty) {
                            return "Informe o e-mail";
                          } else if(!value.contains('@')) {
                            return "Informe um e-mail válido!";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 20.0),
                      TextFormField(
                        controller: _senhaControler,
                        obscureText: _obscureText,
                        decoration: InputDecoration(
                          labelText: "Senha",
                          border: OutlineInputBorder(),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12.0),
                            borderSide: BorderSide(
                              color: const Color.fromARGB(255, 59, 69, 75),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10.0),
                            borderSide: BorderSide(color: const Color.fromARGB(255, 59, 69, 75)),
                          ),
                          prefixIcon: IconButton(
                            onPressed: () {},
                            icon: FaIcon(FontAwesomeIcons.lock),
                          ),
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                 _obscureText = !_obscureText;   
                              });
                            }, 
                          icon: FaIcon(_obscureText ? FontAwesomeIcons.eyeSlash : FontAwesomeIcons.eye))
                        ),
                        validator: (value) {
                          if(value == null || value.isEmpty) {
                            return "Informe a senha";
                          } else if(value.length < 6) {
                            return "A senha deve conter mais de 5 digitos!";
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 20.0),
SizedBox(
  height: 40.0,
  width: double.infinity,
  child: ElevatedButton.icon(
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => RegistrarUsuario()),
      );
    },
    label: Text("Não Possui Cadastro? Clique Aqui!"),
    
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color.fromARGB(255, 123, 77, 209),
      foregroundColor: const Color.fromARGB(255, 230, 232, 236),
    ),
  ),
),
                                                  
                      SizedBox(height: 20.0),
                      SizedBox(
                        height: 40.0,
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            if(_formKey.currentState!.validate()) {
                              print("Logado com Sucesso!");
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("Verifiqe o formulário!"), 
                                backgroundColor: const Color.fromARGB(255, 0, 0, 0),
                                duration: Duration(seconds: 4),));
                            }
                          },
                          label: Text("Logar"),
                          icon: Icon(Icons.login),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(255, 109, 4, 109),
                            foregroundColor: const Color.fromARGB(255, 230, 232, 236),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
