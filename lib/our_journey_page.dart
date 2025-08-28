import 'package:flutter/material.dart';

class OurJourneyPage extends StatelessWidget {
  const OurJourneyPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF6ED),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 30),
              color: const Color(0xFFFFF6ED),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Our Journey',
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFDBA100),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'At mVruksha Softwares, our journey is defined by innovation, expertise, and a passion for building impactful digital solutions. From our humble beginnings to our current standing, we have always believed in pushing boundaries and delivering excellence.',
                    style: TextStyle(
                      fontSize: 22,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),

            // Journey Section 1
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                      'assets/images/journey1.png',
                      width: 500,
                      height: 350,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 40),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'mVruksha Softwares – Innovation Engineered for You',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'At mVruksha Softwares, our expert developers transform ideas into scalable, secure, and delightful digital experiences—spanning apps, AI, blockchain, and enterprise systems. Founded in 2024, we bridge complex technologies with intuitive user experiences. We believe software should work beautifully—and feel beautiful too.',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 32),

                        // Features Grid (White Containers)
                        LayoutBuilder(
                          builder: (context, constraints) {
                            bool isWide = constraints.maxWidth > 800;
                            return GridView.count(
                              crossAxisCount: isWide ? 2 : 1,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              crossAxisSpacing: 20,
                              mainAxisSpacing: 20,
                              childAspectRatio: 3,
                              children: const [
                                _JourneyFeature(
                                  icon: Icons.auto_awesome,
                                  title: "Innovation Focus",
                                  description:
                                      "We explore cutting-edge technologies to build future-proof solutions that keep you ahead.",
                                ),
                                _JourneyFeature(
                                  icon: Icons.flash_on,
                                  title: "Expert Team",
                                  description:
                                      "Our team brings years of diverse industry experience in design, development, and strategy.",
                                ),
                                _JourneyFeature(
                                  icon: Icons.code,
                                  title: "Quality Code",
                                  description:
                                      "We craft clean, scalable, and maintainable code aligned with best practices.",
                                ),
                                _JourneyFeature(
                                  icon: Icons.lightbulb,
                                  title: "Client-Centric",
                                  description:
                                      "We listen, collaborate, and deliver experiences that exceed your expectations.",
                                ),
                              ],
                            );
                          },
                        ),

                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 60),

            // Stats Section
            Container(
              color: Color(0xFFFDF6ED),
              padding: EdgeInsets.symmetric(vertical: 32, horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _StatItem(
                      icon: Icons.assignment, label: '25+', desc: 'Projects'),
                  _divider(),
                  _StatItem(
                      icon: Icons.people,
                      label: '25+',
                      desc: 'Satisfied Clients'),
                  _divider(),
                  _StatItem(icon: Icons.handshake, label: '5+', desc: 'Years'),
                  _divider(),
                  _StatItem(
                      icon: Icons.support_agent,
                      label: '24/7',
                      desc: 'Customer Support'),
                ],
              ),
            ),

            const SizedBox(height: 60),

            // Journey Section 2
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                      'assets/images/journey2.png',
                      width: 500,
                      height: 350,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 40),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Meet Our Founder',
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.black54,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Mr. Raghavendra G',
                          style: TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'With a strong foundation in computer science and over a decade of hands-on software development experience, Mr. Raghavendra G founded mVruksha Softwares to bridge the gap between innovative technology and real-world business needs. He has led projects across AI, blockchain, and enterprise software with a clear vision—engineering future-ready digital solutions.',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'At mVruksha Softwares, our mission is to empower startups, enterprises, and growing brands through scalable software, intuitive user experiences, and a client-first mindset. Under his leadership, we\'re not just building code—we\'re building lasting impact.',
                          style: TextStyle(
                            fontSize: 20,
                            color: Color(0xFFDBA100),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 24),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 32, vertical: 18),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          onPressed: () {
                            Navigator.pushNamed(context, '/contact');
                          },
                          child: const Text(
                            'Contact Us',
                            style: TextStyle(color: Colors.white, fontSize: 18),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 60),

            // Footer Section
            Container(
              width: double.infinity,
              color: const Color(0xFFFFCC99),
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 60),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 2,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(
                              'assets/images/mvruksha.png',
                              height: 60,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              "Feel free to reach out to us at any time with your mVruksha Softwares concerns; we're here to help and ensure your online presence meets your expectations.",
                              style: TextStyle(fontSize: 16),
                            ),
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                Icon(Icons.navigation, size: 20),
                                const SizedBox(width: 8),
                                Text('Bangalore, Karnataka',
                                    style: TextStyle(fontSize: 16)),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Important Links',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 20)),
                            const SizedBox(height: 12),
                            Text('Home'),
                            Text('About'),
                            Text('Services'),
                            Text('carers'),
                          ],
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('More',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 20)),
                            const SizedBox(height: 12),
                            Text('Privacy Policy'),
                            Text('Terms of Use'),
                            Text('Contact Us'),
                          ],
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Stay Connected',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 20)),
                            const SizedBox(height: 12),
                            Text('Subscribe to our newsletter'),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    decoration: InputDecoration(
                                      hintText: 'Enter your email',
                                      filled: true,
                                      fillColor: Colors.white,
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(6),
                                        borderSide: BorderSide.none,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.black,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 24, vertical: 18),
                                  ),
                                  onPressed: () {},
                                  child: const Text('Go',
                                      style: TextStyle(color: Colors.white)),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                Icon(Icons.camera_alt, size: 32),
                                const SizedBox(width: 8),
                                Icon(Icons.facebook, size: 32),
                                const SizedBox(width: 8),
                                Icon(Icons.business, size: 32),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text('Made with '),
                          Icon(Icons.favorite, color: Colors.pink, size: 20),
                          Text(' by '),
                          Text('mVruksha Softwares',
                              style: TextStyle(fontWeight: FontWeight.bold)),
                        ],
                      ),
                      Text('© 2025 mVruksha Softwares. All rights reserved.'),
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

// ✅ Feature Card Widget
class _JourneyFeature extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _JourneyFeature({
    Key? key,
    required this.icon,
    required this.title,
    required this.description,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 4),
          )
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 36, color: Colors.black),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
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

// Move _StatItem outside of any other class
class _StatItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String desc;

  const _StatItem({
    required this.icon,
    required this.label,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 28,
          backgroundColor: Colors.orange[100],
          child: Icon(icon, color: Colors.orange, size: 32),
        ),
        SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 4),
        Text(
          desc,
          style: TextStyle(color: Colors.orange, fontSize: 16),
        ),
      ],
    );
  }
}

// Define the missing _divider method
Widget _divider() => Container(height: 60, width: 1, color: Colors.grey[300]);
