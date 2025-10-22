import 'package:flutter/material.dart';

void main() {
  runApp(const KalkulatorBMIApp());
}

class KalkulatorBMIApp extends StatelessWidget {
  const KalkulatorBMIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Kalkulator BMI",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: const KalkulatorBMIScreen(),
    );
  }
}

class KalkulatorBMIScreen extends StatefulWidget {
  const KalkulatorBMIScreen({super.key});

  @override
  State<KalkulatorBMIScreen> createState() => _KalkulatorBMIScreenState();
}

class _KalkulatorBMIScreenState extends State<KalkulatorBMIScreen> {
  final _weightController = TextEditingController();
  final _heightController = TextEditingController();
  String _selectedGender = "";

  double? _bmiResult;
  String? _bmiInterpretation = "Silahkan masukkan data anda!";
  String? _genderInterpretation = "";
  Color _resultColor = Colors.indigo;

  void _calculateBMI() {
    final double weight = double.tryParse(_weightController.text) ?? 0;
    final double heightInCm = double.tryParse(_heightController.text) ?? 0;
    final String gender = _selectedGender.toLowerCase();

    setState(() {
      if (gender == "l") {
        if (weight > 0 && heightInCm > 0) {
          final double heightInM = heightInCm / 100;
          final double bmi = weight / (heightInM * heightInM);
          _bmiResult = bmi;
          _genderInterpretation = "";
          
          if (bmi < 18.5) {
            _bmiInterpretation = "Kekurangan berat badan";
            _resultColor = Colors.orange;
          } else if (bmi < 25) {
            _bmiInterpretation = "Berat badan normal";
            _resultColor = Colors.green;
          } else if (bmi < 30) {
            _bmiInterpretation = "Kelebihan berat badan";
            _resultColor = Colors.orange;
          } else {
            _bmiInterpretation = "Obesitas";
            _resultColor = Colors.red;
          }
        } else {
          _bmiResult = null;
          _bmiInterpretation = "Silahkan masukkan data yang valid!";
          _resultColor = Colors.indigo;
        }
      } else if (gender == "p") {
        if (weight > 0 && heightInCm > 0) {
          final double heightInM = heightInCm / 100;
          final double bmi = weight / (heightInM * heightInM);
          _bmiResult = bmi;
          _genderInterpretation = "";
          
          if (bmi < 17) {
            _bmiInterpretation = "Kekurangan berat badan";
            _resultColor = Colors.orange;
          } else if (bmi < 23.9) {
            _bmiInterpretation = "Berat badan normal";
            _resultColor = Colors.green;
          } else if (bmi < 27) {
            _bmiInterpretation = "Kelebihan berat badan";
            _resultColor = Colors.orange;
          } else {
            _bmiInterpretation = "Obesitas";
            _resultColor = Colors.red;
          }
        } else {
          _bmiResult = null;
          _bmiInterpretation = "Silahkan masukkan data yang valid!";
          _resultColor = Colors.indigo;
        }
      } else {
        _genderInterpretation = "Jenis kelamin tidak valid!";
        _bmiResult = null;
        _bmiInterpretation = "";
        _resultColor = Colors.red;
      }
    });
  }

  void _resetFields() {
    setState(() {
      _weightController.clear();
      _heightController.clear();
      _selectedGender = "";
      _bmiResult = null;
      _bmiInterpretation = "Silahkan masukkan data anda!";
      _genderInterpretation = "";
      _resultColor = Colors.indigo;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          "Kalkulator BMI",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header dengan gradient
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.indigo, Colors.indigo.shade300],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Column(
                children: [
                  Icon(Icons.favorite, color: Colors.white, size: 50),
                  SizedBox(height: 10),
                  Text(
                    "Cek Indeks Massa Tubuh",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            // Form input
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  // Card untuk input
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        children: [
                          // Input berat badan
                          TextField(
                            controller: _weightController,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              labelText: "Berat Badan (kg)",
                              prefixIcon: Icon(Icons.monitor_weight, color: Colors.indigo),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              filled: true,
                              fillColor: Colors.indigo.shade50,
                            ),
                          ),
                          SizedBox(height: 15),
                          
                          // Input tinggi badan
                          TextField(
                            controller: _heightController,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              labelText: "Tinggi Badan (cm)",
                              prefixIcon: Icon(Icons.height, color: Colors.indigo),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              filled: true,
                              fillColor: Colors.indigo.shade50,
                            ),
                          ),
                          SizedBox(height: 15),
                          
                          // Pilihan jenis kelamin dengan button
                          Text(
                            "Jenis Kelamin",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Colors.grey[700],
                            ),
                          ),
                          SizedBox(height: 10),
                          Row(
                            children: [
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: () {
                                    setState(() {
                                      _selectedGender = "L";
                                    });
                                  },
                                  icon: Icon(Icons.male),
                                  label: Text("Laki-laki"),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: _selectedGender == "L"
                                        ? Colors.indigo
                                        : Colors.grey[300],
                                    foregroundColor: _selectedGender == "L"
                                        ? Colors.white
                                        : Colors.black,
                                    padding: EdgeInsets.symmetric(vertical: 15),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 10),
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: () {
                                    setState(() {
                                      _selectedGender = "P";
                                    });
                                  },
                                  icon: Icon(Icons.female),
                                  label: Text("Perempuan"),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: _selectedGender == "P"
                                        ? Colors.indigo
                                        : Colors.grey[300],
                                    foregroundColor: _selectedGender == "P"
                                        ? Colors.white
                                        : Colors.black,
                                    padding: EdgeInsets.symmetric(vertical: 15),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: 20),

                  // Tombol hitung dan reset
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: _calculateBMI,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.indigo,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            elevation: 3,
                          ),
                          child: Text(
                            "Hitung BMI",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: _resetFields,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.indigo,
                            padding: EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            side: BorderSide(color: Colors.indigo, width: 2),
                          ),
                          child: Text(
                            "Reset",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 30),

                  // Card hasil BMI
                  Card(
                    elevation: 6,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(25),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [_resultColor, _resultColor.withOpacity(0.7)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        children: [
                          Text(
                            "Hasil BMI",
                            style: TextStyle(
                              fontSize: 20,
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          SizedBox(height: 15),
                          Text(
                            _bmiResult?.toStringAsFixed(1) ?? "--",
                            style: TextStyle(
                              fontSize: 60,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 10),
                          if (_bmiInterpretation != null && _bmiInterpretation!.isNotEmpty)
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.3),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                _bmiInterpretation!,
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          if (_genderInterpretation != null && _genderInterpretation!.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(top: 10),
                              child: Text(
                                _genderInterpretation!,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}