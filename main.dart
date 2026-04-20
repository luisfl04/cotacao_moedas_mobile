import 'dart:async';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';


void main() async {
  runApp(MaterialApp(
    home: Home(),
    theme: ThemeData(
        hintColor: Colors.green,
        primaryColor: Colors.white
    ),
  ));
}

Future<Map> getData() async {
  Map<String, dynamic> queryParameters = {
    "key": "ae94f980",
    "format": "json"
  };
  var url = Uri.https("api.hgbrasil.com", "/finance", queryParameters);
  final Map response = {
    "success": false,
    "data": ""
  };

  try {
    var request = await http.get(url);
    if(request.statusCode == 200) {
      response['data'] = json.decode(request.body);
      response['success'] = true;
    }
    else {
      int statusCode = request.statusCode;
      response['data'] = "Erro ao buscar dados: $statusCode";
    }
  }
  catch (Exception) {
    print("Erro: " + Exception.toString());
    response['data'] = "Erro interno ao requisitar dados";
  }
  finally {
    return response;
  }
}

class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<StatefulWidget> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Map responseData = {};
  final realController = TextEditingController();
  final dolarController = TextEditingController();
  final euroController = TextEditingController();
  double dolar = 0.0;
  double euro = 0.0;

  _HomeState() {
    loadData();
  }

  void loadData() async {
      try {
        responseData = await getData();
      }
      catch (e) {
        responseData = {
          "success": false,
          "data": "Erro ao buscar dados: $e"
        };
      }
  }

  void _clearAll() {
    realController.text = "";
    dolarController.text = "";
    euroController.text = "";
  }

  void _realChanged(String text) {
    if(text.isEmpty) {
      _clearAll();
      return;
    }
    double real = double.parse(text);
    dolarController.text = (real/dolar).toStringAsFixed(2);
    dolarController.text = (real/euro).toStringAsFixed(2);
  }

  void _dolarChanged(String text) {
    if(text.isEmpty) {
      _clearAll();
      return;
    }
    double dolar = double.parse(text);
    realController.text = (dolar * this.dolar).toStringAsFixed(2);
    euroController.text = (dolar * this.dolar / euro).toStringAsFixed(2);
  }

  void _euroChanged(String text) {
    if(text.isEmpty) {
      _clearAll();
      return;
    }
    double euro = double.parse(text);
    realController.text = (euro * this.euro).toStringAsFixed(2);
    euroController.text = (euro * this.euro / euro).toStringAsFixed(2);
  }

  // Comparar valor do Map aqui para retornar o widget de forma dinâmica:
  Widget getBodyWidget(Map data) {
    if(data)
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          title: Text("Conversor de moedas"),
          backgroundColor: Colors.green,
          centerTitle: true,
        ),
        body: getBodyWidget();
        //
        //   switch(responseData) {
        //     case responseData.success:
        //       return Text("Funcional");
        //
        //   }
        // // Column(
        //   children: <Widget> [
        //      Text("Widget Funcional")
        // ],
        // )
        //
        // FutureBuilder<Map>(
        //     future: getData(),
        //     builder: (context, snapshot) {
        //       switch(snapshot.connectionState){
        //         case ConnectionState.none:
        //           return Text("Iniciando conexão...");
        //
        //         case ConnectionState.waiting:
        //           return Center(
        //             child: Text(
        //             "Por favor, aguarde...",
        //             style: TextStyle(
        //             color: Colors.green,
        //             fontSize: 30,
        //             ),
        //             textAlign: TextAlign.center,
        //             ),
        //           );
        //         default:
        //           if(snapshot.hasError){
        //             return Center(
        //               child: Text(
        //                 "Ops, houver um erro ao buscar os dados, tente novamente.",
        //                 style: TextStyle(
        //                   color: Colors.green,
        //                   fontSize: 30,
        //                 ),
        //               ),
        //             );
        //           }
        //       else {
        //         dolar = snapshot.data?['results']['currencies']['USD']["buy"];
        //         euro = snapshot.data?['results']['currencies']['EUR']["buy"];
        //       }
        //       return SingleChildScrollView(
        //           padding: EdgeInsets.all(10.0),
        //           child: Column(
        //             crossAxisAlignment: CrossAxisAlignment.stretch,
        //             children: <Widget>[
        //               Icon(Icons.attach_money, size: 180.0, color: Colors.green),
        //               buildTextField("Reais", "R\$ ",
        //               realController, _realChanged),
        //               Divider(),
        //
        //               buildTextField("Doláres", "US\$ ",
        //               dolarController, _dolarChanged),
        //               Divider(),
        //
        //               buildTextField("Reais", "E\$ ",
        //               euroController, _euroChanged),
        //            ],
        //           ),
        //       );
        //       }
        //     }
        // )
    );
  }

  Widget buildTextField(String label, String prefix, TextEditingController controller, Function callback){
    return TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: Colors.green),
          border: OutlineInputBorder(),
          prefixText: prefix,
        ),
        style: TextStyle(
            color: Colors.green,
            fontSize: 25.0
        ),
        onChanged: callback(),
        keyboardType: TextInputType.numberWithOptions(decimal: true)
    );
  }
}