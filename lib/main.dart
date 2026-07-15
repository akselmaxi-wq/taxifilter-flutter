import 'package:flutter/material.dart';

void main() {
  runApp(const TaxiFilterApp());
}

class TaxiFilterApp extends StatefulWidget {
  const TaxiFilterApp({Key? key}) : super(key: key);

  @override
  State<TaxiFilterApp> createState() => _TaxiFilterAppState();
}

class _TaxiFilterAppState extends State<TaxiFilterApp> {
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TaxiFilter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1D9E75)),
        useMaterial3: true,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1D9E75),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        brightness: Brightness.dark,
      ),
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: HomePage(
        isDarkMode: isDarkMode,
        onThemeToggle: () => setState(() => isDarkMode = !isDarkMode),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  final bool isDarkMode;
  final VoidCallback onThemeToggle;

  const HomePage({
    Key? key,
    required this.isDarkMode,
    required this.onThemeToggle,
  }) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  int acceptedCourses = 0;
  int refusedCourses = 0;

  final List<Course> courses = [
    Course(
      id: 1,
      acte: 'Dialyse',
      urgence: 'Normal',
      distance: '12.5 km',
      texte: 'Patient pour dialyse à Créteil',
    ),
    Course(
      id: 2,
      acte: 'Chimio',
      urgence: 'Urgent',
      distance: '8.3 km',
      texte: 'Patient pour séance chimio',
    ),
    Course(
      id: 3,
      acte: 'Kiné',
      urgence: 'Normal',
      distance: '5.2 km',
      texte: 'Séance de kinésithérapie',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🚕 TaxiFilter'),
        elevation: 0,
      ),
      body: _buildBody(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.location_on),
            label: 'Courses',
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.search),
            label: 'Recherche',
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.person),
            label: 'Profil',
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.info),
            label: 'Info',
          ),
          BottomNavigationBarItem(
            icon: Icon(widget.isDarkMode ? Icons.light_mode : Icons.dark_mode),
            label: 'Mode',
            onPressed: widget.onThemeToggle,
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    switch (_selectedIndex) {
      case 0:
        return _buildCoursesScreen();
      case 1:
        return _buildSearchScreen();
      case 2:
        return _buildProfileScreen();
      case 3:
        return _buildAboutScreen();
      default:
        return _buildCoursesScreen();
    }
  }

  Widget _buildCoursesScreen() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          '📍 Courses proches',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        ...courses.map((course) => _buildCourseCard(course)),
      ],
    );
  }

  Widget _buildCourseCard(Course course) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  course.acte,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1D9E75),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: course.urgence == 'Urgent' ? Colors.red : Colors.blue,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    course.urgence,
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(course.texte),
            const SizedBox(height: 4),
            Text('📍 ${course.distance}', style: const TextStyle(fontSize: 12)),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.check),
                    label: const Text('Accepter'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1D9E75),
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      setState(() {
                        courses.remove(course);
                        acceptedCourses++;
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('✅ Course acceptée!')),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.close),
                    label: const Text('Refuser'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      setState(() {
                        courses.remove(course);
                        refusedCourses++;
                      });
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchScreen() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          '🔍 Recherche',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        TextField(
          decoration: InputDecoration(
            hintText: 'Chercher une course...',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            prefixIcon: const Icon(Icons.search),
          ),
        ),
        const SizedBox(height: 20),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              '${courses.length} courses disponibles',
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProfileScreen() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          '👤 Profil',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Nom', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                const Text('Aksel Bourai'),
                const SizedBox(height: 16),
                const Text('Véhicule', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                const Text('Toyota Corolla TS'),
                const SizedBox(height: 16),
                const Text('Zone', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                const Text('75, 93, 95'),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        Text(
                          '$acceptedCourses',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1D9E75),
                          ),
                        ),
                        const Text('Acceptées', style: TextStyle(fontSize: 11)),
                      ],
                    ),
                    Column(
                      children: [
                        Text(
                          '$refusedCourses',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.red,
                          ),
                        ),
                        const Text('Refusées', style: TextStyle(fontSize: 11)),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAboutScreen() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'ℹ️ À propos',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'TaxiFilter v1.0.0',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Application intelligente de filtrage des courses de taxi médical avec géolocalisation.',
                  style: TextStyle(fontSize: 13),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Développé par: Aksel (ATS MOBILITY)',
                  style: TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class Course {
  final int id;
  final String acte;
  final String urgence;
  final String distance;
  final String texte;

  Course({
    required this.id,
    required this.acte,
    required this.urgence,
    required this.distance,
    required this.texte,
  });
}
