import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isPasswordVisible = false;
  bool _isLoading = false;

  // Daftar akun resmi dari database Supabase (Admin, Guru, Siswa XI RPL 1)
  final List<Map<String, String>> _accounts = const [
    {
      'name': 'Admin Piket',
      'role': 'Admin',
      'nisn': 'admin',
      'email': 'admin@piket.com',
      'password': 'xirpl12026',
    },
    {
      'name': 'NUR FITRIYAH RAHMAH, S. Pd., M.M., Gr.',
      'role': 'Guru',
      'nisn': '198001012005011001',
      'email': 'nurfitriyahsmk@smkn1tgt.sch.id',
      'password': 'xirpl12026',
    },
    {
      'name': 'SUSYANI, S.Pd., M.M.',
      'role': 'Guru',
      'nisn': '198203152006042002',
      'email': 'sitirahmawatismk@smkn1tgt.sch.id',
      'password': 'xirpl12026',
    },
    {
      'name': 'AHMAD FEBRIANUR',
      'role': 'Siswa',
      'nisn': '2025.0001',
      'email': 'febrixirpl@smkn1tgt.sch.id',
      'password': 'xirpl12026',
    },
    {
      'name': 'AHMAD KHAFIDZ',
      'role': 'Siswa',
      'nisn': '2025.0002',
      'email': 'khafidzxirpl@smkn1tgt.sch.id',
      'password': 'xirpl12026',
    },
    {
      'name': 'AISYAH NAJAILA',
      'role': 'Siswa',
      'nisn': '2025.0003',
      'email': 'aisyahxirpl@smkn1tgt.sch.id',
      'password': 'xirpl12026',
    },
    {
      'name': 'ANDINI LYSTA JULIANTI',
      'role': 'Siswa',
      'nisn': '2025.0004',
      'email': 'andinixirpl@smkn1tgt.sch.id',
      'password': 'xirpl12026',
    },
    {
      'name': 'ANNISA MARDHATILLAH',
      'role': 'Siswa',
      'nisn': '2025.0005',
      'email': 'annisaxirpl@smkn1tgt.sch.id',
      'password': 'xirpl12026',
    },
    {
      'name': 'ANNIYU INDIRA RESAL',
      'role': 'Siswa',
      'nisn': '2025.0006',
      'email': 'anniyuxirpl@smkn1tgt.sch.id',
      'password': 'xirpl12026',
    },
    {
      'name': 'ANUGRAH ADRIYANZAH',
      'role': 'Siswa',
      'nisn': '2025.0007',
      'email': 'anugrahxirpl@smkn1tgt.sch.id',
      'password': 'xirpl12026',
    },
    {
      'name': 'ARIS SATRIAWAN',
      'role': 'Siswa',
      'nisn': '2025.0008',
      'email': 'arisxirpl@smkn1tgt.sch.id',
      'password': 'xirpl12026',
    },
    {
      'name': 'ASSIFA NURUL HIDAYAH',
      'role': 'Siswa',
      'nisn': '2025.0009',
      'email': 'assifaxirpl@smkn1tgt.sch.id',
      'password': 'xirpl12026',
    },
    {
      'name': 'AULIA INDRI FEBRIYANTI',
      'role': 'Siswa',
      'nisn': '2025.0010',
      'email': 'auliaxirpl@smkn1tgt.sch.id',
      'password': 'xirpl12026',
    },
  ];

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      await Future.delayed(const Duration(milliseconds: 1000));

      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });

      final emailInput = _emailController.text.trim().toLowerCase();
      final passInput = _passwordController.text;

      final matchedAccount = _accounts.firstWhere(
        (acc) => acc['email']!.toLowerCase() == emailInput,
        orElse: () => {},
      );

      if (matchedAccount.isNotEmpty) {
        if (matchedAccount['password'] == passInput) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  const Icon(Icons.check_circle, color: Colors.white),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Selamat datang, ${matchedAccount['name']} (${matchedAccount['role']})!',
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
              backgroundColor: const Color(0xFF10B981),
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('Kata sandi salah! Coba sandi: xirpl12026'),
              backgroundColor: Colors.redAccent,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
          );
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Berhasil masuk sebagai $emailInput'),
            backgroundColor: const Color(0xFF1E88E5),
            behavior: SnackBarBehavior.floating,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 850;

          if (isWide) {
            return Row(
              children: [
                // Panel Kiri Biru (SalesSkip style)
                Expanded(
                  flex: 6,
                  child: _buildHeroPanel(),
                ),
                // Panel Kanan Form Login
                Expanded(
                  flex: 5,
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 48, vertical: 36),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 420),
                        child: _buildLoginForm(context),
                      ),
                    ),
                  ),
                ),
              ],
            );
          } else {
            // Tampilan Mobile / Layar Sempit
            return SingleChildScrollView(
              child: Column(
                children: [
                  _buildHeroPanel(isCompact: true),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 32),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 420),
                      child: _buildLoginForm(context),
                    ),
                  ),
                ],
              ),
            );
          }
        },
      ),
    );
  }

  // Widget Panel Kiri Biru dengan elemen desain sesuai gambar
  Widget _buildHeroPanel({bool isCompact = false}) {
    return Container(
      width: double.infinity,
      constraints: BoxConstraints(
        minHeight: isCompact ? 300 : double.infinity,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF2855F3),
            Color(0xFF1D3DBA),
            Color(0xFF142475),
          ],
        ),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: isCompact ? 28 : 56,
        vertical: isCompact ? 36 : 48,
      ),
      child: Stack(
        children: [
          // Background Curved Waves Effect
          Positioned(
            right: -60,
            top: -20,
            child: Opacity(
              opacity: 0.15,
              child: Container(
                width: 380,
                height: 380,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
              ),
            ),
          ),
          Positioned(
            right: -20,
            top: 40,
            child: Opacity(
              opacity: 0.1,
              child: Container(
                width: 320,
                height: 320,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 1.5),
                ),
              ),
            ),
          ),

          // Konten Teks & Ikon Hero
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: isCompact
                ? MainAxisAlignment.center
                : MainAxisAlignment.spaceBetween,
            children: [
              if (!isCompact) const SizedBox(height: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Logo Liskebita
                  Container(
                    margin: const EdgeInsets.only(bottom: 20),
                    child: Image.asset(
                      'assets/logo.png',
                      height: 64,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) =>
                          const SizedBox.shrink(),
                    ),
                  ),
                  // Title
                  const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Sudahkah Anda\npiket hari ini? 👋',
                        style: TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          height: 1.15,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  // Tagline Deskripsi
                  Text(
                    'Atur jadwal dan pantau tugas piket harian kelas dengan mudah bersama Liskebita (Lis Kebersihan Kita). Lebih terorganisir, transparan, dan hemat waktu!',
                    style: TextStyle(
                      fontSize: 14.5,
                      color: Colors.white.withValues(alpha: 0.85),
                      height: 1.55,
                    ),
                  ),
                ],
              ),
              if (!isCompact)
                Text(
                  '© 2026 Liskebita (Lis Kebersihan Kita). All rights reserved.',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white.withValues(alpha: 0.55),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  // Widget Form Sisi Kanan (Sesuai Desain Gambar SalesSkip)
  Widget _buildLoginForm(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Image.asset(
                'assets/logo.png',
                height: 32,
                fit: BoxFit.contain,
                color: const Color(0xFF0F172A),
                errorBuilder: (context, error, stackTrace) =>
                    const SizedBox.shrink(),
              ),
              const SizedBox(width: 8),
              const Text(
                'Liskebita',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F172A),
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),

          // Welcome Back! Heading
          const Text(
            'Welcome Back!',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0F172A),
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 6),
          RichText(
            text: TextSpan(
              style: const TextStyle(
                fontSize: 13,
                color: Color(0xFF64748B),
                height: 1.4,
              ),
              children: [
                const TextSpan(text: "Don't have an account? "),
                WidgetSpan(
                  child: GestureDetector(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                              'Pendaftaran akun baru dapat dilakukan melalui Wali Kelas.'),
                        ),
                      );
                    },
                    child: const Text(
                      'Create a new account now',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0F172A),
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ),
                const TextSpan(text: ", it's FREE! Takes less than a minute."),
              ],
            ),
          ),
          const SizedBox(height: 30),

          // Field Email (Desain Underline Clean)
          TextFormField(
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: Color(0xFF0F172A),
            ),
            decoration: InputDecoration(
              hintText: 'hisalim.ux@gmail.com',
              hintStyle: TextStyle(
                color: Colors.grey.shade400,
                fontSize: 14,
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 10),
              enabledBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: Color(0xFFCBD5E1), width: 1.5),
              ),
              focusedBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: Color(0xFF0F172A), width: 1.8),
              ),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Harap masukkan email akun';
              }
              if (!value.contains('@')) {
                return 'Format email tidak valid';
              }
              return null;
            },
          ),
          const SizedBox(height: 22),

          // Field Password (Desain Underline Clean)
          TextFormField(
            controller: _passwordController,
            obscureText: !_isPasswordVisible,
            textInputAction: TextInputAction.done,
            onFieldSubmitted: (_) => _handleLogin(),
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: Color(0xFF0F172A),
            ),
            decoration: InputDecoration(
              hintText: 'Password',
              hintStyle: TextStyle(
                color: Colors.grey.shade400,
                fontSize: 14,
              ),
              contentPadding: const EdgeInsets.symmetric(vertical: 10),
              suffixIcon: IconButton(
                icon: Icon(
                  _isPasswordVisible
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: const Color(0xFF94A3B8),
                  size: 20,
                ),
                onPressed: () {
                  setState(() {
                    _isPasswordVisible = !_isPasswordVisible;
                  });
                },
              ),
              enabledBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: Color(0xFFCBD5E1), width: 1.5),
              ),
              focusedBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: Color(0xFF0F172A), width: 1.8),
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Kata sandi tidak boleh kosong';
              }
              return null;
            },
          ),
          const SizedBox(height: 28),

          // Tombol Login Now (Tombol Hitam Kotak Melengkung Elegan)
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: _isLoading ? null : _handleLogin,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1E1E24),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: _isLoading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : const Text(
                      'Login Now',
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.2,
                      ),
                    ),
            ),
          ),
          const SizedBox(height: 12),

          // Tombol Login with Google
          SizedBox(
            width: double.infinity,
            height: 46,
            child: OutlinedButton(
              onPressed: () {
                final acc = _accounts[0];
                _emailController.text = acc['email']!;
                _passwordController.text = acc['password']!;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                        'Simulasi Google Login dengan akun: ${acc['name']}'),
                  ),
                );
              },
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Color(0xFFE2E8F0)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'G',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF4285F4),
                    ),
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Login with Google',
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF334155),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),

          // Forget password Click here
          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Forget password ',
                  style: TextStyle(fontSize: 12.5, color: Color(0xFF64748B)),
                ),
                GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                            'Silakan hubungi Administrator atau Wali Kelas untuk reset kata sandi.'),
                        duration: Duration(seconds: 3),
                      ),
                    );
                  },
                  child: const Text(
                    'Click here',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0F172A),
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),

          // Drawer Akun Siap Pakai (Demo)
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Pilih Akun Demo (Klik & Isi Otomatis):',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF475569),
                      ),
                    ),
                    Text(
                      'Sandi: password123',
                      style: TextStyle(
                        fontSize: 10.5,
                        color: Color(0xFF94A3B8),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 120),
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount: _accounts.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 5),
                    itemBuilder: (context, index) {
                      final acc = _accounts[index];
                      return InkWell(
                        borderRadius: BorderRadius.circular(6),
                        onTap: () {
                          setState(() {
                            _emailController.text = acc['email']!;
                            _passwordController.text = acc['password']!;
                          });
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Akun ${acc['name']} dipilih!'),
                              duration: const Duration(seconds: 1),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: const Color(0xFFE2E8F0)),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${acc['name']} (${acc['role']})',
                                    style: const TextStyle(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF0F172A),
                                    ),
                                  ),
                                  Text(
                                    acc['email']!,
                                    style: const TextStyle(
                                      fontSize: 10.5,
                                      color: Color(0xFF2563EB),
                                    ),
                                  ),
                                ],
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFEFF6FF),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: const Text(
                                  'Pilih',
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF2563EB),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
