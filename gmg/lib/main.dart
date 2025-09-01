import 'dart:ffi';

import 'package:flutter/material.dart';
import 'dart:math';
import 'home_page.dart';
import 'settings_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePageMain(),
    );
  }
}

class HomePageMain extends StatefulWidget {
  const HomePageMain({super.key});

  @override
  State<HomePageMain> createState() => _HomePageMainState();
}

class _HomePageMainState extends State<HomePageMain> {

  //for controll the text field
  
  late TextEditingController _powerController;

  //variables to store the input value and the result
  double valor = 0, result = 0;

  //variable for controlling the home page and the settings page
  int _selectedIndex = 0;

  //variables for controlling teh Switches of power unit
  bool isKVA = true;
  bool isKW = false;
  bool isHP = false;

  //variables for controlling size of the widgets of settings page
  int containerHeight = 50;

  //variables for controlling the language of the app
   bool isEnglish = true;

   List<double> values = [];
 
  @override
  void initState() {
    super.initState();
    _powerController = TextEditingController();
  }

  void setSettingsLanguage(bool value){
    setState(() {
      isEnglish = value;
    });
  }
  void setSettingsLanguagePT(bool value){
    setState(() {
      isEnglish = !value;
    });
  }

  void setSettingsPowerKVA(bool value) {
    setState(() {
      isKVA = value;
      isKW = false;
      isHP = false;
      values.clear();
    });
  }
  void setSettingsPowerKW(bool value) {
    setState(() {
      isKVA = false;
      isKW = value;
      isHP = false;
      values.clear();
    });
  }
  void setSettingsPowerHP(bool value) {
    setState(() {
      isKVA = false;
      isKW = false;
      isHP = value;
      values.clear();
    });
  }

  void _calcularCorrent(){
    
    setState((){
      values.clear();
      try{
        if(isKVA){
      valor = double.parse(_powerController.text);
      result = (valor * 1000) / (380 * sqrt(3));
      result = double.parse(result.toStringAsFixed(2));
      values.add(result);
      result = double.parse(((valor * 1000) / (220 * sqrt(3))).toStringAsFixed(2));
      values.add(result);
      result = double.parse(((valor * 1000) / (220)).toStringAsFixed(2));
      values.add(result);
        }
        else if(isKW){
          valor = double.parse(_powerController.text);
          result = (valor * 1000) / (0.8 * 380 * sqrt(3));
          result = double.parse(result.toStringAsFixed(2));
           values.add(result);
         result = double.parse(((valor * 1000) / (0.8 * 220 * sqrt(3))).toStringAsFixed(2));
          values.add(result);
          result = double.parse(((valor * 1000) / (0.8 * 220)).toStringAsFixed(2));
          values.add(result);
          
        }
        else if(isHP){
          valor = double.parse(_powerController.text);
          result = (valor * 746) / (0.8 * 380 * sqrt(3));
          result = double.parse(result.toStringAsFixed(2));
           values.add(result);
          result = double.parse(((valor * 746) / (220 * 0.8 * sqrt(3))).toStringAsFixed(2));
          values.add(result);
          result = double.parse(((valor * 746) / (220 * 0.8)).toStringAsFixed(2));
          values.add(result);
        }
        else {
          result = 0;
        }
      }catch(e){
        valor =0;
      }  
      
        }
      
      );
  }
   
   void _onItemTapped(int index){
    setState((){
      _selectedIndex = index;
    });
   }

  @override
  Widget build(BuildContext context) {

    List<Widget> _pages = [

      HomePage.home(
        isEnglish,
         _powerController,
         result,
         _calcularCorrent,
         isKVA,
         isKW,
         isHP,
         values),

    Settings.settings(isEnglish, 
    isKVA, 
    isKW, isHP, containerHeight,
     setSettingsLanguage,setSettingsLanguagePT, setSettingsPowerKVA, setSettingsPowerKW, 
     setSettingsPowerHP)

    
      

  ];


    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          )
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      )
    );
  }
}

