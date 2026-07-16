import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Talenta-ID',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF6F8FB),
        primaryColor: const Color(0xFF5A4FCF),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF5A4FCF),
          primary: const Color(0xFF5A4FCF),
          secondary: const Color(0xFF0EA5E9),
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const TalentaIdScreen(),
    );
  }
}

// Major Model representation
class Major {
  final String id;
  final String title;
  final String desc;
  final List<String> careers;
  final String advice;
  final Map<String, int> gradesWeight;
  final Map<String, int> riasecWeight;
  int score;

  Major({
    required this.id,
    required this.title,
    required this.desc,
    required this.careers,
    required this.advice,
    required this.gradesWeight,
    required this.riasecWeight,
    this.score = 0,
  });
}

class TalentaIdScreen extends StatefulWidget {
  const TalentaIdScreen({super.key});

  @override
  State<TalentaIdScreen> createState() => _TalentaIdScreenState();
}

class _TalentaIdScreenState extends State<TalentaIdScreen> {
  int currentStep = 0; // 0: Welcome, 1: Grades, 2: Survey, 3: Loading, 4: Results

  // Form states
  final TextEditingController nameController = TextEditingController();
  final TextEditingController schoolController = TextEditingController();
  
  final Map<String, double> grades = {
    'logika': 70.0,
    'bahasa': 70.0,
    'sains': 70.0,
    'sosial': 70.0,
    'seni': 70.0,
  };

  final Map<String, int> survey = {
    'R': 0,
    'I': 0,
    'A': 0,
    'S': 0,
    'E': 0,
    'C': 0,
  };

  // AI loading progression states
  int loadingProgressIndex = 0;
  final List<String> loadingSteps = [
    'Membaca profil akademik siswa...',
    'Mengevaluasi dominasi RIASEC...',
    'Memetakan kecocokan 12+ prodi...',
    'Menyusun saran & roadmap karir...',
  ];

  // Recommendations result
  Major? primaryMajor;
  Major? secondaryMajor;

  // Majors Database matching index.html
  final List<Major> majorsDatabase = [
    Major(
      id: "informatics",
      title: "Teknik Informatika / Ilmu Komputer",
      desc: "Mempelajari rekayasa perangkat lunak, algoritma, pemrograman, sistem jaringan, dan kecerdasan buatan (AI) untuk memecahkan berbagai tantangan teknologi masa kini.",
      careers: ["Software Engineer / Developer", "Data Scientist", "Cyber Security Specialist", "Machine Learning Engineer"],
      advice: "Fokuslah memperdalam logika matematika, struktur data, dan mulailah belajar bahasa pemrograman praktis seperti Python atau JavaScript.",
      gradesWeight: { 'logika': 10, 'sains': 7, 'bahasa': 4, 'sosial': 3, 'seni': 3 },
      riasecWeight: { 'R': 7, 'I': 10, 'A': 3, 'S': 3, 'E': 4, 'C': 6 }
    ),
    Major(
      id: "is",
      title: "Sistem Informasi",
      desc: "Menggabungkan keilmuan komputer dengan aspek bisnis dan manajemen. Fokus pada analisis kebutuhan sistem informasi yang dibutuhkan oleh perusahaan.",
      careers: ["IT Business Analyst", "Product Manager", "Database Administrator", "ERP Consultant"],
      advice: "Latihlah komunikasi dua arah dan pelajari cara menganalisis proses bisnis di samping dasar-dasar basis data.",
      gradesWeight: { 'logika': 8, 'bahasa': 7, 'sains': 5, 'sosial': 8, 'seni': 4 },
      riasecWeight: { 'R': 4, 'I': 8, 'A': 4, 'S': 5, 'E': 8, 'C': 7 }
    ),
    Major(
      id: "dkv",
      title: "Desain Komunikasi Visual (DKV)",
      desc: "Mempelajari seni komunikasi visual secara estetik melalui media cetak maupun digital, ilustrasi, videografi, tipografi, serta perancangan branding.",
      careers: ["UI/UX Designer", "Graphic Designer", "Illustrator / Concept Artist", "Creative Director"],
      advice: "Mulai buat portofolio karya visual Anda secara rutin di platform portofolio seperti Behance atau Dribbble.",
      gradesWeight: { 'logika': 4, 'bahasa': 6, 'sains': 3, 'sosial': 5, 'seni': 10 },
      riasecWeight: { 'R': 6, 'I': 4, 'A': 10, 'S': 4, 'E': 6, 'C': 3 }
    ),
    Major(
      id: "management",
      title: "Manajemen Bisnis / Kewirausahaan",
      desc: "Mempelajari perencanaan, pengelolaan, operasional, pemasaran, keuangan, serta pembentukan strategi dalam memimpin suatu organisasi atau startup.",
      careers: ["Business Development", "Entrepreneur / Pendiri Bisnis", "Marketing Executive", "Product Manager"],
      advice: "Asahlah jiwa kepemimpinan melalui organisasi dan latih keterampilan bernegosiasi serta presentasi publik.",
      gradesWeight: { 'logika': 7, 'bahasa': 8, 'sains': 4, 'sosial': 10, 'seni': 4 },
      riasecWeight: { 'R': 3, 'I': 5, 'A': 4, 'S': 6, 'E': 10, 'C': 7 }
    ),
    Major(
      id: "accounting",
      title: "Akuntansi",
      desc: "Mempelajari metode pencatatan transaksi keuangan, penyusunan laporan keuangan terstandar, audit kelayakan, perpajakan, dan analisis anggaran.",
      careers: ["Auditor Eksternal / Internal", "Financial Analyst", "Tax Consultant", "Corporate Accountant"],
      advice: "Biasakan melatih akurasi ketelitian, pelajari spreadsheet (Excel tingkat lanjut), dan regulasi keuangan dasar.",
      gradesWeight: { 'logika': 8, 'bahasa': 6, 'sains': 4, 'sosial': 9, 'seni': 2 },
      riasecWeight: { 'R': 3, 'I': 5, 'A': 2, 'S': 4, 'E': 8, 'C': 10 }
    ),
    Major(
      id: "comm",
      title: "Ilmu Komunikasi / Hubungan Internasional",
      desc: "Mempelajari seni penyampaian pesan, komunikasi massa, diplomasi global, negosiasi tingkat tinggi, penulisan berita, dan manajemen hubungan publik.",
      careers: ["Public Relations Specialist", "Diplomat / Konsulat", "Journalist / Content Creator", "Corporate Communicator"],
      advice: "Asahlah penguasaan bahasa asing secara fasih (terutama bahasa Inggris) dan tingkatkan keterampilan berbicara di depan umum.",
      gradesWeight: { 'logika': 4, 'bahasa': 10, 'sains': 3, 'sosial': 9, 'seni': 5 },
      riasecWeight: { 'R': 2, 'I': 6, 'A': 5, 'S': 9, 'E': 9, 'C': 4 }
    ),
    Major(
      id: "psychology",
      title: "Psikologi",
      desc: "Mempelajari proses mental, perilaku manusia, serta dinamika interaksi interpersonal dalam lingkup individu, kelompok, maupun instansi.",
      careers: ["HRD Specialist / Talent Acquisition", "Mental Health Counselor", "Market Researcher", "Trainer / Motivator"],
      advice: "Kembangkan empati serta kemampuan mendengar aktif, serta mulailah membaca tulisan ilmiah seputar perilaku manusia.",
      gradesWeight: { 'logika': 6, 'bahasa': 8, 'sains': 7, 'sosial': 10, 'seni': 4 },
      riasecWeight: { 'R': 2, 'I': 8, 'A': 4, 'S': 10, 'E': 6, 'C': 5 }
    ),
    Major(
      id: "medical",
      title: "Kedokteran & Farmasi",
      desc: "Mempelajari diagnosis penyakit pada tubuh manusia, teknik pemeliharaan kesehatan, resep pengobatan, anatomi tubuh, dan formulasi obat-obatan kimia hayati.",
      careers: ["Dokter Umum / Dokter Spesialis", "Apoteker / Farmasis", "Clinical Researcher", "Healthcare Consultant"],
      advice: "Fokuslah mendalami ilmu biologi dan kimia rapot Anda. Latihlah daya tahan belajar yang tinggi dan kedisiplinan.",
      gradesWeight: { 'logika': 8, 'bahasa': 7, 'sains': 10, 'sosial': 6, 'seni': 3 },
      riasecWeight: { 'R': 5, 'I': 10, 'A': 2, 'S': 9, 'E': 4, 'C': 6 }
    ),
    Major(
      id: "architecture",
      title: "Teknik Sipil / Arsitektur",
      desc: "Mempelajari tata letak perancangan struktur bangunan yang fungsional, aman secara fisika bangunan, dan memiliki keindahan visual/nilai estetika arsitektural.",
      careers: ["Architect", "Civil Engineer", "Project Planner", "Quantity Surveyor"],
      advice: "Latihlah pemahaman spasial Anda dengan mencoba merancang 3D menggunakan software CAD atau menggambar perspektif secara manual.",
      gradesWeight: { 'logika': 8, 'bahasa': 5, 'sains': 8, 'sosial': 4, 'seni': 8 },
      riasecWeight: { 'R': 9, 'I': 8, 'A': 7, 'S': 3, 'E': 5, 'C': 4 }
    ),
    Major(
      id: "statistics",
      title: "Statistika / Aktuaria",
      desc: "Berfokus pada analisis data matematika, pengolahan model statistik, penafsiran probabilitas, dan proyeksi manajemen risiko keuangan industri asuransi.",
      careers: ["Data Analyst / Business Intelligence", "Actuarial Specialist", "Risk Analyst", "Quantitative Analyst"],
      advice: "Tingkatkan kemahiran kalkulus Anda dan kuasai dasar pemodelan data menggunakan bantuan program komputer.",
      gradesWeight: { 'logika': 10, 'bahasa': 5, 'sains': 7, 'sosial': 7, 'seni': 2 },
      riasecWeight: { 'R': 4, 'I': 9, 'A': 2, 'S': 4, 'E': 6, 'C': 9 }
    }
  ];

  // Helper for Grade Visual Badging
  String getGradeLabel(double value) {
    if (value >= 90) return 'Sangat Baik';
    if (value >= 75) return 'Baik';
    if (value >= 60) return 'Cukup';
    return 'Kurang';
  }

  Color getGradeColor(double value) {
    if (value >= 90) return const Color(0xFF22C55E); // Green
    if (value >= 75) return const Color(0xFF5A4FCF); // Purple
    if (value >= 60) return const Color(0xFF0EA5E9); // Blue
    return const Color(0xFFEF4444); // Red
  }

  void executeRecommendationAlgorithm() {
    // Convert 1-5 RIASEC raw scores to 0-100 scale
    final Map<String, double> normalizedRiasec = {};
    survey.forEach((key, val) {
      normalizedRiasec[key] = ((val - 1) / 4.0) * 100.0;
    });

    final List<Major> calculatedList = [];

    for (var major in majorsDatabase) {
      // 1. Academic Score (weighted)
      double gradeSum = 0;
      double gradeWeightSum = 0;
      major.gradesWeight.forEach((subj, weight) {
        gradeSum += (grades[subj] ?? 70.0) * weight;
        gradeWeightSum += weight;
      });
      double academicScore = gradeSum / gradeWeightSum;

      // 2. Interest Score (weighted)
      double interestSum = 0;
      double interestWeightSum = 0;
      major.riasecWeight.forEach((code, weight) {
        interestSum += (normalizedRiasec[code] ?? 50.0) * weight;
        interestWeightSum += weight;
      });
      double interestScore = interestSum / interestWeightSum;

      // 3. Match Score: 40% Academic + 60% Interest
      double finalMatch = (academicScore * 0.4) + (interestScore * 0.6);
      int score = finalMatch.round();
      if (score > 99) score = 99;

      calculatedList.add(
        Major(
          id: major.id,
          title: major.title,
          desc: major.desc,
          careers: major.careers,
          advice: major.advice,
          gradesWeight: major.gradesWeight,
          riasecWeight: major.riasecWeight,
          score: score,
        ),
      );
    }

    // Sort descending
    calculatedList.sort((a, b) => b.score.compareTo(a.score));

    setState(() {
      primaryMajor = calculatedList[0];
      secondaryMajor = calculatedList[1];
    });
  }

  void startLoadingSimulation() {
    setState(() {
      currentStep = 3;
      loadingProgressIndex = 0;
    });

    // Step-by-step timer transitions
    Future.delayed(const Duration(milliseconds: 700), () {
      if (mounted) setState(() => loadingProgressIndex = 1);
    });
    Future.delayed(const Duration(milliseconds: 1400), () {
      if (mounted) setState(() => loadingProgressIndex = 2);
    });
    Future.delayed(const Duration(milliseconds: 2100), () {
      if (mounted) setState(() => loadingProgressIndex = 3);
    });
    Future.delayed(const Duration(milliseconds: 2800), () {
      if (mounted) {
        executeRecommendationAlgorithm();
        setState(() => currentStep = 4);
      }
    });
  }

  void resetSurvey() {
    setState(() {
      nameController.clear();
      schoolController.clear();
      grades.updateAll((key, value) => 70.0);
      survey.updateAll((key, value) => 0);
      primaryMajor = null;
      secondaryMajor = null;
      currentStep = 0;
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    schoolController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // --- GLOBAL HEADER ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF5A4FCF), Color(0xFF0EA5E9)],
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(Icons.psychology, color: Colors.white, size: 20),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        "Talenta-ID",
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 18,
                          color: Color(0xFF1E293B),
                        ),
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: resetSurvey,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFF5A4FCF).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.rotate_left, size: 13, color: Color(0xFF5A4FCF)),
                          SizedBox(width: 4),
                          Text(
                            "Reset",
                            style: TextStyle(
                              fontSize: 11,
                              color: Color(0xFF5A4FCF),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),

            // --- STEP TRACKER BAR ---
            if (currentStep > 0 && currentStep < 4)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 4.0),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Row(
                    children: [
                      _buildStepIndicator(1, "Rapor", currentStep >= 1),
                      _buildStepLine(currentStep >= 2),
                      _buildStepIndicator(2, "Minat", currentStep >= 2),
                      _buildStepLine(currentStep >= 3),
                      _buildStepIndicator(3, "AI", currentStep >= 3),
                    ],
                  ),
                ),
              ),

            // --- MAIN SCREENS ---
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20.0),
                child: _buildScreenContent(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepIndicator(int stepNum, String title, bool activeOrCompleted) {
    bool isCompleted = activeOrCompleted && currentStep > stepNum;
    return Row(
      children: [
        CircleAvatar(
          radius: 10,
          backgroundColor: isCompleted
              ? const Color(0xFF22C55E)
              : activeOrCompleted
                  ? const Color(0xFF5A4FCF)
                  : const Color(0xFFE2E8F0),
          child: isCompleted
              ? const Icon(Icons.check, size: 10, color: Colors.white)
              : Text(
                  "$stepNum",
                  style: TextStyle(
                    fontSize: 10,
                    color: activeOrCompleted ? Colors.white : const Color(0xFF64748B),
                    fontWeight: FontWeight.bold,
                  ),
                ),
        ),
        const SizedBox(width: 6),
        Text(
          title,
          style: TextStyle(
            fontSize: 11,
            color: activeOrCompleted ? const Color(0xFF1E293B) : const Color(0xFF64748B),
            fontWeight: FontWeight.bold,
          ),
        )
      ],
    );
  }

  Widget _buildStepLine(bool active) {
    return Expanded(
      child: Container(
        height: 2,
        margin: const EdgeInsets.symmetric(horizontal: 8),
        color: active ? const Color(0xFF5A4FCF) : const Color(0xFFE2E8F0),
      ),
    );
  }

  Widget _buildScreenContent() {
    switch (currentStep) {
      case 0:
        return _buildWelcomeScreen();
      case 1:
        return _buildGradesScreen();
      case 2:
        return _buildSurveyScreen();
      case 3:
        return _buildLoadingScreen();
      case 4:
        return _buildResultsScreen();
      default:
        return _buildWelcomeScreen();
    }
  }

  // SCREEN 0: Welcome
  Widget _buildWelcomeScreen() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: 10),
        // Badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFF5A4FCF).withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(radius: 3, backgroundColor: Color(0xFF5A4FCF)),
              SizedBox(width: 8),
              Text(
                "INTELLIGENT DIAGNOSTIC",
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF5A4FCF),
                  letterSpacing: 1.0,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        // Title
        RichText(
          textAlign: TextAlign.center,
          text: const TextSpan(
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w900,
              color: Color(0xFF1E293B),
              height: 1.25,
            ),
            children: [
              TextSpan(text: "Temukan Jurusan\nKuliah "),
              TextSpan(
                text: "Berbasis AI",
                style: TextStyle(color: Color(0xFF5A4FCF)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          "Asesmen cerdas memadukan nilai akademik rapot dan kuesioner profil psikografis RIASEC secara akurat.",
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.grey, fontSize: 13, height: 1.5),
        ),
        const SizedBox(height: 30),
        // Pulsing brain visual placeholder
        Center(
          child: Container(
            width: 140,
            height: 140,
            decoration: BoxDecoration(
              color: const Color(0xFF5A4FCF).withOpacity(0.06),
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Text(
                "🧠",
                style: TextStyle(fontSize: 64),
              ),
            ),
          ),
        ),
        const SizedBox(height: 40),
        // Features list
        _buildFeatureItem(Icons.analytics_outlined, "Nilai Akademik", "Evaluasi rapor dalam 5 kategori dasar"),
        const SizedBox(height: 12),
        _buildFeatureItem(Icons.assignment_ind_outlined, "Holland RIASEC", "Memetakan minat psikologis aktivitas"),
        const SizedBox(height: 12),
        _buildFeatureItem(Icons.route_outlined, "Double Recommendation", "Menampilkan pilihan utama & cadangan"),
        const SizedBox(height: 30),
        // CTA Button
        SizedBox(
          width: double.infinity,
          height: 55,
          child: ElevatedButton(
            onPressed: () => setState(() => currentStep = 1),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF5A4FCF),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              elevation: 4,
              shadowColor: const Color(0xFF5A4FCF).withOpacity(0.4),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Mulai Analisis Minat Bakat", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                SizedBox(width: 8),
                Icon(Icons.arrow_forward, size: 18),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFeatureItem(IconData icon, String title, String desc) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFF5A4FCF).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: const Color(0xFF5A4FCF), size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                const SizedBox(height: 2),
                Text(desc, style: const TextStyle(color: Colors.grey, fontSize: 10.5)),
              ],
            ),
          )
        ],
      ),
    );
  }

  // SCREEN 1: Grades Input
  Widget _buildGradesScreen() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Profil & Nilai Rapor",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF1E293B)),
        ),
        const SizedBox(height: 4),
        const Text(
          "Lengkapi identitas dasar dan geser slider nilai semester terakhir Anda.",
          style: TextStyle(color: Colors.grey, fontSize: 12),
        ),
        const SizedBox(height: 20),
        // Student Info
        TextField(
          controller: nameController,
          decoration: InputDecoration(
            labelText: 'Nama Lengkap',
            labelStyle: const TextStyle(fontSize: 12),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: schoolController,
          decoration: InputDecoration(
            labelText: 'Sekolah Asal / Kelas',
            labelStyle: const TextStyle(fontSize: 12),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
        ),
        const SizedBox(height: 24),
        const Text(
          "Nilai Rapor Semester Terakhir",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF1E293B)),
        ),
        const Divider(color: Color(0xFFE2E8F0), height: 16),
        // Grades list with sliders
        _buildGradeSlider('logika', 'Logika & Matematika', 'Coding, Geometri, Aljabar'),
        _buildGradeSlider('bahasa', 'Bahasa & Komunikasi', 'Indonesian, English, Debat'),
        _buildGradeSlider('sains', 'Sains & Eksperimen', 'Biologi, Kimia, Riset Fisika'),
        _buildGradeSlider('sosial', 'Sosial & Ekonomi', 'IPS, Sosiologi, Bisnis, Pajak'),
        _buildGradeSlider('seni', 'Seni & Kreativitas', 'Desain Rupa, Musik, Kerajinan'),
        
        const SizedBox(height: 20),
        // Footer Buttons
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            OutlinedButton(
              onPressed: () => setState(() => currentStep = 0),
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                side: const BorderSide(color: Color(0xFFE2E8F0)),
              ),
              child: const Text("Kembali", style: TextStyle(color: Color(0xFF1E293B))),
            ),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.trim().isEmpty || schoolController.text.trim().isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Silakan lengkapi nama dan asal sekolah.')),
                  );
                  return;
                }
                setState(() => currentStep = 2);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF5A4FCF),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
              child: const Row(
                children: [
                  Text("Lanjut ke Minat"),
                  SizedBox(width: 6),
                  Icon(Icons.arrow_forward, size: 14),
                ],
              ),
            ),
          ],
        )
      ],
    );
  }

  Widget _buildGradeSlider(String key, String title, String subText) {
    double value = grades[key] ?? 70.0;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: getGradeColor(value).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  getGradeLabel(value),
                  style: TextStyle(fontSize: 9, color: getGradeColor(value), fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(subText, style: const TextStyle(color: Colors.grey, fontSize: 9.5)),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.calculate_outlined, size: 16, color: Color(0xFF5A4FCF)),
              Expanded(
                child: Slider(
                  value: value,
                  min: 0,
                  max: 100,
                  divisions: 100,
                  activeColor: const Color(0xFF5A4FCF),
                  inactiveColor: const Color(0xFFE2E8F0),
                  onChanged: (newVal) {
                    setState(() {
                      grades[key] = newVal;
                    });
                  },
                ),
              ),
              Text(
                "${value.round()}",
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1E293B)),
              )
            ],
          )
        ],
      ),
    );
  }

  // SCREEN 2: Holland RIASEC Survey
  Widget _buildSurveyScreen() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Kuesioner Minat Aktivitas",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF1E293B)),
        ),
        const SizedBox(height: 4),
        const Text(
          "Pilih tingkat ketertarikan Anda pada aktivitas pekerjaan berikut.",
          style: TextStyle(color: Colors.grey, fontSize: 12),
        ),
        const SizedBox(height: 20),
        
        _buildSurveyQuestionCard('R', Icons.build, "Realistic", "Merakit komponen elektronik, membongkar mesin mekanik, atau memotong material teknik."),
        _buildSurveyQuestionCard('I', Icons.search, "Investigative", "Menganalisis baris kode program komputer, merumuskan rumus logika, atau mengkaji jurnal riset."),
        _buildSurveyQuestionCard('A', Icons.palette, "Artistic", "Menggambar ilustrasi orisinil, menata elemen desain grafis digital, atau mengarang sajak kreatif."),
        _buildSurveyQuestionCard('S', Icons.people, "Social", "Konseling curhat teman sebaya, membina pengajaran murid, atau ikut kepengurusan aksi sosial kemanusiaan."),
        _buildSurveyQuestionCard('E', Icons.trending_up, "Enterprising", "Menjual ide produk kewirausahaan, memimpin presentasi orasi kelompok, atau menawar kesepakatan bisnis."),
        _buildSurveyQuestionCard('C', Icons.assignment, "Conventional", "Mengarsipkan berkas data dokumen perkantoran, menata laporan audit kas keuangan, atau menaati Standard Operating Procedure (SOP)."),

        const SizedBox(height: 20),
        // Footer Buttons
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            OutlinedButton(
              onPressed: () => setState(() => currentStep = 1),
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                side: const BorderSide(color: Color(0xFFE2E8F0)),
              ),
              child: const Text("Kembali", style: TextStyle(color: Color(0xFF1E293B))),
            ),
            ElevatedButton(
              onPressed: () {
                final unanswered = survey.keys.where((k) => survey[k] == 0).toList();
                if (unanswered.isNotEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Harap lengkapi semua kuesioner minat.')),
                  );
                  return;
                }
                startLoadingSimulation();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF5A4FCF),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
              child: const Row(
                children: [
                  Text("Analisis Hasil"),
                  SizedBox(width: 6),
                  Icon(Icons.auto_awesome, size: 14),
                ],
              ),
            ),
          ],
        )
      ],
    );
  }

  Widget _buildSurveyQuestionCard(String code, IconData icon, String title, String question) {
    int currentVal = survey[code] ?? 0;
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: currentVal > 0 ? const Color(0xFF22C55E).withOpacity(0.5) : const Color(0xFFE2E8F0),
          width: currentVal > 0 ? 1.5 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: const Color(0xFF5A4FCF).withOpacity(0.08),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: const Color(0xFF5A4FCF), size: 18),
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF1E293B)),
              )
            ],
          ),
          const SizedBox(height: 8),
          Text(
            question,
            style: const TextStyle(fontSize: 11, color: Color(0xFF64748B), height: 1.4),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildRatingOptionButton(code, 1, "🤮 Benci"),
              _buildRatingOptionButton(code, 3, "😐 Netral"),
              _buildRatingOptionButton(code, 5, "😍 Suka"),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildRatingOptionButton(String code, int val, String text) {
    bool isSelected = survey[code] == val;
    return GestureDetector(
      onTap: () {
        setState(() {
          survey[code] = val;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF5A4FCF) : Colors.white,
          border: Border.all(color: isSelected ? const Color(0xFF5A4FCF) : const Color(0xFFE2E8F0)),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            color: isSelected ? Colors.white : const Color(0xFF64748B),
          ),
        ),
      ),
    );
  }

  // SCREEN 3: AI Loading Simulation
  Widget _buildLoadingScreen() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 40.0),
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 90,
                height: 90,
                child: CircularProgressIndicator(
                  value: (loadingProgressIndex + 1) / 4.0,
                  strokeWidth: 4,
                  valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF5A4FCF)),
                  backgroundColor: const Color(0xFFE2E8F0),
                ),
              ),
              const Text("🧠", style: TextStyle(fontSize: 36)),
            ],
          ),
          const SizedBox(height: 30),
          const Text(
            "AI Menganalisis Profil Siswa...",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1E293B)),
          ),
          const SizedBox(height: 8),
          const Text(
            "Mengevaluasi kecocokan akademik & psikografis",
            style: TextStyle(color: Colors.grey, fontSize: 11),
          ),
          const SizedBox(height: 30),
          // Loading steps indicators
          Container(
            width: 250,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Column(
              children: List.generate(loadingSteps.length, (idx) {
                bool isDone = loadingProgressIndex > idx;
                bool isCurrent = loadingProgressIndex == idx;
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6.0),
                  child: Row(
                    children: [
                      Icon(
                        isDone
                            ? Icons.check_circle
                            : isCurrent
                                ? Icons.pending_outlined
                                : Icons.circle_outlined,
                        color: isDone
                            ? const Color(0xFF22C55E)
                            : isCurrent
                                ? const Color(0xFF5A4FCF)
                                : const Color(0xFFCBD5E1),
                        size: 14,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        loadingSteps[idx],
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
                          color: isCurrent
                              ? const Color(0xFF5A4FCF)
                              : isDone
                                  ? const Color(0xFF1E293B)
                                  : const Color(0xFF64748B),
                        ),
                      )
                    ],
                  ),
                );
              }),
            ),
          )
        ],
      ),
    );
  }

  // SCREEN 4: Results Dashboard
  Widget _buildResultsScreen() {
    if (primaryMajor == null || secondaryMajor == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Column(
            children: [
              const Text(
                "Rekomendasi Penjurusan Anda",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF1E293B)),
              ),
              const SizedBox(height: 8),
              // Student Info card
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFF5A4FCF).withOpacity(0.08),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.school, size: 16, color: Color(0xFF5A4FCF)),
                    const SizedBox(width: 8),
                    Text(
                      nameController.text,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Color(0xFF1E293B)),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      "(${schoolController.text})",
                      style: const TextStyle(fontSize: 11, color: Color(0xFF5A4FCF)),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 25),

        // 1. Primary Major Card
        _buildResultMajorCard(primaryMajor!, true),
        const SizedBox(height: 16),
        // 2. Secondary Major Card
        _buildResultMajorCard(secondaryMajor!, false),
        const SizedBox(height: 24),

        // 3. Mini Analytics Bar Charts for RIASEC Profile
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Peta Distribusi Minat RIASEC", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              const Divider(color: Color(0xFFE2E8F0), height: 16),
              _buildRiasecBar("R - Realistic", survey['R'] ?? 1),
              _buildRiasecBar("I - Investigative", survey['I'] ?? 1),
              _buildRiasecBar("A - Artistic", survey['A'] ?? 1),
              _buildRiasecBar("S - Social", survey['S'] ?? 1),
              _buildRiasecBar("E - Enterprising", survey['E'] ?? 1),
              _buildRiasecBar("C - Conventional", survey['C'] ?? 1),
            ],
          ),
        ),

        const SizedBox(height: 24),
        // 4. Learning roadmap
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Roadmap Langkah Kuliah", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              const Divider(color: Color(0xFFE2E8F0), height: 16),
              _buildRoadmapItem("Tahun 1", "Pondasi dasar ilmu ${primaryMajor!.title.split('/')[0].trim()}."),
              _buildRoadmapItem("Tahun 2", "Bangun proyek mandiri & portofolio karya."),
              _buildRoadmapItem("Tahun 3", "Lakukan kegiatan magang industri & sertifikasi."),
              _buildRoadmapItem("Tahun 4", "Kerjakan tugas akhir pemecahan masalah dunia nyata."),
            ],
          ),
        ),

        const SizedBox(height: 30),
        // Restart Button
        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton.icon(
            onPressed: resetSurvey,
            icon: const Icon(Icons.refresh),
            label: const Text("Tes Ulang", style: TextStyle(fontWeight: FontWeight.bold)),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF5A4FCF),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
            ),
          ),
        )
      ],
    );
  }

  Widget _buildResultMajorCard(Major major, bool isPrimary) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isPrimary ? const Color(0xFF5A4FCF) : const Color(0xFFE2E8F0),
          width: isPrimary ? 2 : 1,
        ),
        boxShadow: isPrimary
            ? [BoxShadow(color: const Color(0xFF5A4FCF).withOpacity(0.08), blurRadius: 15, offset: const Offset(0, 4))]
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isPrimary ? "REKOMENDASI UTAMA" : "REKOMENDASI CADANGAN",
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1,
                        color: isPrimary ? const Color(0xFF5A4FCF) : const Color(0xFF0EA5E9),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      major.title,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1E293B)),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: (isPrimary ? const Color(0xFF5A4FCF) : const Color(0xFF0EA5E9)).withOpacity(0.08),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.stars,
                      size: 12,
                      color: isPrimary ? const Color(0xFF5A4FCF) : const Color(0xFF0EA5E9),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      "${major.score}% Match",
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.bold,
                        color: isPrimary ? const Color(0xFF5A4FCF) : const Color(0xFF0EA5E9),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            major.desc,
            style: const TextStyle(fontSize: 11.5, color: Color(0xFF64748B), height: 1.4),
          ),
          const SizedBox(height: 12),
          const Text("Prospek Pekerjaan:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11)),
          const SizedBox(height: 4),
          Wrap(
            spacing: 6,
            runSpacing: 4,
            children: major.careers.map((c) {
              return Chip(
                label: Text(c, style: const TextStyle(fontSize: 9.5)),
                padding: EdgeInsets.zero,
                labelPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                backgroundColor: const Color(0xFFF1F5F9),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20), side: BorderSide.none),
              );
            }).toList(),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: (isPrimary ? const Color(0xFF5A4FCF) : const Color(0xFF0EA5E9)).withOpacity(0.05),
              borderRadius: BorderRadius.circular(8),
              border: Border(
                left: BorderSide(
                  color: isPrimary ? const Color(0xFF5A4FCF) : const Color(0xFF0EA5E9),
                  width: 3.5,
                ),
              ),
            ),
            child: Text(
              major.advice,
              style: TextStyle(
                fontSize: 10.5,
                height: 1.4,
                color: isPrimary ? const Color(0xFF4338CA) : const Color(0xFF0369A1),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildRiasecBar(String label, int val) {
    double percent = (val / 5.0);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(fontSize: 10.5, color: Color(0xFF1E293B))),
              Text("${(percent * 100).round()}%", style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 4),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: percent,
              minHeight: 6,
              color: const Color(0xFF5A4FCF),
              backgroundColor: const Color(0xFFF1F5F9),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildRoadmapItem(String year, String desc) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF5A4FCF).withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              year,
              style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Color(0xFF5A4FCF)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              desc,
              style: const TextStyle(fontSize: 11, color: Color(0xFF475569), height: 1.4),
            ),
          )
        ],
      ),
    );
  }
}