import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Profile Card',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF3F4F6),
        cardTheme: CardThemeData(
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          color: const Color(0xFFF8F9FA),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF60A5FA),
            foregroundColor: const Color(0xFFFFFFFF),
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
        ),
        listTileTheme: ListTileThemeData(
          tileColor: const Color(0xFFF8F9FA),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
        ),
      ),
      home: const StudentProfileListScreen(),
    );
  }
}

// ============== HALAMAN DETAIL MAHASISWA ==============
// Diperluas dengan:
// - Status akademik (semester, IPK, status)
// - Animasi stagger untuk elemen-elemen saat load
class StudentDetailScreen extends StatefulWidget {
  final String name;
  final String nim;
  final String studyProgram;
  final String imageUrl;

  const StudentDetailScreen({
    super.key,
    required this.name,
    required this.nim,
    required this.studyProgram,
    required this.imageUrl,
  });

  @override
  State<StudentDetailScreen> createState() => _StudentDetailScreenState();
}

class _StudentDetailScreenState extends State<StudentDetailScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Data dummy tambahan untuk detail yang lebih lengkap
  final Map<String, dynamic> studentDetails = {
    'semester': '7',
    'gpa': '3.80',
    'status': 'Aktif',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Mahasiswa'),
        centerTitle: true,
        backgroundColor: const Color(0xFF60A5FA),
        foregroundColor: const Color(0xFFFFFFFF),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Foto profil dengan Hero dan shadow lembut
            Hero(
              tag: 'profile_image_${widget.nim}',
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.withOpacity(0.2),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: CircleAvatar(
                  radius: 80,
                  backgroundColor: const Color(0xFFE0F2FE),
                  child: Icon(
                    Icons.person,
                    size: 80,
                    color: const Color(0xFF60A5FA),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Nama dengan animasi fade
            FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.5),
                  end: Offset.zero,
                ).animate(_controller),
                child: Text(
                  widget.name,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F2937),
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            const SizedBox(height: 12),
            // NIM dengan container pastel
            FadeTransition(
              opacity: _fadeAnimation,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'NIM: ${widget.nim}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF4299E1),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Program Studi dengan ikon
            FadeTransition(
              opacity: _fadeAnimation,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0FDFA),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.school_rounded,
                      size: 24,
                      color: const Color(0xFF4CAF50),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      widget.studyProgram,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF4CAF50),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            // Status Akademik
            const Text(
              'Status Akademik',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2937),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              elevation: 2,
              color: const Color(0xFFF8F9FA),
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(
                      Icons.calendar_today,
                      color: Colors.green[700],
                    ),
                    title: Text('Semester: ${studentDetails['semester']}'),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.star, color: Colors.green[700]),
                    title: Text('IPK: ${studentDetails['gpa']}'),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.check_circle, color: Colors.green[700]),
                    title: Text('Status: ${studentDetails['status']}'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============== WIDGET CARD PROFIL MAHASISWA ==============
// Tetap sama, tapi onDetailPressed sekarang langsung navigasi
class StudentProfileCard extends StatefulWidget {
  final String name;
  final String nim;
  final String studyProgram;
  final String imageUrl;
  final VoidCallback onDetailPressed;

  const StudentProfileCard({
    super.key,
    required this.name,
    required this.nim,
    required this.studyProgram,
    required this.imageUrl,
    required this.onDetailPressed,
  });

  @override
  State<StudentProfileCard> createState() => _StudentProfileCardState();
}

class _StudentProfileCardState extends State<StudentProfileCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.97).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _handleTapDown(TapDownDetails details) {
    setState(() => _isPressed = true);
    _animationController.forward();
  }

  void _handleTapUp(TapUpDetails details) {
    setState(() => _isPressed = false);
    _animationController.reverse();
    widget.onDetailPressed();
  }

  void _handleTapCancel() {
    setState(() => _isPressed = false);
    _animationController.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: Card(
        elevation: _isPressed ? 1 : 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        color: const Color(0xFFF8F9FA),
        child: InkWell(
          splashColor: Colors.blue.withOpacity(0.1),
          highlightColor: Colors.blue.withOpacity(0.05),
          borderRadius: BorderRadius.circular(16),
          onTapDown: _handleTapDown,
          onTapUp: _handleTapUp,
          onTapCancel: _handleTapCancel,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Hero(
                  tag: 'profile_image_${widget.nim}',
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.blue.withOpacity(0.2),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: CircleAvatar(
                      radius: 50,
                      backgroundColor: const Color(0xFFE0F2FE),
                      child: Icon(
                        Icons.person,
                        size: 80,
                        color: const Color(0xFF60A5FA),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  widget.name,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F2937),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEFF6FF),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    widget.nim,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF4299E1),
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0FDFA),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.school_rounded,
                        size: 20,
                        color: const Color(0xFF4CAF50),
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          widget.studyProgram,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF4CAF50),
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: widget.onDetailPressed,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text(
                          'Lihat Detail',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(width: 8),
                        Icon(Icons.arrow_forward_rounded, size: 20),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============== HALAMAN LIST MAHASISWA ==============
// Diperbarui dengan data dummy yang sesuai untuk detail
class StudentProfileListScreen extends StatelessWidget {
  const StudentProfileListScreen({super.key});

  // Data dummy untuk beberapa mahasiswa
  static final List<Map<String, String>> studentsData = [
    {
      'name': 'Muhammad Dwiki Ramadani',
      'nim': '221080200030',
      'studyProgram': 'Informatika',
      'imageUrl': 'https://i.pravatar.cc/150?img=12',
    },
    {
      'name': 'Yurida Zani',
      'nim': '22108020001',
      'studyProgram': 'Informatika',
      'imageUrl': 'https://i.pravatar.cc/150?img=68',
    },
    {
      'name': 'Ali Sofyan',
      'nim': '221080200067',
      'studyProgram': 'Informatika',
      'imageUrl': 'https://i.pravatar.cc/150?img=45',
    },
    {
      'name': 'Aulia Zamaira',
      'nim': '221080200018',
      'studyProgram': 'Informatika',
      'imageUrl': 'https://i.pravatar.cc/150?img=33',
    },
    {
      'name': 'Dimas Hammam Abdillah',
      'nim': '221080200048',
      'studyProgram': 'Informatika',
      'imageUrl': 'https://i.pravatar.cc/150?img=11',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Mahasiswa'),
        centerTitle: true,
        backgroundColor: const Color(0xFF60A5FA),
        foregroundColor: const Color(0xFFFFFFFF),
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: studentsData.length,
        itemBuilder: (context, index) {
          final student = studentsData[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: StudentProfileCard(
              name: student['name']!,
              nim: student['nim']!,
              studyProgram: student['studyProgram']!,
              imageUrl: student['imageUrl']!,
              onDetailPressed: () {
                Navigator.of(context).push(
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) =>
                        StudentDetailScreen(
                          name: student['name']!,
                          nim: student['nim']!,
                          studyProgram: student['studyProgram']!,
                          imageUrl: student['imageUrl']!,
                        ),
                    transitionsBuilder:
                        (context, animation, secondaryAnimation, child) {
                          const begin = 0.0;
                          const end = 1.0;
                          const curve = Curves.easeInOut;
                          var tween = Tween(begin: begin, end: end).animate(
                            CurvedAnimation(parent: animation, curve: curve),
                          );
                          return FadeTransition(opacity: tween, child: child);
                        },
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

// Catatan Pengembangan:
// - Bagian detail (StudentDetailScreen) dikembangkan dengan status akademik.
// - Ditambahkan animasi fade dan slide untuk elemen utama saat load.
// - Data dummy diperluas untuk mendukung detail lengkap.
// - Styling tetap menggunakan warna lembut, elevation rendah (2-3), padding/margin proporsional, border radius 12-20px.
// - Kode mengikuti best practices: Animasi dengan controller, penggunaan ThemeData, struktur modular.
// - Nilai UX: Warna lembut, Bayangan ringan (elevation rendah), Jarak antar elemen proporsional.
// - Diperbarui dengan saran skema warna: Background #F3F4F6, Header/Tombol #60A5FA, Badge NIM teks #4299E1, Badge Jurusan background #F0FDFA dan teks/ikon #4CAF50.
// - Perubahan baru: Avatar placeholder menjadi biru soft (#E0F2FE background, #60A5FA icon), card background menjadi off-white (#F8F9FA), subtle shadow sudah ada via elevation.
