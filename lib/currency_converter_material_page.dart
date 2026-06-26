import 'package:flutter/material.dart';

class CurrencyConverterMaterialPage extends StatefulWidget {
  const CurrencyConverterMaterialPage({super.key});

  @override
  State<CurrencyConverterMaterialPage> createState() => _CurrencyConverterMaterialPageState();
}

class _CurrencyConverterMaterialPageState extends State<CurrencyConverterMaterialPage> {
  double result = 0;

  final border = OutlineInputBorder(
    borderSide: const BorderSide(color: Colors.black, width: 2.0, style: BorderStyle.solid),
    borderRadius: BorderRadius.circular(10),
  );

  final TextEditingController textEditingController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();
  }

  @override
  void dispose() {
    textEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // print("rebuilt");
    return Scaffold(
      backgroundColor: const Color.fromRGBO(96, 125, 139, 1),
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        title: Text('Currency Converter', style: TextStyle(color: Colors.white)),
        centerTitle: true, // true by default as well
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(10),
                margin: EdgeInsets.all(10),
                color: Colors.black,
                child: Text(
                  result.toStringAsFixed(2),
                  style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
              TextField(
                controller: textEditingController,
                style: TextStyle(color: Colors.black),
                keyboardType: const TextInputType.numberWithOptions(
                  // signed: true,
                  decimal: true,
                ),
                decoration: InputDecoration(
                  hintText: 'Please enter amount in INR',
                  hintStyle: const TextStyle(color: Colors.black),
                  prefixIcon: const Icon(Icons.monetization_on),
                  prefixIconColor: Colors.black,
                  filled: true,
                  fillColor: Colors.white,
                  focusedBorder: border,
                  enabledBorder: border,
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  // if (kDebugMode) {
                  //   print('Button Clicked');
                  // }
                  setState(() {
                    result = double.parse(textEditingController.text) * 81;
                  });
                },
                style: TextButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  minimumSize: Size(double.infinity, 50),
                  elevation: 200,
                  shape: ContinuousRectangleBorder(borderRadius: BorderRadius.circular(5)),
                ),
                child: const Text('Convert'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// experimented with stateless widget to change state in currency converter app.
// class CurrencyConverterMaterialPage2 extends StatelessWidget {
//   CurrencyConverterMaterialPage2({super.key});

//   final TextEditingController textEditingController = TextEditingController();

//   @override
//   Widget build(BuildContext context) {
//     double result = 0.0;
//     print("rebuilt");
//     final border = OutlineInputBorder(
//       borderSide: const BorderSide(color: Colors.black, width: 2.0, style: BorderStyle.solid),
//       borderRadius: BorderRadius.circular(10),
//     );

//     return Scaffold(
//       backgroundColor: const Color.fromRGBO(96, 125, 139, 1),
//       appBar: AppBar(
//         backgroundColor: Colors.blueGrey,
//         title: Text('Currency Converter', style: TextStyle(color: Colors.white)),
//         centerTitle: true, // true by default as well
//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Container(
//               padding: EdgeInsets.all(10),
//               margin: EdgeInsets.all(10),
//               color: Colors.black,
//               child: Text(
//                 result.toString(),
//                 style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.white),
//               ),
//             ),
//             Container(
//               padding: const EdgeInsets.all(8.0),
//               child: TextField(
//                 controller: textEditingController,
//                 style: TextStyle(color: Colors.black),
//                 keyboardType: const TextInputType.numberWithOptions(
//                   // signed: true,
//                   decimal: true,
//                 ),
//                 decoration: InputDecoration(
//                   hintText: 'Please enter amount in INR',
//                   hintStyle: const TextStyle(color: Colors.black),
//                   prefixIcon: const Icon(Icons.monetization_on),
//                   prefixIconColor: Colors.black,
//                   filled: true,
//                   fillColor: Colors.white,
//                   focusedBorder: border,
//                   enabledBorder: border,
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: ElevatedButton(
//                 onPressed: () {
//                   // if (kDebugMode) {
//                   //   print('Button Clicked');
//                   // }
//                   debugPrint(textEditingController.text);
//                   result = double.parse(textEditingController.text) * 81;
//                   debugPrint(result.toString());
//                   build(context);
//                 },
//                 style: TextButton.styleFrom(
//                   backgroundColor: Colors.black,
//                   foregroundColor: Colors.white,
//                   minimumSize: Size(double.infinity, 50),
//                   elevation: 200,
//                   shape: ContinuousRectangleBorder(borderRadius: BorderRadius.circular(5)),
//                 ),
//                 child: const Text('Convert'),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

class MyMaterialApp extends StatelessWidget {
  const MyMaterialApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: CurrencyConverterMaterialPage());
  }
}
