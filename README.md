# Responsi 2 Mobile Paket 2
- Nama   : Nisa Izzatul Ummah
- NIM    : H1D023034
- Shift  : D

## Demo Aplikasi
https://github.com/user-attachments/assets/db21a2e6-34e5-49d1-b29c-3d6489876453

## PENJELASAN KODE

## 1. FUNGSI UTAMA (main.dart)

### 1.1 Fungsi `main()`
```dart
void main() {
  runApp(const MyApp());
}
```
**Apa yang dilakukan:** 
- Fungsi pertama yang dijalankan saat app dibuka
- `runApp()`: Memasang widget `MyApp` sebagai root aplikasi
- **Analoginya:** Pintu masuk utama gedung

### **1.2 Class `MyApp` & `_MyAppState`**
```dart
class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);
  
  @override
  _MyAppState createState() => _MyAppState();
}
```
**StatefulWidget vs StatelessWidget:**
- `StatefulWidget`: Bisa berubah (seperti halaman yang bisa refresh)
- `StatelessWidget`: Statis/tidak berubah (seperti label)

### **1.3 Fungsi `initState()`**
```dart
@override
void initState() {
  super.initState();
  isLogin();
}
```
**Apa yang dilakukan:**
- Dijalankan SEKALI saat widget pertama kali dibuat
- Memanggil fungsi `isLogin()` untuk cek status login
- **Waktu eksekusi:** Sebelum UI ditampilkan ke user

### **1.4 Fungsi `isLogin()`**
```dart
void isLogin() async {
  var token = await UserInfo().getToken();
  if (token != null) {
    setState(() {
      page = const BarangPage();
    });
  } else {
    setState(() {
      page = const LoginPage();
    });
  }
}
```
**Detail langkah-langkah:**
1. `await UserInfo().getToken()`: Ambil token dari penyimpanan HP
2. `async/await`: Tunggu proses ambil data selesai (jangan freeze UI)
3. Cek token:
   - **Ada token** → Set halaman ke `BarangPage()` (langsung masuk)
   - **Tidak ada token** → Set halaman ke `LoginPage()` (harus login dulu)
4. `setState()`: Memberi tahu Flutter bahwa UI perlu diupdate

**Analogi:** 
- Cek kartu member di pintu masuk mall
- Ada kartu → Langsung masuk ke toko
- Tidak ada kartu → Diarahkan ke loket pendaftaran

---

## 🔐 **2. FUNGSI AUTHENTIKASI**

### **2.1 Fungsi `login()` di LoginBloc**
```dart
static Future<Login> login({String? email, String? password}) async {
  String apiUrl = ApiUrl.login;
  
  var body = {
    "email": email,
    "password": password,
  };
  
  var response = await Api().post(apiUrl, body);
  var jsonObj = json.decode(response.body);
  return Login.fromJson(jsonObj);
}
```
**Step-by-step:**
1. `ApiUrl.login`: Ambil URL endpoint login dari `api_url.dart`
2. `var body`: Buat objek JSON yang akan dikirim ke server
   ```json
   {
     "email": "user@email.com",
     "password": "password123"
   }
   ```
3. `await Api().post()`: Kirim request ke server
4. `json.decode()`: Ubah response string dari server jadi objek Dart
5. `Login.fromJson()`: Ubah JSON menjadi object `Login`

**Contoh response dari server:**
```json
{
  "code": 200,
  "status": true,
  "data": {
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "user": {
      "id": "123",
      "email": "user@email.com"
    }
  }
}
```

### **2.2 Fungsi `setToken()` di UserInfo**
```dart
Future setToken(String value) async {
  final SharedPreferences pref = await SharedPreferences.getInstance();
  return pref.setString("token", value);
}
```
**Cara kerja:**
1. `SharedPreferences.getInstance()`: Akses penyimpanan lokal HP
2. `pref.setString()`: Simpan token dengan key "token"
3. **Lokasi penyimpanan:** Di file sistem HP, bukan di RAM (tetap ada setelah app ditutup)

**Analoginya:** 
- Seperti menyimpan kunci hotel di laci kamar
- Bisa diambil lagi nanti meski sudah keluar kamar

### **2.3 Fungsi `logout()` di LogoutBloc**
```dart
static Future logout() async {
  await UserInfo().logout();
}
```
**Yang sebenarnya terjadi di `UserInfo().logout()`:**
```dart
Future logout() async {
  final SharedPreferences pref = await SharedPreferences.getInstance();
  pref.clear();  // HAPUS SEMUA DATA YANG DISIMPAN
}
```
**Efek:** 
- Token dihapus
- UserID dihapus
- Saat app dibuka lagi, akan diarahkan ke login page

---

## 📦 **3. FUNGSI INVENTARIS (BarangBloc)**

### **3.1 Fungsi `getBarangs()` - Ambil Semua Barang**
```dart
static Future<List<Barang>> getBarangs() async {
  String apiUrl = ApiUrl.listBarang;
  
  var response = await Api().get(apiUrl);
  var jsonObj = json.decode(response.body);
  
  List<dynamic> listBarang = (jsonObj as Map<String, dynamic>)['data'];
  
  List<Barang> barangs = [];
  for (int i = 0; i < listBarang.length; i++) {
    barangs.add(Barang.fromJson(listBarang[i]));
  }
  
  return barangs;
}
```
**Proses parsing data:**
```
Response JSON dari server:
{
  "data": [
    { "id": "1", "nama_barang": "Mie Instan", "harga": 3000, ... },
    { "id": "2", "nama_barang": "Susu", "harga": 5000, ... }
  ]
}

Diproses menjadi:
List<Barang> = [
  Barang(id: "1", namaBarang: "Mie Instan", harga: 3000),
  Barang(id: "2", namaBarang: "Susu", harga: 5000)
]
```

### **3.2 Fungsi `addBarang()` - Tambah Barang Baru**
```dart
static Future addBarang({Barang? barang}) async {
  String apiUrl = ApiUrl.createBarang;
  
  var body = {
    "nama_barang": barang!.namaBarang,
    "harga": barang.harga.toString(),
    "jumlah": barang.jumlah.toString(),
    "tanggal_masuk": barang.tanggalMasuk,
    "tanggal_kadaluwarsa": barang.tanggalKadaluwarsa,
  };
  
  var response = await Api().post(apiUrl, body);
  var jsonObj = json.decode(response.body);
  
  return jsonObj["status"];  // Return true/false
}
```
**Kenapa `toString()` untuk harga dan jumlah?**
- Karena di Dart, `int` tidak bisa langsung jadi JSON
- Harus diubah dulu ke `String`
- Server nanti akan parse string tersebut jadi number

### **3.3 Fungsi `updateBarang()` - Edit Barang**
```dart
static Future updateBarang({required Barang barang}) async {
  String apiUrl = ApiUrl.updateBarang(int.parse(barang.id!));
  
  var body = {
    "nama_barang": barang.namaBarang,
    "harga": barang.harga.toString(),
    "jumlah": barang.jumlah.toString(),
    "tanggal_masuk": barang.tanggalMasuk,
    "tanggal_kadaluwarsa": barang.tanggalKadaluwarsa,
  };
  
  var response = await Api().put(apiUrl, jsonEncode(body));
  var jsonObj = json.decode(response.body);
  
  return jsonObj["status"];
}
```
**Perbedaan dengan `addBarang()`:**
1. URL berbeda: `updateBarang(int.parse(barang.id!))`
   - Contoh: `http://192.168.0.106:8080/barang/5` (untuk update barang id=5)
2. Method HTTP: `PUT` bukan `POST`
3. `jsonEncode(body)`: Untuk PUT perlu encode body ke JSON string

### **3.4 Fungsi `deleteBarang()` - Hapus Barang**
```dart
static Future<bool> deleteBarang({int? id}) async {
  String apiUrl = ApiUrl.deleteBarang(id!);
  
  var response = await Api().delete(apiUrl);
  var jsonObj = json.decode(response.body);
  
  return (jsonObj as Map<String, dynamic>)["data"];
}
```
**URL dinamis:**
- `ApiUrl.deleteBarang(id!)` menghasilkan: `http://192.168.0.106:8080/barang/{id}`
- Contoh: Untuk hapus barang id=3 → `http://192.168.0.106:8080/barang/3`

---

## 🚚 **4. FUNGSI API HELPER (api.dart)**

### **4.1 Fungsi `post()`**
```dart
Future<dynamic> post(dynamic url, dynamic data) async {
  var token = await UserInfo().getToken();
  var responseJson;
  
  try {
    final response = await http.post(
      Uri.parse(url),
      body: data,
      headers: {HttpHeaders.authorizationHeader: "Bearer $token"},
    );
    responseJson = _returnResponse(response);
  } on SocketException {
    throw FetchDataException('No Internet connection');
  }
  
  return responseJson;
}
```
**Breakdown:**
1. `await UserInfo().getToken()`: Ambil token dari storage
2. `http.post()`: Kirim HTTP POST request
3. `headers`: Tambah header Authorization dengan format `Bearer {token}`
4. `try-catch`: Tangkap error jika tidak ada internet (`SocketException`)
5. `_returnResponse()`: Proses response berdasarkan status code

### **4.2 Fungsi `_returnResponse()` - Error Handler**
```dart
dynamic _returnResponse(http.Response response) {
  switch (response.statusCode) {
    case 200: return response;  // OK
    case 400: throw BadRequestException(response.body.toString());
    case 401: throw UnauthorisedException(response.body.toString());
    case 403: throw UnauthorisedException(response.body.toString());
    case 422: throw InvalidInputException(response.body.toString());
    case 500: default:
      throw FetchDataException('Error: ${response.statusCode}');
  }
}
```
**Status Code Artinya:**
- **200**: Success (OK)
- **400**: Bad Request (Data yang dikirim salah format)
- **401/403**: Unauthorized (Token invalid/tidak ada akses)
- **422**: Unprocessable Entity (Validasi gagal, misal email sudah terdaftar)
- **500**: Server Error (Masalah di server)

---

## 🎨 **5. FUNGSI UI WIDGET**

### **5.1 Fungsi `build()` di BarangPage**
```dart
@override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: _backgroundColor,
    appBar: _buildAppBar(),
    drawer: _buildDrawer(),
    body: _buildBody(),
    floatingActionButton: _buildFloatingActionButton(),
  );
}
```
**Struktur Scaffold:**
```
Scaffold (Kerangka Halaman)
├── AppBar (Header atas)
├── Drawer (Menu sidebar)
├── Body (Konten utama)
└── FloatingActionButton (Tombol tambah)
```

### **5.2 Fungsi `_buildBody()` dengan FutureBuilder**
```dart
Widget _buildBody() {
  return FutureBuilder<List>(
    future: BarangBloc.getBarangs(),  // Data yang akan diambil
    builder: (context, snapshot) {
      // snapshot berisi: data, error, loading state
      if (snapshot.connectionState == ConnectionState.waiting) {
        return _buildLoading();
      }
      if (snapshot.hasError) {
        return _buildError();
      }
      if (!snapshot.hasData || snapshot.data!.isEmpty) {
        return _buildEmpty();
      }
      return _buildBarangList(snapshot.data!);
    },
  );
}
```
**Cara kerja FutureBuilder:**
1. `future`: Fungsi async yang mengembalikan data (dalam hal ini `BarangBloc.getBarangs()`)
2. `builder`: Fungsi yang dipanggil berulang setiap state berubah
3. **States of snapshot:**
   - `ConnectionState.waiting`: Masih loading
   - `hasError`: Ada error
   - `hasData`: Data sudah tersedia
   - `data!.isEmpty`: Data kosong

### **5.3 Fungsi Form Validation di BarangForm**
```dart
validator: (value) {
  if (value == null || value.isEmpty) {
    return "Nama barang harus diisi";
  }
  return null;  // Null artinya valid
}
```
**Mekanisme Validator:**
- Return `String` = pesan error (tidak valid)
- Return `null` = valid
- Di-trigger saat: Form disubmit, field kehilangan fokus

### **5.4 Fungsi `_simpan()` - Simpan Barang Baru**
```dart
void _simpan() async {
  setState(() => _isLoading = true);  // Tampilkan loading
  
  try {
    Barang newBarang = Barang(
      namaBarang: _namaBarangController.text,
      harga: int.parse(_hargaController.text),
      jumlah: int.parse(_jumlahController.text),
      tanggalMasuk: _tanggalMasukController.text,
      tanggalKadaluwarsa: _tanggalKadaluwarsaController.text.isEmpty 
          ? null 
          : _tanggalKadaluwarsaController.text,
    );
    
    await BarangBloc.addBarang(barang: newBarang);
    
    if (!mounted) return;  // Cek jika widget masih aktif
    
    // Tampilkan snackbar sukses
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: _primaryColor,
        content: const Text('Barang berhasil ditambahkan'),
        duration: const Duration(seconds: 2),
      ),
    );
    
    // Kembali ke halaman barang
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const BarangPage()),
    );
  } catch (error) {
    if (!mounted) return;
    
    // Tampilkan dialog error
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const WarningDialog(
        description: "Gagal menyimpan data",
      ),
    );
    setState(() => _isLoading = false);
  }
}
```
**Urutan Eksekusi:**
1. Set loading = true (tampilkan spinner)
2. Buat object `Barang` dari data form
3. Panggil `BarangBloc.addBarang()` (kirim ke server)
4. Jika berhasil: 
   - Tampilkan snackbar "Berhasil"
   - Navigasi kembali ke list barang
5. Jika error:
   - Tampilkan dialog error
   - Set loading = false (sembunyikan spinner)

**Penting:** `if (!mounted) return`
- Cek apakah widget masih ada di screen
- Mencegah error jika user pindah halaman saat proses masih berjalan

---

## 🔧 **6. FUNGSI HELPER LAINNYA**

### **6.1 Factory Constructor `Barang.fromJson()`**
```dart
factory Barang.fromJson(Map<String, dynamic> obj) {
  return Barang(
    id: obj['id']?.toString(),
    namaBarang: obj['nama_barang'],
    harga: int.tryParse(obj['harga'].toString()),
    jumlah: int.tryParse(obj['jumlah'].toString()),
    tanggalMasuk: obj['tanggal_masuk'],
    tanggalKadaluwarsa: obj['tanggal_kadaluwarsa'],
  );
}
```
**Kenapa pakai factory constructor?**
- Bisa membuat instance tanpa keyword `new`
- Bisa ada logika sebelum membuat object
- `int.tryParse()`: Safe conversion (jika gagal, return null bukan error)

### **6.2 Fungsi `_getStockColor()` - Warna Stok**
```dart
Color _getStockColor(int stock) {
  if (stock > 10) return const Color(0xFFD1FAE5);  // Hijau muda
  if (stock > 0) return const Color(0xFFFEF3C7);   // Kuning muda
  return const Color(0xFFFEE2E2);                  // Merah muda
}
```
**Sistem warna HEX:**
- `0xFFD1FAE5` = `0xFF` (opacity 100%) + `D1FAE5` (kode warna RGB)
- **Aturan:** >10 = hijau, 1-10 = kuning, 0 = merah

### **6.3 Format Currency di BarangDetail**
```dart
final currencyFormat = NumberFormat.currency(
  locale: 'id_ID', 
  symbol: 'Rp ', 
  decimalDigits: 0
);

// Penggunaan:
currencyFormat.format(data.harga ?? 0)  // Hasil: "Rp 5.000"
```
**Setting NumberFormat:**
- `locale: 'id_ID'`: Format Indonesia (titik untuk ribuan)
- `decimalDigits: 0`: Tidak ada desimal
- `symbol: 'Rp '`: Tambah simbol Rupiah

---

## 🎯 **7. ALUR KOMPLIT CONTOH KASUS: TAMBAH BARANG**

### **Step 1: User mengisi form**
```dart
// Di BarangForm.dart
_namaBarangController.text = "Mie Instan"      // User ketik
_hargaController.text = "3000"                  // User ketik
_jumlahController.text = "50"                   // User ketik
```

### **Step 2: User klik "Simpan"**
```dart
// Validasi form dulu
if (_formKey.currentState!.validate()) {
  _simpan();  // Panggil fungsi simpan
}
```

### **Step 3: Proses di fungsi `_simpan()`**
```dart
// 1. Buat object Barang
Barang newBarang = Barang(
  namaBarang: "Mie Instan",
  harga: 3000,      // int.parse("3000") = 3000
  jumlah: 50,       // int.parse("50") = 50
  tanggalMasuk: "2024-01-15",
  tanggalKadaluwarsa: "2024-12-31"
);

// 2. Panggil BarangBloc
await BarangBloc.addBarang(barang: newBarang);
```

### **Step 4: BarangBloc memproses**
```dart
// Di BarangBloc.addBarang()
var body = {
  "nama_barang": "Mie Instan",
  "harga": "3000",      // .toString()
  "jumlah": "50",       // .toString()
  "tanggal_masuk": "2024-01-15",
  "tanggal_kadaluwarsa": "2024-12-31"
};

// Kirim ke server via Api().post()
```

### **Step 5: API Helper mengirim request**
```dart
// Di Api().post()
headers: {
  HttpHeaders.authorizationHeader: "Bearer eyJhbGciOiJ..."
}
// Token otomatis ditambahkan
```

### **Step 6: Server merespon**
```json
{
  "status": true,
  "message": "Barang berhasil ditambahkan"
}
```

### **Step 7: UI menampilkan feedback**
```dart
// Tampilkan snackbar
ScaffoldMessenger.of(context).showSnackBar(
  SnackBar(content: Text('Barang berhasil ditambahkan'))
);

// Navigasi kembali
Navigator.pushReplacement(context, MaterialPageRoute(...));
```

### **Step 8: BarangPage refresh otomatis**
```dart
// FutureBuilder akan otomatis panggil ulang
// BarangBloc.getBarangs() karena state berubah
```

---

## 💡 **KONSEP PENTING YANG DIGUNAKAN**

### **1. Async/Await Pattern**
```dart
Future<void> contoh() async {
  print("1. Mulai");
  await Future.delayed(Duration(seconds: 1));  // Tunggu 1 detik
  print("2. Selesai");  // Dieksekusi setelah 1 detik
}
```
**Tanpa async/await:** Aplikasi freeze saat tunggu data
**Dengan async/await:** Aplikasi tetap responsif

### **2. State Management dengan setState**
```dart
setState(() {
  _isLoading = true;  // UI akan di-rebuild
});
```
**Efek:** Widget di-rebuild ulang dengan data baru

### **3. Build Context**
- `context`: Objek yang tahu posisi widget dalam tree
- Digunakan untuk: Navigation, Theme access, Scaffold access

### **4. Key dalam Form**
```dart
final _formKey = GlobalKey<FormState>();
```
**Fungsi:** 
- Identifikasi form secara unik
- Akses state form (seperti `_formKey.currentState!.validate()`)

---

## 🚨 **FUNGSI YANG PERLU DIPERHATIKAN**

### **Fungsi Berbahaya: `!` (Bang Operator)**
```dart
okClick!();  // Artinya: "Saya yakin ini tidak null"
```
**Risiko:** Jika ternyata null, app akan crash
**Solusi:** Gunakan null check dulu
```dart
if (okClick != null) {
  okClick();
}
```

### **Fungsi Potensi Error: `int.parse()`**
```dart
int.parse(_hargaController.text)  // Crash jika text bukan angka
```
**Lebih aman:**
```dart
int.tryParse(_hargaController.text) ?? 0  // Jika gagal, gunakan 0
```

---

## 📊 **SUMMARY FUNGSI UTAMA**

| Fungsi | Lokasi | Tujuan | Input | Output |
|--------|---------|---------|--------|---------|
| `main()` | main.dart | Entry point aplikasi | - | Widget MyApp |
| `isLogin()` | main.dart | Cek status login | - | Navigasi ke Login/BarangPage |
| `login()` | login_bloc.dart | Proses login | email, password | Object Login |
| `getBarangs()` | barang_bloc.dart | Ambil semua barang | - | List<Barang> |
| `addBarang()` | barang_bloc.dart | Tambah barang | Object Barang | Status boolean |
| `_simpan()` | barang_form.dart | Simpan form barang | Data dari form | Navigasi + Feedback |
| `_returnResponse()` | api.dart | Handle HTTP response | Response object | Response/Exception |

**Kunci Sukses Memahami:**
1. **Data Flow**: UI → BLoC → API → Server → Response → UI
2. **State Management**: setState untuk update UI
3. **Async Programming**: Gunakan async/await untuk operasi jaringan
4. **Error Handling**: Selalu handle kemungkinan error

Semua fungsi bekerja bersama seperti **tim orkestra**:
- **UI Functions** = Pemain musik (tampilkan sesuatu)
- **BLoC Functions** = Konduktor (atur alur logika)
- **API Functions** = Kurir (antar data ke/dari server)
- **Helper Functions** = Crew panggung (bantu proses)
