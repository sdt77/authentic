class Recy_data {
  final double temperature;
  final double humidity;
  final double weight;
  final bool deviceOn;

  const Recy_data({
    required this.temperature,
    required this.humidity,
    required this.weight,
    required this.deviceOn,
  });

  factory Recy_data.fromJson(Map<String, dynamic> json) {
    return Recy_data(
      temperature: _parseDouble(json['temperature']),
      humidity: _parseDouble(json['humidity']),
      weight: _parseDouble(json['weight']),
      deviceOn: json['deviceState'] == true,
    );
  }

  static double _parseDouble(dynamic value) {
    if (value is double) return value;
    if (value is int) return value.toDouble();
    return 0.0;
  }

  Map<String, dynamic> toJson() => {
    'temperature': temperature,
    'humidity': humidity,
    'weight': weight,
    'deviceState': deviceOn,
  };
}