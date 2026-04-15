import 'package:authentic/methode/websocket.dart';
import 'package:authentic/pages/dashboard.dart';
import 'package:authentic/pages/forgotpassword.dart';
import 'package:authentic/pages/login.dart';
import 'package:flutter/material.dart';
import 'package:authentic/fihcier_configuration.dart';
import 'package:authentic/Widget/button.dart';
import 'package:authentic/methode/AuthServices.dart';
import 'package:authentic/Widget/qr.dart';


class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  // Variables pour les données
  bool _deviceOn = false;
  double _temperature = 0.0;
  double _humidity = 0.0;
  double _weight = 0.0;

  // Service WebSocket
  final SocketService _socketService = SocketService();
  final AuthService _authService = AuthService();

  @override
  void initState() {
    super.initState();
    _connectToWebSocket();
  }

  void _connectToWebSocket() {
    _socketService.connect((data) {
      setState(() {
        _deviceOn = data.deviceOn;
        _temperature = data.temperature;
        _humidity = data.humidity;
        _weight = data.weight;
      });
    });
  }

  void _sendCommand(String command) {
    _socketService.sendCommand(command);
    if (command == 'ON' || command == 'OFF') {
      setState(() {
        _deviceOn = command == 'ON';
      });
    }
  }

  @override
  void dispose() {
    _socketService.disconnect();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Profil',
          style: TextStyle(
            fontSize: 25,
            color: Color(0xFF4C6C49),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(16),
              height: ScreenUtils.screenHeight(context) * 0.2,
              width: ScreenUtils.screenWidth(context) * 1,
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Total Point',
                      style: TextStyle(
                        fontSize: 20,
                        color: Color(0xFF4C6C49),
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      '20 000 rs',
                      style: TextStyle(
                        fontSize: 40,
                        color: Color(0xFF4C6C49),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.all(16),
              height: ScreenUtils.screenHeight(context) * 0.2,
              width: ScreenUtils.screenWidth(context) * 1,
              decoration: BoxDecoration(
                color: Color(0xFF4C6C49),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Wrap(
                      spacing: 15,
                      runSpacing: 15,
                      children: [
                        CustomIconButton(
                          icon: Icons.document_scanner_outlined,
                          text: 'Scan QR',
                          onPressed: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => RecyScan())
                            );
                          },
                        ),
                        CustomIconButton(
                          icon: Icons.history,
                          text: 'History',
                          onPressed: () {},
                        ),
                        CustomIconButton(
                          icon: Icons.payments_outlined,
                          text: 'reward',
                          onPressed: () {},
                        ),
                        CustomIconButton(
                          icon: Icons.password_outlined,
                          text: 'password',
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => Forgotpassword())
                            );
                          },
                        ),
                        CustomIconButton(
                          icon: Icons.dashboard_customize_outlined,
                          text: 'dashboard',
                          onPressed: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => Dashboard())
                            );
                          },
                        ),
                        CustomIconButton(
                          icon: Icons.logout,
                          text: 'logout',
                          onPressed: () async{
                            await _authService.SignOut();
                            Navigator.pushReplacement(
                                context,
                              MaterialPageRoute(builder: (context) => Login())
                                
                            );


                          },
                        ),
                      ]
                  ),
                ],
              ),
            ),
            SizedBox(height: ScreenUtils.screenHeight(context) * 0.02),
            Container(
              padding: EdgeInsets.all(16),
              height: ScreenUtils.screenHeight(context) * 0.4,
              width: ScreenUtils.screenWidth(context) * 1,
              decoration: BoxDecoration(
                color: Color(0xFF4C6C49),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.center,
                    child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text('Machine Data',
                            style: TextStyle(fontSize: 30, color: Colors.black))
                    ),
                  ),
                  SizedBox(height: 20),
                  _buildDataRow('Statut:', _deviceOn ? 'ON' : 'OFF'),
                  _buildDataRow('Humidité:', '${_humidity.toStringAsFixed(1)}%'),
                  _buildDataRow('Température:', '${_temperature.toStringAsFixed(1)}°C'),
                  _buildDataRow('Poids:', '${_weight.toStringAsFixed(2)} kg'),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(
                        onPressed: () => _sendCommand('ON'),
                        child: Text('Allumer'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () => _sendCommand('OFF'),
                        child: Text('Éteindre'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDataRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 20,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: TextStyle(
                fontSize: 20,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}