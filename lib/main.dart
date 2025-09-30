// lib/main.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; 
import 'package:my_first_app/models/app_model.dart'; // YENİ MODELİMİZ
// Silinen dosyaların import'ları burada olmamalı

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => AppModel(), // Yeni model
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'YENİ UYGULAMA Şablonu', // Yeni uygulamanızın adı
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.indigo,
          foregroundColor: Colors.white,
        ),
      ),
      
      // Şimdilik sadece ana rotayı tutuyoruz
      initialRoute: '/', 
      routes: {
        '/': (context) => const MyHomeScreen(),      // Ana ekran
        // '/detail': (context) => const DetailScreen(), // Yeni ekranlarınızı buraya ekleyeceksiniz
      },
    );
  }
}

// Ana Ekranımız (Şablon olarak StatefulWidget'ı tutuyoruz)
class MyHomeScreen extends StatefulWidget {
  const MyHomeScreen({super.key});

  @override
  State<MyHomeScreen> createState() => _MyHomeScreenState();
}

class _MyHomeScreenState extends State<MyHomeScreen> {
  // AnimatedList'in anahtarı (Animasyona ihtiyacınız yoksa silebilirsiniz)
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  final _textController = TextEditingController(); // Şimdilik sadece tutuyoruz

  @override
  void initState() {
    super.initState();
    // Uygulama başladığında ilk veriyi çekmek için
    Future.microtask(() => 
      Provider.of<AppModel>(context, listen: false).fetchData()
    );
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Artık AppModel'i kullanıyoruz
    final appModel = Provider.of<AppModel>(context, listen: false); 

    return Scaffold( 
      appBar: AppBar(
        title: const Text('Yeni Uygulama Şablonu'),
      ), 

      body: Column(
        children: <Widget>[
          // Kullanıcı Giriş Alanı (Yeni uygulamada ihtiyacınız yoksa bu kısmı silebilirsiniz)
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: TextField(
                    controller: _textController, 
                    decoration: const InputDecoration(labelText: 'Giriş Alanı'),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {
                    appModel.fetchData(); // Test etmek için tekrar veri çek
                  }, 
                  child: const Text('TEST'),
                ),
              ],
            ),
          ),
          
          // Veri Gösterim Alanı (Durum Yönetimi)
          Expanded(
            child: Consumer<AppModel>(
              builder: (context, model, child) {
                
                // 1. Yükleniyor Durumu
                if (model.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                // 2. Hata Durumu
                if (model.errorMessage != null) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('HATA: ${model.errorMessage}', style: const TextStyle(color: Colors.red)),
                        const SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: model.fetchData, // Tekrar Dene
                          child: const Text('Tekrar Dene'),
                        ),
                      ],
                    ),
                  );
                }

                // 3. Liste Boş Durumu
                if (model.dataList.isEmpty) {
                  return const Center(child: Text('Gösterilecek veri yok.'));
                }
                
                // 4. Başarılı Durum (ListView)
                return ListView.builder(
                    itemCount: model.dataList.length, 
                    itemBuilder: (context, index) {
                      final data = model.dataList[index];
                      return ListTile(
                        title: Text(data), // Şimdilik String veriyi gösteriyoruz
                      );
                    },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}