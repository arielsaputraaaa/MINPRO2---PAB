import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const BerkahInoaApp());
}

class BerkahInoaApp extends StatelessWidget {
  const BerkahInoaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Berkah Inoa',
      theme: ThemeData(
        textTheme: GoogleFonts.poppinsTextTheme(),
        scaffoldBackgroundColor: const Color(0xFFF1F5F9),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0F172A),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const LoginPage(),
    );
  }
}

class Admin {
  String username;
  String password;
  Admin(this.username, this.password);
}

class Produk {
  String nama;
  String kategori;
  int harga;
  int stok;
  Produk(this.nama, this.kategori, this.harga, this.stok);
}

List<Admin> daftarAdmin = [
  Admin("admin1", "12345"),
  Admin("admin2", "12345"),
  Admin("admin3", "12345"),
];

List<Produk> daftarProduk = [
  Produk("Semen Tiga Roda", "Material", 65000, 50),
  Produk("Cat Avian", "Cat", 120000, 20),
  Produk("Besi Beton", "Besi", 75000, 100),
  Produk("Keramik", "Lantai", 55000, 70),
  Produk("Triplek", "Kayu", 85000, 40),
  Produk("Paku 5cm", "Aksesoris", 15000, 200),
  Produk("Bor Listrik", "Alat", 350000, 10),
  Produk("Gergaji", "Alat", 45000, 30),
  Produk("Pasir 1 Kubik", "Material", 300000, 15),
  Produk("Batu Bata", "Material", 1000, 1000),
];


// ================= LOGIN =================

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final userC = TextEditingController();
  final passC = TextEditingController();

  void login() {
    for (var admin in daftarAdmin) {
      if (admin.username == userC.text &&
          admin.password == passC.text) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => DashboardPage(admin: admin),
          ),
        );
        return;
      }
    }

    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text("Login Gagal")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          width: 400,
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                blurRadius: 15,
                color: Colors.black.withOpacity(0.1),
              )
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.store, size: 70, color: Color(0xFFF97316)),
              const SizedBox(height: 20),
              const Text(
                "Berkah Inoa",
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 25),
              TextField(
                controller: userC,
                decoration: const InputDecoration(labelText: "Username"),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: passC,
                obscureText: true,
                decoration: const InputDecoration(labelText: "Password"),
              ),
              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF97316),
                    padding: const EdgeInsets.all(15),
                  ),
                  onPressed: login,
                  child: const Text("Login"),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}


// ================= DASHBOARD =================

class DashboardPage extends StatelessWidget {
  final Admin admin;
  const DashboardPage({super.key, required this.admin});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.store, size: 90, color: Color(0xFFF97316)),
            const SizedBox(height: 20),
            Text(
              "Selamat Datang, ${admin.username}",
              style: const TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
            menuCard(
              icon: Icons.inventory,
              text: "Manajemen Produk",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProdukPage()),
                );
              },
            ),
            const SizedBox(height: 20),
            menuCard(
              icon: Icons.person,
              text: "Profile & Reset Password",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => ProfilePage(admin: admin)),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget menuCard(
      {required IconData icon,
      required String text,
      required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 350,
        padding: const EdgeInsets.all(25),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              blurRadius: 10,
              color: Colors.black.withOpacity(0.1),
            )
          ],
        ),
        child: Column(
          children: [
            Icon(icon, size: 50, color: const Color(0xFF0F172A)),
            const SizedBox(height: 15),
            Text(text,
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))
          ],
        ),
      ),
    );
  }
}


// ================= PROFILE =================

class ProfilePage extends StatefulWidget {
  final Admin admin;
  const ProfilePage({super.key, required this.admin});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final passBaruC = TextEditingController();

  void updatePassword() {
    setState(() {
      widget.admin.password = passBaruC.text;
    });

    ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Password berhasil diupdate")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile Admin")),
      body: Center(
        child: Container(
          width: 400,
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                  blurRadius: 10, color: Colors.black.withOpacity(0.1))
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Username: ${widget.admin.username}",
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              TextField(
                controller: passBaruC,
                decoration:
                    const InputDecoration(labelText: "Password Baru"),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: updatePassword,
                child: const Text("Update Password"),
              )
            ],
          ),
        ),
      ),
    );
  }
}


// ================= PRODUK =================

class ProdukPage extends StatefulWidget {
  const ProdukPage({super.key});

  @override
  State<ProdukPage> createState() => _ProdukPageState();
}

class _ProdukPageState extends State<ProdukPage> {

  void tambahProduk() {
    final namaC = TextEditingController();
    final kategoriC = TextEditingController();
    final hargaC = TextEditingController();
    final stokC = TextEditingController();

    showDialog(
        context: context,
        builder: (_) => AlertDialog(
              title: const Text("Tambah Produk"),
              content: SingleChildScrollView(
                child: Column(
                  children: [
                    TextField(controller: namaC, decoration: const InputDecoration(labelText: "Nama")),
                    TextField(controller: kategoriC, decoration: const InputDecoration(labelText: "Kategori")),
                    TextField(controller: hargaC, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: "Harga")),
                    TextField(controller: stokC, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: "Stok")),
                  ],
                ),
              ),
              actions: [
                ElevatedButton(
                    onPressed: () {
                      setState(() {
                        daftarProduk.add(
                          Produk(
                            namaC.text,
                            kategoriC.text,
                            int.parse(hargaC.text),
                            int.parse(stokC.text),
                          ),
                        );
                      });
                      Navigator.pop(context);
                    },
                    child: const Text("Simpan"))
              ],
            ));
  }

  void editProduk(int index) {
    final p = daftarProduk[index];
    final namaC = TextEditingController(text: p.nama);
    final kategoriC = TextEditingController(text: p.kategori);
    final hargaC = TextEditingController(text: p.harga.toString());
    final stokC = TextEditingController(text: p.stok.toString());

    showDialog(
        context: context,
        builder: (_) => AlertDialog(
              title: const Text("Edit Produk"),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(controller: namaC),
                  TextField(controller: kategoriC),
                  TextField(controller: hargaC),
                  TextField(controller: stokC),
                ],
              ),
              actions: [
                ElevatedButton(
                    onPressed: () {
                      setState(() {
                        daftarProduk[index] = Produk(
                          namaC.text,
                          kategoriC.text,
                          int.parse(hargaC.text),
                          int.parse(stokC.text),
                        );
                      });
                      Navigator.pop(context);
                    },
                    child: const Text("Update"))
              ],
            ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Manajemen Produk")),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFF97316),
        onPressed: tambahProduk,
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: daftarProduk.length,
        itemBuilder: (_, i) {
          final p = daftarProduk[i];
          return Card(
            child: ListTile(
              title: Text(p.nama),
              subtitle: Text("Stok: ${p.stok}"),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                      icon: const Icon(Icons.edit, color: Colors.blue),
                      onPressed: () => editProduk(i)),
                  IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        setState(() {
                          daftarProduk.removeAt(i);
                        });
                      }),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}