import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: MyApp()));
}

class MyApp extends StatefulWidget {
  createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  var preco1 = TextEditingController();
  var litros1 = TextEditingController();
  var preco2 = TextEditingController();
  var ml2 = TextEditingController();
  
  var result1 = 0.0;
  var result2 = 0.0;
  var melhorOpcao = '';
  var porcentagem = 0.0;

  void calcular() {
    var val1 = double.tryParse(preco1.text) ?? 0;
    var quant1 = double.tryParse(litros1.text) ?? 0;
    
    var val2 = double.tryParse(preco2.text) ?? 0;
    var quant2 = double.tryParse(ml2.text) ?? 0;
    
    setState(() {
      result1 = quant1 > 0 ? val1 / quant1 : 0;
      result2 = quant2 > 0 ? val2 / (quant2 / 1000) :0;
      
      if (result1 > 0 && result2 > 0){
        if (result1 < result2) {
          porcentagem = ((result2 - result1) / result2 * 100);
          melhorOpcao = 'a primeira opção é ${porcentagem.toStringAsFixed(1)}% melhor que a segunda';
        } else if (result2 <result1) {
          porcentagem = ((result1 - result2) / result1 * 100);
          melhorOpcao = 'a segunda opção é ${porcentagem.toStringAsFixed(1)}% melhor que a primeira';
        } else {
          melhorOpcao = 'as duas opções são iguais';
        }
      } else {
      }
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(22),
        child: Column(
          children: [
            Text('Primeira opção em L'),
            TextField(
              controller: preco1,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(hintText: 'preço total'),
            ),
            TextField(
              controller: litros1,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(hintText: 'litros'),
            ),
            Text('R\$ ${result1.toStringAsFixed(2)} por litro'),
            
            SizedBox(height: 33),
            
            Text('Segunda opção em Ml'),
            TextField(
              controller: preco2,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(hintText: 'preço total'),
            ),
            TextField(
              controller: ml2,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(hintText: 'ml'),
            ),
            Text('R\$ ${result2.toStringAsFixed(2)} por litro'),
            
            SizedBox(height: 33),
            
            ElevatedButton(
              onPressed: calcular,
              child: Text('calcular'),
            ),
            
            SizedBox(height: 22),
            
            Text(
              melhorOpcao,
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
