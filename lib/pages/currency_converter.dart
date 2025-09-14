import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class CurrencyConverterMaterialPage extends StatefulWidget {
  const CurrencyConverterMaterialPage({super.key});

  @override
  State<CurrencyConverterMaterialPage> createState() =>
      _CurrencyConverterMaterialPageState();
}

class _CurrencyConverterMaterialPageState
    extends State<CurrencyConverterMaterialPage> {
      final TextEditingController txt = TextEditingController();
      double result = 0;
  @override
  Widget build(BuildContext context) {
    
    
    final border = OutlineInputBorder(
      borderSide: BorderSide(color: Colors.white, width: 1),
      borderRadius: BorderRadius.all(Radius.circular(40)),
    );
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 156, 149, 194),
        title: Text("Currency Converter"),
        centerTitle: true,
        titleTextStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
      ),
      backgroundColor: Color.fromARGB(255, 156, 149, 194),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "INR ${result}", // Main Answer
              style: TextStyle(
                fontSize: 35,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 34, 20, 20),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                controller: txt,
                decoration: InputDecoration(
                  hintText: "Enter the amount in USD",
                  hintStyle: TextStyle(color: Colors.greenAccent),
                  prefixIcon: Icon(Icons.attach_money_outlined),
                  prefixIconColor: Colors.white,
                  filled: true,
                  fillColor: Color.fromARGB(31, 197, 136, 136),
                  focusedBorder: border,
                  enabledBorder: border,
                ),
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                style: TextStyle(color: Colors.cyanAccent),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    result = double.parse(txt.text) * 88.27;
                  });
                },
                style: ButtonStyle(
                  backgroundColor: WidgetStatePropertyAll(
                    Color.fromARGB(244, 111, 196, 72),
                  ),
                  elevation: WidgetStatePropertyAll(20),
                  foregroundColor: WidgetStatePropertyAll(
                    const Color.fromARGB(255, 54, 1, 1),
                  ),
                  fixedSize: WidgetStatePropertyAll(Size(200, 60)),
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                child: Text("Convert"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
