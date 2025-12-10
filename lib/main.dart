import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Daftar Sekolah',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const SchoolListScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// ==============================
// MODEL DATA SEKOLAH
// ==============================
class School {
  final String id;
  final String name;
  final String address;
  final String type;
  final String accreditation;
  final int studentCount;
  final String imageUrl;

  School({
    required this.id,
    required this.name,
    required this.address,
    required this.type,
    required this.accreditation,
    required this.studentCount,
    this.imageUrl = 'https://via.placeholder.com/100',
  });
}

class SchoolData {
  static List<School> schools = [
    School(
      id: '1',
      name: 'SD Negeri 1 Jakarta',
      address: 'Jl. Merdeka No. 1, Jakarta Pusat',
      type: 'SD',
      accreditation: 'A',
      studentCount: 450,
      imageUrl: 'https://images.unsplash.com/photo-1523050854058-8df90110c9f1?ixlib=rb-4.0.3&auto=format&fit=crop&w=300&q=80',
    ),
    School(
      id: '2',
      name: 'SMP Negeri 2 Bandung',
      address: 'Jl. Asia Afrika No. 65, Bandung',
      type: 'SMP',
      accreditation: 'A',
      studentCount: 800,
      imageUrl: 'https://images.unsplash.com/photo-1562774053-701939374585?ixlib=rb-4.0.3&auto=format&fit=crop&w=300&q=80',
    ),
    School(
      id: '3',
      name: 'SMA Negeri 3 Surabaya',
      address: 'Jl. Pemuda No. 3, Surabaya',
      type: 'SMA',
      accreditation: 'A',
      studentCount: 1200,
      imageUrl: 'https://images.unsplash.com/photo-1546410531-bb4caa6b424d?ixlib=rb-4.0.3&auto=format&fit=crop&w=300&q=80',
    ),
    School(
      id: '4',
      name: 'SMK Negeri 4 Yogyakarta',
      address: 'Jl. Magelang Km. 4, Yogyakarta',
      type: 'SMK',
      accreditation: 'A',
      studentCount: 950,
      imageUrl: 'https://images.unsplash.com/photo-1519494026892-80bbd2d6fd0d?ixlib=rb-4.0.3&auto=format&fit=crop&w=300&q=80',
    ),
    School(
      id: '5',
      name: 'SD Islam Terpadu Al-Azhar',
      address: 'Jl. Sisingamangaraja, Kebayoran Baru, Jakarta',
      type: 'SD',
      accreditation: 'A',
      studentCount: 600,
      imageUrl: 'https://images.unsplash.com/photo-1523580494863-6f3031224c94?ixlib=rb-4.0.3&auto=format&fit=crop&w=300&q=80',
    ),
    School(
      id: '6',
      name: 'SMP Kristen 1 Medan',
      address: 'Jl. Diponegoro No. 21, Medan',
      type: 'SMP',
      accreditation: 'B',
      studentCount: 700,
      imageUrl: 'https://images.unsplash.com/photo-1498243691581-b145c3f54a5a?ixlib=rb-4.0.3&auto=format&fit=crop&w=300&q=80',
    ),
    School(
      id: '7',
      name: 'SMA Katolik St. Thomas',
      address: 'Jl. Gatot Subroto No. 15, Semarang',
      type: 'SMA',
      accreditation: 'A',
      studentCount: 1100,
      imageUrl: 'https://images.unsplash.com/photo-1519070994522-88c6b756330e?ixlib=rb-4.0.3&auto=format&fit=crop&w=300&q=80',
    ),
    School(
      id: '8',
      name: 'SMK Teknologi Nasional',
      address: 'Jl. Soekarno Hatta No. 9, Malang',
      type: 'SMK',
      accreditation: 'B',
      studentCount: 850,
      imageUrl: 'https://images.unsplash.com/photo-1503676260728-1c00da094a0b?ixlib=rb-4.0.3&auto=format&fit=crop&w=300&q=80',
    ),
    School(
      id: '9',
      name: 'SD Marsudirini',
      address: 'Jl. Matraman Raya No. 77, Jakarta Timur',
      type: 'SD',
      accreditation: 'B',
      studentCount: 350,
      imageUrl: 'https://images.unsplash.com/photo-1524178234883-043d5c3f3cf4?ixlib=rb-4.0.3&auto=format&fit=crop&w=300&q=80',
    ),
    School(
      id: '10',
      name: 'SMP Tarakanita',
      address: 'Jl. Katedral No. 7, Jakarta Pusat',
      type: 'SMP',
      accreditation: 'A',
      studentCount: 750,
      imageUrl: 'https://images.unsplash.com/photo-1541692641319-981cc79ee10a?ixlib=rb-4.0.3&auto=format&fit=crop&w=300&q=80',
    ),
  ];
}

// ==============================
// WIDGET KARTU SEKOLAH
// ==============================
class SchoolCard extends StatelessWidget {
  final School school;

  const SchoolCard({super.key, required this.school});

  Color getAccreditationColor(String accreditation) {
    switch (accreditation) {
      case 'A':
        return Colors.green;
      case 'B':
        return Colors.orange;
      case 'C':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Color getTypeColor(String type) {
    switch (type) {
      case 'SD':
        return Colors.blue;
      case 'SMP':
        return Colors.purple;
      case 'SMA':
        return Colors.teal;
      case 'SMK':
        return Colors.amber;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar Sekolah
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.grey[200],
                image: DecorationImage(
                  image: NetworkImage(school.imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 16),
            // Informasi Sekolah
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nama Sekolah
                  Text(
                    school.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  // Alamat
                  Text(
                    school.address,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  // Badge untuk Tipe dan Akreditasi
                  Row(
                    children: [
                      // Badge Tipe Sekolah
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: getTypeColor(school.type),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          school.type,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      // Badge Akreditasi
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: getAccreditationColor(school.accreditation),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'Akreditasi: ${school.accreditation}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // Jumlah Siswa
                  Row(
                    children: [
                      const Icon(
                        Icons.people,
                        size: 16,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${school.studentCount} siswa',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[700],
                        ),
                      ),
                      const Spacer(),
                      const Icon(
                        Icons.arrow_forward_ios,
                        size: 14,
                        color: Colors.grey,
                      ),
                    ],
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

// ==============================
// SCREEN DAFTAR SEKOLAH
// ==============================
class SchoolListScreen extends StatefulWidget {
  const SchoolListScreen({super.key});

  @override
  State<SchoolListScreen> createState() => _SchoolListScreenState();
}

class _SchoolListScreenState extends State<SchoolListScreen> {
  List<School> filteredSchools = List.from(SchoolData.schools);
  final TextEditingController _searchController = TextEditingController();
  String _selectedType = 'Semua';
  String _selectedAccreditation = 'Semua';

  final List<String> schoolTypes = ['Semua', 'SD', 'SMP', 'SMA', 'SMK'];
  final List<String> accreditations = ['Semua', 'A', 'B', 'C'];

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_filterSchools);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterSchools() {
    final query = _searchController.text.toLowerCase();
    
    setState(() {
      filteredSchools = SchoolData.schools.where((school) {
        final matchesSearch = school.name.toLowerCase().contains(query) ||
            school.address.toLowerCase().contains(query);
        
        final matchesType = _selectedType == 'Semua' || 
            school.type == _selectedType;
        
        final matchesAccreditation = _selectedAccreditation == 'Semua' ||
            school.accreditation == _selectedAccreditation;
        
        return matchesSearch && matchesType && matchesAccreditation;
      }).toList();
    });
  }

  void _showSchoolDetail(School school) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(school.name),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 200,
                  height: 120,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    image: DecorationImage(
                      image: NetworkImage(school.imageUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text('Alamat: ${school.address}'),
              const SizedBox(height: 8),
              Text('Tipe: ${school.type}'),
              const SizedBox(height: 8),
              Text('Akreditasi: ${school.accreditation}'),
              const SizedBox(height: 8),
              Text('Jumlah Siswa: ${school.studentCount}'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  void _showStatistics() {
    final schools = SchoolData.schools;
    int totalStudents = schools.fold(0, (sum, school) => sum + school.studentCount);
    double averageStudents = totalStudents / schools.length;
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Statistik Sekolah'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Total Sekolah:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('${schools.length} sekolah'),
              
              const SizedBox(height: 16),
              const Text(
                'Berdasarkan Tipe:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('SD: ${schools.where((s) => s.type == 'SD').length}'),
              Text('SMP: ${schools.where((s) => s.type == 'SMP').length}'),
              Text('SMA: ${schools.where((s) => s.type == 'SMA').length}'),
              Text('SMK: ${schools.where((s) => s.type == 'SMK').length}'),
              
              const SizedBox(height: 16),
              const Text(
                'Berdasarkan Akreditasi:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('A: ${schools.where((s) => s.accreditation == 'A').length}'),
              Text('B: ${schools.where((s) => s.accreditation == 'B').length}'),
              Text('C: ${schools.where((s) => s.accreditation == 'C').length}'),
              
              const SizedBox(height: 16),
              const Text(
                'Rata-rata Jumlah Siswa:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text('${averageStudents.toStringAsFixed(0)} siswa per sekolah'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Sekolah'),
        centerTitle: true,
        elevation: 2,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: _showStatistics,
            tooltip: 'Statistik',
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Cari nama sekolah atau alamat...',
                  prefixIcon: const Icon(Icons.search, color: Colors.blue),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.all(16),
                ),
              ),
            ),
          ),
          
          // Filter Options
          Container(
            color: Colors.grey[50],
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Tipe Sekolah',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      DropdownButton<String>(
                        value: _selectedType,
                        isExpanded: true,
                        items: schoolTypes.map((type) {
                          return DropdownMenuItem<String>(
                            value: type,
                            child: Text(type),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedType = value!;
                            _filterSchools();
                          });
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Akreditasi',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      DropdownButton<String>(
                        value: _selectedAccreditation,
                        isExpanded: true,
                        items: accreditations.map((acc) {
                          return DropdownMenuItem<String>(
                            value: acc,
                            child: Text(acc),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedAccreditation = value!;
                            _filterSchools();
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // Info jumlah hasil
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${filteredSchools.length} sekolah ditemukan',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                if (_searchController.text.isNotEmpty ||
                    _selectedType != 'Semua' ||
                    _selectedAccreditation != 'Semua')
                  TextButton.icon(
                    onPressed: () {
                      setState(() {
                        _searchController.clear();
                        _selectedType = 'Semua';
                        _selectedAccreditation = 'Semua';
                        filteredSchools = List.from(SchoolData.schools);
                      });
                    },
                    icon: const Icon(Icons.refresh, size: 16),
                    label: const Text('Reset Filter'),
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          
          // Daftar Sekolah
          Expanded(
            child: filteredSchools.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.school,
                          size: 80,
                          color: Colors.grey[300],
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          'Tidak ada sekolah yang ditemukan',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Coba ubah kata kunci pencarian atau filter',
                          style: TextStyle(
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  )
                : RefreshIndicator(
                    onRefresh: () async {
                      await Future.delayed(const Duration(seconds: 1));
                      setState(() {
                        filteredSchools = List.from(SchoolData.schools);
                      });
                    },
                    child: ListView.builder(
                      itemCount: filteredSchools.length,
                      itemBuilder: (context, index) {
                        final school = filteredSchools[index];
                        return GestureDetector(
                          onTap: () => _showSchoolDetail(school),
                          child: SchoolCard(school: school),
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showStatistics,
        icon: const Icon(Icons.analytics),
        label: const Text('Statistik'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
    );
  }
}