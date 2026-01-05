import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'verifikasiemail.dart'; // <-- Pastikan ini ada

class LoginPage extends StatefulWidget {
const LoginPage({super.key});

@override
State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
bool _isPasswordVisible = false;

@override
Widget build(BuildContext context) {
return Scaffold(
backgroundColor: Colors.white,

body: SingleChildScrollView(
 padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
child: Column(
crossAxisAlignment: CrossAxisAlignment.center,
children: [

const SizedBox(height: 20),

// ================= LOGO =================
Center(
 // ASSET PATH harus dipastikan benar
child: Image.asset( 
"assets/images/logo.png", // Pastikan asset ada
height: 80,
),
),

 const SizedBox(height: 24),

// ================= TITLE =================

Text("Buat Akun Anda",
style: GoogleFonts.poppins(
fontSize: 13,
color: Colors.grey,
),
textAlign: TextAlign.center,
),

const SizedBox(height: 32),

 // ================= EMAIL FIELD =================
Container(
padding: const EdgeInsets.symmetric(horizontal: 14),
decoration: BoxDecoration(
color: Colors.grey.shade100,
borderRadius: BorderRadius.circular(12),
 ),
  child: TextField(
keyboardType: TextInputType.emailAddress,
style: GoogleFonts.poppins(),
decoration: InputDecoration(
border: InputBorder.none,
 hintText: "Masukkan alamat email anda",
hintStyle: GoogleFonts.poppins(fontSize: 13, color: Colors.grey),
icon: const Icon(Icons.email_outlined, color: Colors.grey),
),
),
  ),

const SizedBox(height: 16),

  // ================= PASSWORD FIELD =================
   Container(
 padding: const EdgeInsets.symmetric(horizontal: 14),
decoration: BoxDecoration(
color: Colors.grey.shade100,
borderRadius: BorderRadius.circular(12),
),
child: TextField(
obscureText: !_isPasswordVisible,
style: GoogleFonts.poppins(),
decoration: InputDecoration(
border: InputBorder.none,
hintText: "Masukkan kata sandi anda",
hintStyle: GoogleFonts.poppins(fontSize: 13, color: Colors.grey),
icon: const Icon(Icons.lock_outline, color: Colors.grey),
suffixIcon: IconButton(
icon: Icon(_isPasswordVisible
? Icons.visibility
 : Icons.visibility_off,
color: Colors.grey,
),
onPressed: () {
setState(() {
_isPasswordVisible = !_isPasswordVisible;
});
},
),
),
),
),
const SizedBox(height: 8),

// ================= LUPA KATA SANDI =================
Align(
alignment: Alignment.centerRight,
child: TextButton(
onPressed: () {},
child: Text(
"Lupa kata sandi?",
style: GoogleFonts.poppins(
fontSize: 12,
color: Colors.orange,
fontWeight: FontWeight.w500,
),
),
),
),

const SizedBox(height: 8),
// ================= BUTTON MASUK ORANG TUA (Kirim userType) =================
SizedBox(
width: double.infinity,
child: ElevatedButton(
onPressed: () {
// ======= Navigasi ke HALAMAN VERIFIKASI EMAIL dengan userType 'orangtua' =======
Navigator.push(
context,
MaterialPageRoute(
 builder: (_) => const VerifikasiEmailPage(userType: 'orangtua'),
),
 );
},
style: ElevatedButton.styleFrom(
 backgroundColor: Colors.cyan,
padding: const EdgeInsets.symmetric(vertical: 14),
shape: RoundedRectangleBorder(
 borderRadius: BorderRadius.circular(14),
 ),
),
child: Text(
"Masuk Sebagai Orang Tua",
style: GoogleFonts.poppins(
fontSize: 15,
 fontWeight: FontWeight.w600,
color: Colors.white,
 ),
 ),
),
),

 const SizedBox(height: 20),

// ================= GARIS PEMBATAS =================//
Row(
children: [
Expanded(child: Divider(color: Colors.grey.shade300)),
Padding(
padding: const EdgeInsets.symmetric(horizontal: 8),
child: Text(
"atau",
style: GoogleFonts.poppins(
fontSize: 13,
color: Colors.grey.shade600,
 ),
),
),
Expanded(child: Divider(color: Colors.grey.shade300)),
],
),

const SizedBox(height: 20),
// ================= BUTTON MAHASISWA (Kirim userType) =================
SizedBox(
width: double.infinity,
child: OutlinedButton(
onPressed: () {
// ======= Navigasi ke HALAMAN VERIFIKASI EMAIL dengan userType 'mahasiswa' =======
Navigator.push(
 context,
MaterialPageRoute(
builder: (_) => const VerifikasiEmailPage(userType: 'mahasiswa'),
),
 );
},
style: OutlinedButton.styleFrom(
padding: const EdgeInsets.symmetric(vertical: 14),
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(14),
),
side: const BorderSide(color: Colors.cyan, width: 1.5),
),
child: Text(
"Masuk Sebagai Mahasiswa",
style: GoogleFonts.poppins(
 fontSize: 14,
fontWeight: FontWeight.w600,
color: Colors.cyan,
),
),
),
),
],
),
),
);
}
}