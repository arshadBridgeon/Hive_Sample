import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:sample_2222/loginpage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatelessWidget {
  final box = Hive.box('mybox');
   HomePage({super.key});

  Future<void> _logout(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove("isLoggedIn");

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }
  Future<String?> getusename()async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('username')?? 'random';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home Page"),actions: [
        IconButton(onPressed:(){
          _logout(context);
        }, icon: Icon(Icons.logout))
      ],),
      body: Column(
        children: [
          Center(
            child: FutureBuilder(
            future: getusename(), 
            builder: (context, snapshot){
              if(snapshot.connectionState == ConnectionState.waiting){
                return CircularProgressIndicator();
              }else{
                return Text(
                  'Welcom ${snapshot.data}'
                );
              }
            },),
            
          ),
          ElevatedButton(onPressed: (){
            box.put('name', 'Arshad');
            box.put('age', 20);
          }, child: Text('Save data')),
          ElevatedButton(onPressed: (){
            String name = box.get('name');
            int age = box.get('age');

            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('name is $name age is $age'),));
          }, child: Text('read dat'))
        ],
      )
    );
  }
}
