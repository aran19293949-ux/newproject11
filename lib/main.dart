import 'package:flutter/material.dart';

void main() {
  runApp(const MangalamPortfolioApp());
}

class MangalamPortfolioApp extends StatelessWidget {
  const MangalamPortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mangalam Engineering College Portfolio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF003366), // Dark Blue corporate identity
          primary: const Color(0xFF003366),
          secondary: const Color(0xFFE67E22), // Accent Orange
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  // List of screens for navigation
  final List<Widget> _screens = [
    const OverviewScreen(),
    const DepartmentsScreen(),
    const CampusLifeScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Mangalam College of Engineering',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
        ),
        backgroundColor: Theme.of(context).colorScheme.primary,
        elevation: 2,
        centerTitle: true,
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedItemColor: Theme.of(context).colorScheme.secondary,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance),
            label: 'About',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school),
            label: 'Departments',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.photo_library),
            label: 'Campus Life',
          ),
        ],
      ),
    );
  }
}

// --- SCREEN 1: OVERVIEW & ABOUT ---
class OverviewScreen extends StatelessWidget {
  const OverviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Hero Banner
          Container(
            width: double.infinity,
            height: 200,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
              image: const DecorationImage(
                image: NetworkImage('https://via.placeholder.com/600x300/003366/FFFFFF?text=Welcome+to+Mangalam'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Inspiring Excellence in Technical Education',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Mangalam College of Engineering (MCE) stands as a beacon of high-quality technical education. Approved by AICTE and affiliated to APJ Abdul Kalam Technological University, the institution is committed to molding top-tier professionals ready to take on global challenges.',
                  style: TextStyle(fontSize: 15, height: 1.5, color: Colors.black87),
                ),
                const SizedBox(height: 25),
                const Divider(),
                const SizedBox(height: 15),
                
                // Key Highlights Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStatCard(context, Icons.verified, 'Accredited', 'NAAC / NBA'),
                    _buildStatCard(context, Icons.people, 'Expert', 'Faculty'),
                    _buildStatCard(context, Icons.work, 'Top', 'Placements'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(BuildContext context, IconData icon, String title, String subtitle) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 20.0),
        child: Column(
          children: [
            Icon(icon, size: 32, color: Theme.of(context).colorScheme.secondary),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}

// --- SCREEN 2: DEPARTMENTS ---
class DepartmentsScreen extends StatelessWidget {
  const DepartmentsScreen({super.key});

  final List<Map<String, String>> departments = const [
    {'name': 'Computer Science & Engineering', 'code': 'CSE', 'icon': '💻'},
    {'name': 'Electronics & Communication', 'code': 'ECE', 'icon': '📡'},
    {'name': 'Mechanical Engineering', 'code': 'ME', 'icon': '⚙️'},
    {'name': 'Civil Engineering', 'code': 'CE', 'icon': '🏗️'},
    {'name': 'Electrical & Electronics', 'code': 'EEE', 'icon': '⚡'},
    {'name': 'Artificial Intelligence & Data Science', 'code': 'AI & DS', 'icon': '🤖'},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: departments.length,
      itemBuilder: (context, index) {
        final dept = departments[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 8),
          elevation: 2,
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Theme.of(context).colorScheme.primary.withOpacity(0.1),
              child: Text(dept['icon']!, style: const TextStyle(fontSize: 20)),
            ),
            title: Text(
              dept['name']!,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('Department of ${dept['code']}'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Exploring ${dept['name']}')),
              );
            },
          ),
        );
      },
    );
  }
}

// --- SCREEN 3: CAMPUS LIFE & FACILITIES ---
class CampusLifeScreen extends StatelessWidget {
  const CampusLifeScreen({super.key});

  final List<Map<String, String>> facilities = const [
    {'title': 'State-of-the-Art Labs', 'desc': 'Equipped with modern infrastructure and high-speed internet.'},
    {'title': 'Central Library', 'desc': 'A vast collection of digital journals, textbooks, and reference items.'},
    {'title': 'Innovation & Entrepreneurship', 'desc': 'Active IEDC cell fostering startup mindsets among students.'},
    {'title': 'Sports & Fitness', 'desc': 'Spacious grounds and facilities promoting physical well-being.'},
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.85,
      ),
      itemCount: facilities.length,
      itemBuilder: (context, index) {
        final item = facilities[index];
        return Card(
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.secondary.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.star,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  item['title']!,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Expanded(
                  child: Text(
                    item['desc']!,
                    style: const TextStyle(fontSize: 12, color: Colors.black54),
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}