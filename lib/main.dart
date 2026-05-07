// import 'dart:async';
// import 'dart:developer';

// import 'package:flutter/material.dart';
// import 'package:flutter_scalable_ocr/flutter_scalable_ocr.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';

// void main() {
//   WidgetsFlutterBinding.ensureInitialized();
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContextgit  context) {
//     return MaterialApp(
//       title: 'Flutter OCR Scanner',
//       theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
//       home: const MyHomePage(title: 'OCR: Live & Upload'),
//     );
//   }
// }

// class MyHomePage extends StatefulWidget {
//   const MyHomePage({super.key, required this.title});
//   final String title;

//   @override
//   State<MyHomePage> createState() => _MyHomePageState();
// }

// class _MyHomePageState extends State<MyHomePage> {
//   String text = "";
//   final StreamController<String> controller = StreamController<String>();
//   bool torchOn = false;
//   int cameraSelection = 0;
//   bool lockCamera = true;
//   bool loading = false;

//   final GlobalKey<ScalableOCRState> cameraKey = GlobalKey<ScalableOCRState>();
//   final ImagePicker _picker = ImagePicker();
//   final TextRecognizer _textRecognizer = TextRecognizer();

//   void setText(String value) {
//     if (value.trim().isNotEmpty) {
//       // Only update if there is actual text
//       setState(() {
//         text = value; // Update a local variable too
//       });
//       controller.add(value);
//       log("Scanned: $value"); // Look at your console to see if it's working!
//     }
//   }

//   // Logic for Uploading and Scanning Image
//   Future<void> _uploadAndScan() async {
//     final XFile? image = await _picker.pickImage(source: ImageSource.gallery);

//     if (image != null) {
//       setState(() => loading = true);
//       try {
//         final inputImage = InputImage.fromFilePath(image.path);
//         final RecognizedText recognizedText = await _textRecognizer
//             .processImage(inputImage);
//         setText(recognizedText.text);
//       } catch (e) {
//         log("Error scanning image: $e");
//         setText("Failed to read text from image.");
//       } finally {
//         setState(() => loading = false);
//       }
//     }
//   }

//   @override
//   void dispose() {
//     controller.close();
//     _textRecognizer.close();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text(widget.title)),
//       body: SingleChildScrollView(
//         // Added to prevent overflow with many buttons
//         child: Column(
//           children: <Widget>[
//             // Camera Section
//             SizedBox(
//               height: MediaQuery.of(context).size.height * 0.4,
//               child: !loading
//                   ? ScalableOCR(
//                       key: cameraKey,
//                       torchOn: torchOn,
//                       cameraSelection: cameraSelection,
//                       lockCamera: lockCamera,
//                       paintboxCustom: Paint()
//                         ..style = PaintingStyle.stroke
//                         ..strokeWidth = 4.0
//                         ..color = const Color.fromARGB(153, 102, 160, 241),
//                       boxLeftOff: 5,
//                       boxBottomOff: 2.5,
//                       boxRightOff: 5,
//                       boxTopOff: 2.5,
//                       getRawData: (value) {
//                         print("RAW inspection FROM CAMERA: '$value'");
//                         inspect(value);
//                       },
//                       getScannedText: (value) {
//                         print("RAW DATA FROM CAMERA: '$value'");
//                         setText(value);
//                       },
//                     )
//                   : const Center(child: CircularProgressIndicator()),
//             ),

//             // Result Display
//             Container(
//               padding: const EdgeInsets.all(16),
//               width: double.infinity,
//               color: Colors.grey[200],
//               child: StreamBuilder<String>(
//                 stream: controller.stream,
//                 initialData: text, // Use the variable we updated in setState
//                 builder: (context, snapshot) {
//                   return Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const Text(
//                         "Scanned Result:",
//                         style: TextStyle(fontWeight: FontWeight.bold),
//                       ),
//                       const SizedBox(height: 8),
//                       // SelectableText is better for OCR so you can copy the result
//                       SelectableText(
//                         (snapshot.data == null || snapshot.data!.isEmpty)
//                             ? "Align text within the box..."
//                             : snapshot.data!,
//                         style: const TextStyle(
//                           fontSize: 16,
//                           color: Colors.black87,
//                         ),
//                       ),
//                     ],
//                   );
//                 },
//               ),
//             ),

//             // Control Buttons
//             Padding(
//               padding: const EdgeInsets.all(8.0),
//               child: Wrap(
//                 spacing: 10,
//                 alignment: WrapAlignment.center,
//                 children: [
//                   ElevatedButton.icon(
//                     onPressed: _uploadAndScan,
//                     icon: const Icon(Icons.image),
//                     label: const Text("Upload Image"),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.green,
//                       foregroundColor: Colors.white,
//                     ),
//                   ),
//                   ElevatedButton(
//                     onPressed: () {
//                       setState(() {
//                         cameraSelection = cameraSelection == 0 ? 1 : 0;
//                       });
//                     },
//                     child: const Text("Switch Camera"),
//                   ),
//                   ElevatedButton(
//                     onPressed: () => setState(() => torchOn = !torchOn),
//                     child: Text(torchOn ? "Torch Off" : "Torch On"),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_scalable_ocr/flutter_scalable_ocr.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Scalable OCR',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MyHomePage(title: 'Flutter Scalable OCR'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String text = "";
  final StreamController<String> controller = StreamController<String>();
  bool torchOn = false;
  int cameraSelection = 0;
  bool lockCamera = true;
  bool loading = false;
  final GlobalKey<ScalableOCRState> cameraKey = GlobalKey<ScalableOCRState>();

  void setText(value) {
    controller.add(value);
  }

  @override
  void dispose() {
    controller.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: <Widget>[
            !loading
                ? ScalableOCR(
                    key: cameraKey,
                    torchOn: torchOn,
                    cameraSelection: cameraSelection,
                    lockCamera: lockCamera,
                    paintboxCustom: Paint()
                      ..style = PaintingStyle.stroke
                      ..strokeWidth = 4.0
                      ..color = const Color.fromARGB(153, 102, 160, 241),
                    boxLeftOff: 5,
                    boxBottomOff: 2.5,
                    boxRightOff: 5,
                    boxTopOff: 2.5,
                    boxHeight: MediaQuery.of(context).size.height / 3,
                    getRawData: (value) {
                      print("RAW inspection FROM CAMERA: '$value'");
                      inspect(value);
                    },
                    getScannedText: (value) {
                      print("RAW DATA FROM CAMERA: '$value'");
                      setText(value);
                    },
                  )
                : Padding(
                    padding: const EdgeInsets.all(17.0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      height: MediaQuery.of(context).size.height / 3,
                      width: MediaQuery.of(context).size.width,
                      child: const Center(child: CircularProgressIndicator()),
                    ),
                  ),
            StreamBuilder<String>(
              stream: controller.stream,
              builder: (BuildContext context, AsyncSnapshot<String> snapshot) {
                return Result(
                  text: snapshot.data != null ? snapshot.data! : "",
                );
              },
            ),
            Column(
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      loading = true;
                      cameraSelection = cameraSelection == 0 ? 1 : 0;
                    });
                    Future.delayed(const Duration(milliseconds: 150), () {
                      setState(() {
                        loading = false;
                      });
                    });
                  },
                  child: const Text("Switch Camera"),
                ),
                ElevatedButton(
                  onPressed: () async {
                    setState(() {
                      loading = true;
                      torchOn = !torchOn;
                    });
                    Future.delayed(const Duration(milliseconds: 150), () {
                      setState(() {
                        loading = false;
                      });
                    });
                  },
                  child: const Text("Toggle Torch"),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      loading = true;
                      lockCamera = !lockCamera;
                    });
                    Future.delayed(const Duration(milliseconds: 150), () {
                      setState(() {
                        loading = false;
                      });
                    });
                  },
                  child: const Text("Toggle Lock Camera"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class Result extends StatelessWidget {
  const Result({Key? key, required this.text}) : super(key: key);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text("Readed text: $text");
  }
}
