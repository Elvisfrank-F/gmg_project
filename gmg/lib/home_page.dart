
import 'package:flutter/material.dart';

class HomePage {

 static String powerSelected(bool isKVA, bool isKW, bool isHP, bool isEnglish, bool cond) {
  if(!cond){
    if(isKVA) {
      return isEnglish? "power (kVA)": "potência (kVA)";
    }
    else if(isKW){
      return isEnglish? "power (kW)" : "potência (kW)";
    }
    else if(isHP){
      return isEnglish? "power (HP)": "potência (CV)";
    }
    else {
      return "null";
    }
  }
  else {
    if(isKVA) {
      return isEnglish? "KVA":"kVA";
    }
    else if(isKW){
      return isEnglish? "KW" : "kW";
    }
    else if(isHP){
      return isEnglish? "HP":"CV";
    }
    else {
      return "null";
    }
  }
 }

static Widget home(bool isEnglish, 
  TextEditingController _powerController,
  double result,
   VoidCallback calcularCorrent,
   bool isKVA,
   bool isKW,
   bool isHP,
   List<double> values
   ){ 
    return  Center(
        child: Column(
          children: [
            
            SizedBox(height: 80),

            Text(isEnglish?"Max Current": "Corrente Máxima", 
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
            )),
            SizedBox(height: 100),
            Text(HomePage.powerSelected(isKVA, isKW, isHP, isEnglish, false),
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            )),
            SizedBox(height: 20),
            SizedBox(
              width: 250,
              height: 60,
              child: TextField(
                controller: _powerController,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10)
                  ),
                  labelText: !isEnglish? 'Digite a potência em ' + 
                  HomePage.powerSelected(isKVA, isKW, isHP, isEnglish, false)
                  : 'Enter the power in ' + HomePage.powerSelected(isKVA, isKW, isHP, isEnglish, false),
              ),
              ),
            ),
            SizedBox(height: 30),
            SizedBox(
              width: 250,
              height: 60,
              child: ElevatedButton(
                onPressed: calcularCorrent,
                child: Text(isEnglish? "Calculate" :"calcular",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20
                )),
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                    
                  ),
                  backgroundColor: Colors.blue,
                )
                  
                ),
            ),
            
            SizedBox(height: 50),

           Text(isEnglish? "Max Current" : "Corrente Máxima", 
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            )),
            SizedBox(height: 20),
             Text("F-F 380V: " + (values.isEmpty?"0":values[0].toString()) + " A", 
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
            )),
            Text("F-F 220V: " + (values.isEmpty? "0":values[1].toString()) + " A", 
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
            )),
            Text("F-N 220V: " + (values.isEmpty?"0":values[2].toString()) + " A", 
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
            )),


           
            


          ],
        ),
      );
    
  }
}