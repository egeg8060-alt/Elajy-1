import 'package:flutter/material.dart';
import '../constants.dart';
import '../models/medicine.dart';
import '../services/database_service.dart';

class AddMedicineScreen extends StatefulWidget {
  @override
  _AddMedicineScreenState createState() => _AddMedicineScreenState();
}

class _AddMedicineScreenState extends State<AddMedicineScreen> {
  final _formKey = GlobalKey<FormState>();
  String _name = '';
  String _dosage = '';
  int _frequency = 1;
  int _duration = 7;

  void _saveMedicine() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      Medicine newMed = Medicine(
        name: _name,
        activeIngredient: "مادة فعالة افتراضية",
        dosage: _dosage,
        time: "08:00 ص",
        sideEffects: "لا يوجد",
        contraindications: "لا يوجد",
        frequency: _frequency,
        duration: _duration,
      );
      await DatabaseService().insertMedicine(newMed);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("إضافة دواء", style: TextStyle(color: Colors.white)),
        backgroundColor: AppColors.primary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                decoration: InputDecoration(
                  labelText: "اسم الدواء (تجاري أو علمي)",
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.search),
                ),
                onSaved: (val) => _name = val ?? '',
                validator: (val) => val!.isEmpty ? "برجاء إدخال الاسم" : null,
              ),
              SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.camera_alt),
                label: Text("تصوير الروشتة"),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.grey.shade200, foregroundColor: Colors.black),
              ),
              SizedBox(height: 24),
              Text("تفاصيل الجرعة", style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              TextFormField(
                decoration: InputDecoration(labelText: "الجرعة (مثلاً: قرص واحد)", border: OutlineInputBorder()),
                onSaved: (val) => _dosage = val ?? '',
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      decoration: InputDecoration(labelText: "مرات التكرار/يوم", border: OutlineInputBorder()),
                      keyboardType: TextInputType.number,
                      onSaved: (val) => _frequency = int.parse(val ?? '1'),
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      decoration: InputDecoration(labelText: "مدة الكورس (أيام)", border: OutlineInputBorder()),
                      keyboardType: TextInputType.number,
                      onSaved: (val) => _duration = int.parse(val ?? '7'),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 32),
              ElevatedButton(
                onPressed: _saveMedicine,
                child: Text("حفظ الدواء", style: TextStyle(color: Colors.white, fontSize: 18)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
