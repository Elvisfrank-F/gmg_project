import 'package:flutter/material.dart';

class Settings {

  static Widget settings(
    bool isEnglish,
    bool isKVA,
    bool isKW,
    bool isHP,
    int containerHeight,
    ValueChanged<bool> setSettingsLanguage,
    ValueChanged<bool> setSettingsLanguagePT,
    ValueChanged<bool> setSettingsPowerKVA,
    ValueChanged<bool> setSettingsPowerKW,
    ValueChanged<bool> setSettingsPowerHP
    

  ) {
    return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 10),
          Text(isEnglish? "Power unit selected": 
          "Unidade de potência selecionada",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          )),
           SizedBox(height: 10),
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black),
            ),
            height: containerHeight.toDouble(),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(isEnglish? "POWER IN KVA":"POTÊNCIA EM KVA"),
                SizedBox(width: 200),
                Switch(value: isKVA, onChanged: setSettingsPowerKVA),
              ],
            ),
          ),
           Container(

            decoration: BoxDecoration(
              border: Border.all(color: Colors.black),
            ),
            height: containerHeight.toDouble(),
            
            
             child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(isEnglish? "POWER IN KW":"POTÊNCIA EM KW"),
                SizedBox(width: 200),
                Switch(value: isKW, onChanged: setSettingsPowerKW),
              ],
                       ),
           ),
           Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black),
            ),
            height: containerHeight.toDouble(),
             child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                 Text(isEnglish? "POWER IN HP":"POTÊNCIA EM HP"),
                SizedBox(width: 200),
                Switch(value: isHP, onChanged: setSettingsPowerHP),
              ],
                       ),
           ),
            SizedBox(height: 30),

             Text(isEnglish? "Language selected": 
          "Idioma selecionado",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          )),
           
            Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black),
            ),
            height: containerHeight.toDouble(),
             child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                 Text(isEnglish? "English": "inglês"),
                SizedBox(width: 200),
                Switch(value: isEnglish, onChanged: setSettingsLanguage),
        ])),
              Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black),
            ),
            height: containerHeight.toDouble(),
             child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                 Text(isEnglish? "Portuguese": "Português"),
                SizedBox(width: 200),
                Switch(value: !isEnglish, onChanged: setSettingsLanguagePT),                  
               
              ])),
                   ]
      );
  }
}