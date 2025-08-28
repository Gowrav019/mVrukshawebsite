import 'package:flutter/material.dart';

class FaqBlogsPage extends StatelessWidget {
  const FaqBlogsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section Heading
            Container(
  width: double.infinity,
  color: Colors.white,
  padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 40),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // Title
      const Text(
        "Our Blogs",
        style: TextStyle(
          fontSize: 36,
          fontWeight: FontWeight.bold,
          color: Colors.orange,
        ),
      ),
      const SizedBox(height: 16),

      // Description with fixed width (like second image)
      ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 700), // 👈 controls width
        child: const Text(
          "Explore insights, tips, and updates from the digital world. "
          "Stay informed with mVruksha Softwares latest blogs on technology, "
          "marketing, and innovation.",
          style: TextStyle(
            fontSize: 18,
            color: Colors.black87,
            height: 1.5, // 👈 better line spacing
          ),
        ),
      ),

      const SizedBox(height: 24),

      // Breadcrumb aligned right
      Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          TextButton(
            onPressed: () {
              Navigator.pushNamed(context, '/'); // 👈 Replace '/' with your home route
            },
            child: const Text(
              'Home',
              style: TextStyle(
                fontSize: 18,
                color: Colors.black54,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(width: 8),
          const Text(
            '/',
            style: TextStyle(fontSize: 18, color: Colors.black54),
          ),
          const SizedBox(width: 8),
          const Text(
            'Our Blogs',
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

                  // Empowering Section
            Container(
              color: Colors.black,
              padding: EdgeInsets.symmetric(vertical: 40, horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text.rich(
                    TextSpan(
                      text: "Empowering ",
                      style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                      children: [
                        TextSpan(
                            text: "Bloggers & Content Creators",
                            style: TextStyle(color: Colors.orange)),
                      ],
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    "We specialize in building digital tools for writers, creators, and publishers. "
                    "From launching a custom blogging platform to optimizing content for SEO and monetization—"
                    "we help you grow your audience and revenue with precision.",
                    style: TextStyle(fontSize: 16, color: Colors.white70),
                  ),
                  SizedBox(height: 24),

                  // Grid of Service Cards
                  Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    children: [
                      _serviceCard(
                        icon: Icons.code,
                        title: "Custom Blog Platform Development",
                        desc:
                            "We build robust and scalable blog platforms tailored to your content strategy. "
                            "Our custom development ensures optimal performance, SEO, and editorial workflows.",
                      ),
                      _serviceCard(
                        icon: Icons.phone_iphone,
                        title: "Responsive & Mobile Optimization",
                        desc:
                            "Engage readers across all devices with fast, responsive layouts that look flawless "
                            "on smartphones, tablets, and desktops alike.",
                      ),
                      _serviceCard(
                        icon: Icons.memory,
                        title: "AI-Powered Content Tools",
                        desc:
                            "Leverage AI for ideation, summaries, grammar fixes, keyword optimization, and "
                            "intelligent recommendations to make publishing smarter.",
                      ),
                      _serviceCard(
                        icon: Icons.payment,
                        title: "Monetization & Payment Integration",
                        desc:
                            "Turn your content into revenue with ads, memberships, and payment gateway integration "
                            "for a profitable blog.",
                      ),
                      _serviceCard(
                        icon: Icons.design_services,
                        title: "UI/UX & Branding for Bloggers",
                        desc:
                            "We create visually stunning blog designs with personalized branding, smooth typography, "
                            "and intuitive navigation.",
                      ),
                      _serviceCard(
                        icon: Icons.analytics,
                        title: "SEO & Content Analytics Strategy",
                        desc:
                            "Improve discoverability and engagement with SEO-first architecture, keyword strategies, "
                            "and real-time analytics integration.",
                      ),
                    ],
                  ),
                ],
              ),
            ),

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

  Widget _serviceCard(
      {required IconData icon, required String title, required String desc}) {
    return Container(
      width: 300,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Color(0xFF111827),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 40, color: Colors.orange),
          SizedBox(height: 16),
          Text(title,
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: Colors.white)),
          SizedBox(height: 8),
          Text(desc, style: TextStyle(fontSize: 14, color: Colors.white70)),
          SizedBox(height: 12),
          Text("Learn more →",
              style: TextStyle(
                  color: Colors.blueAccent, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
