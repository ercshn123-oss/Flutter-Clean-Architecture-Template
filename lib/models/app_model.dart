// lib/models/app_model.dart

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert'; 
// import 'package:my_first_app/models/task.dart'; ARTIK GEREKLİ DEĞİL

// BU, yeni API'nizin adresi olacak (örneğin hava durumu API'si)
const String _baseUrl = 'https://api.example.com/data'; 

class AppModel extends ChangeNotifier {
  // Yeni uygulama verilerinizi tutacak liste veya obje
  List<String> _dataList = []; 
  
  bool _isLoading = false; 
  String? _errorMessage;   

  // Yeni uygulama için metot adlarını değiştirin
  List<String> get dataList => _dataList; 
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  AppModel() {
    // fetchData(); // Yeni projede bu metot API'yi çağıracak
  }
  
  // Örnek API çekme metodu
  Future<void> fetchData() async {
    _isLoading = true; 
    _errorMessage = null; 
    notifyListeners(); 

    try {
      // Bu kısmı yeni API'nizin mantığına göre değiştireceksiniz.
      // ÖRNEK: final response = await http.get(Uri.parse('$_baseUrl/newendpoint'));
      // Şimdilik sadece bir saniye bekliyor
      await Future.delayed(const Duration(seconds: 1)); 

      _dataList = ['Öğe 1 (Şablon)', 'Öğe 2 (Şablon)'];
      _errorMessage = null; 

    } catch (e) {
      _errorMessage = 'Veri çekilemedi. Bağlantı hatası.'; 
    } finally {
      _isLoading = false; 
      notifyListeners(); 
    }
  }

  // Yeni uygulamada kullanacağınız diğer metotları buraya ekleyeceksiniz.
  // void addWeather(Weather weather) { ... }
  // void deletePost(int id) { ... }
}