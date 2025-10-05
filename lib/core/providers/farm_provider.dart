import 'package:flutter/foundation.dart';

class Field {
  final String id;
  final String name;
  final double area;
  final String crop;
  final DateTime plantingDate;
  final DateTime expectedHarvest;
  final String irrigationSchedule;
  final String status;

  Field({
    required this.id,
    required this.name,
    required this.area,
    required this.crop,
    required this.plantingDate,
    required this.expectedHarvest,
    required this.irrigationSchedule,
    required this.status,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'area': area,
      'crop': crop,
      'plantingDate': plantingDate.toIso8601String(),
      'expectedHarvest': expectedHarvest.toIso8601String(),
      'irrigationSchedule': irrigationSchedule,
      'status': status,
    };
  }

  factory Field.fromJson(Map<String, dynamic> json) {
    return Field(
      id: json['id'],
      name: json['name'],
      area: json['area'],
      crop: json['crop'],
      plantingDate: DateTime.parse(json['plantingDate']),
      expectedHarvest: DateTime.parse(json['expectedHarvest']),
      irrigationSchedule: json['irrigationSchedule'],
      status: json['status'],
    );
  }
}

class FarmData {
  final String farmName;
  final String location;
  final double totalArea;
  final List<Field> fields;

  FarmData({
    required this.farmName,
    required this.location,
    required this.totalArea,
    required this.fields,
  });
}

class FarmProvider extends ChangeNotifier {
  final List<Field> _fields = [];
  String _farmName = "Green Valley Farm";
  String _location = "California, USA";

  List<Field> get fields => _fields;
  String get farmName => _farmName;
  String get location => _location;

  double get totalArea => _fields.fold(0.0, (sum, field) => sum + field.area);

  int get activeFields => _fields.where((field) => field.status == 'active').length;

  int get activeCrops {
    final crops = _fields
        .where((field) => field.status == 'active' && field.crop != 'Not planted')
        .map((field) => field.crop)
        .toSet();
    return crops.length;
  }

  String get irrigationStatus {
    final activeFieldsWithIrrigation = _fields
        .where((field) => field.status == 'active' && field.irrigationSchedule != 'As needed')
        .length;

    if (_fields.isEmpty) return 'No fields';
    if (activeFieldsWithIrrigation == 0) return 'Not Required';
    return 'Active';
  }

  void addField(Field field) {
    _fields.add(field);
    notifyListeners();
  }

  void removeField(String fieldId) {
    _fields.removeWhere((field) => field.id == fieldId);
    notifyListeners();
  }

  void updateField(Field updatedField) {
    final index = _fields.indexWhere((field) => field.id == updatedField.id);
    if (index != -1) {
      _fields[index] = updatedField;
      notifyListeners();
    }
  }

  FarmData get farmData {
    return FarmData(
      farmName: _farmName,
      location: _location,
      totalArea: totalArea,
      fields: _fields,
    );
  }
}
