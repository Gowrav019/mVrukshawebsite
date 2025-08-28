import 'package:flutter/material.dart';

class ConsultationPage extends StatelessWidget {
  const ConsultationPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 30),
              color: const Color(0xFFFFF6ED),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Consultation Services',
                    style: TextStyle(
                      fontSize: 56,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFFB300),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Get strategic guidance from mVruksha Softwares to make smarter tech choices. From planning to execution, we help your business grow with confidence.',
                    style: TextStyle(fontSize: 24, color: Colors.black87),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'Home',
                        style: TextStyle(fontSize: 18, color: Colors.black54),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        '/',
                        style: TextStyle(fontSize: 18, color: Colors.black54),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Consultation Services',
                        style: TextStyle(
                          fontSize: 18,
                          color: Color(0xFFFFB300),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            // Main Content Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Left: Image
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      'assets/images/consulation.png',
                      width: 600,
                      height: 350,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 40),
                  // Right: Content
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Our Consultation Process',
                          style: TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          "At mVruksha Softwares, we guide businesses through technology decisions with clarity and confidence. Whether you're a startup or an enterprise, our consultation process is tailored to fit your goals.",
                          style: TextStyle(fontSize: 20, color: Colors.black87),
                        ),
                        const SizedBox(height: 24),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildCheckItem(
                              'Discovery Call',
                              'We listen to your business challenges and understand your needs.',
                            ),
                            _buildCheckItem(
                              'Technology Mapping',
                              'We suggest the best tools and platforms that align with your goals.',
                            ),
                            _buildCheckItem(
                              'Strategy Planning',
                              'We create a roadmap to move forward with clarity.',
                            ),
                            _buildCheckItem(
                              'Execution Support',
                              'We stay with you during implementation if needed.',
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: 280,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 24, vertical: 18),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              elevation: 4,
                            ),
                            onPressed: () {
                              Navigator.pushNamed(context, '/contact');
                            },
                            child: const Text(
                              'Book a Free Consultation',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 60),
            // Footer Section (copied from contact_us_page.dart)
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

  Widget _buildCheckItem(String title, String desc) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.check, color: Colors.green, size: 28),
          const SizedBox(width: 8),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: TextStyle(fontSize: 18, color: Colors.black87),
                children: [
                  TextSpan(
                    text: '$title: ',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: desc),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
