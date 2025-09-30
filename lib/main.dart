import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp()); // entry point 
}

class MyApp extends StatelessWidget {
  const MyApp({super.key}); // UI that doesn't need to update dynamically

  @override
  Widget build(BuildContext context) { //creates the UI
    return MaterialApp(
      title: 'Student ID Card', //sets the app name
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 9, 49, 45)),
        useMaterial3: true,
      ),
      home: const StudentIDCard(),
    );
  }
}

class StudentIDCard extends StatelessWidget {
  const StudentIDCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text('Student ID Card'),
        backgroundColor: const Color.fromARGB(255, 3, 36, 28),
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Container(
          width: 420,
          margin: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 6, 46, 37),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 15,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Green header section (empty now, logo and text moved to Stack)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.only(top: 50, bottom: 50),
                  ),
                  
                  const SizedBox(height: 220),
                  
                  // Student Information Section
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(25),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Student ID
                        _buildInfoRowWithIcon(
                          icon: Icons.vpn_key,
                          label: 'Student ID',
                          value: '210041239',
                          isHighlighted: true,
                        ),
                        const SizedBox(height: 20),
                        
                        // Student Name
                        _buildInfoRowWithIcon(
                          icon: Icons.person,
                          label: 'Student Name',
                          value: 'AFSANA SHEHRIN',
                        ),
                        const SizedBox(height: 20),
                        
                        // Program
                        _buildInfoRowInline(
                          icon: Icons.school,
                          label: 'Program',
                          value: 'B.Sc. in CSE',
                        ),
                        const SizedBox(height: 20),
                        
                        // Department
                        _buildInfoRowInline(
                          icon: Icons.account_balance,
                          label: 'Department',
                          value: 'CSE',
                        ),
                        const SizedBox(height: 20),
                        
                        // Country
                        Padding(
  padding: const EdgeInsets.only(left: 90), // Same as icon width (30) + spacing (12) + container padding (8) = 50
  child: Row(
    children: [
      const Icon(
        Icons.location_on,
        size: 22,
        color: Colors.black87,
      ),
      const SizedBox(width: 12),
      const Text(
        'Bangladesh',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
      ),
    ],
  ),
),
                      ],
                    ),
                  ),
                  
                  // Footer Section
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 15),
                    decoration: const BoxDecoration(
                      color: Color.fromARGB(255, 26, 26, 26),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(20),
                        bottomRight: Radius.circular(20),
                      ),
                    ),
                    child: const Text(
                      'A subsidiary organ of OIC',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 20,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
              
              // IUT Logo - positioned freely on top
              Positioned(
                top: 10,  // Adjust this to move logo up/down
                left: 0,
                right: 0,
                child: Center(
                  child: Image.asset(
                    'assets/images/iutlogo.png',
                    width: 100,
                    height: 120,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.school,
                        size: 60,
                        color: Colors.white,
                      );
                    },
                  ),
                ),
              ),
              
              // University Name - positioned freely on top
              Positioned(
                top: 130,  // Adjust this to move text up/down
                left: 20,
                right: 20,
                child: const Text(
                  'ISLAMIC UNIVERSITY OF TECHNOLOGY',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              
              // Student Photo - positioned freely on top
              Positioned(
                top: 160,  // Adjust this to move photo up/down
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    width: 150,
                    height: 180,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(1),
                      border: Border.all(color: const Color.fromARGB(255, 4, 58, 46), width: 5),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(1),
                      child: Image.asset(
                        'assets/images/afsana.jpg',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(
                            Icons.person,
                            size: 100,
                            color: Colors.grey,
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRowWithIcon(
    {required IconData icon,
    required String label,
    required String value,
    bool isHighlighted = false}
  ) {
    return Padding(
      padding: const EdgeInsets.only(left: 90),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon with fixed width for alignment
          SizedBox(
            width: 30,
            child: Icon(
              icon,
              size: 22,
              color: Colors.black87,
            ),
          ),
          const SizedBox(width: 12),
          
          // Label and Value in a column
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: isHighlighted
                      ? const EdgeInsets.symmetric(horizontal: 14, vertical: 6)
                      : null,
                  decoration: isHighlighted
                      ? BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(20),
                        )
                      : null,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (isHighlighted)
                        Container(
                          width: 10,
                          height: 10,
                          margin: const EdgeInsets.only(right: 20),
                          decoration: const BoxDecoration(
                            color: Colors.blue,
                            shape: BoxShape.circle,
                          ),
                        ),
                      Text(
                        value,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: isHighlighted ? Colors.white : Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRowInline(
    {required IconData icon,
    required String label,
    required String value}
  ) {
    return Padding(
      padding: const EdgeInsets.only(left: 90),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Icon with fixed width for alignment
          SizedBox(
            width: 30,
            child: Icon(
              icon,
              size: 22,
              color: Colors.black87,
            ),
          ),
          const SizedBox(width: 12),
          
          // Label and Value in same row
          Text(
            label,
            style: const TextStyle(
              fontSize: 18,
              color: Colors.grey,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}