import 'package:flutter/material.dart';

class ModernizeExistingSoftwarePage extends StatelessWidget {
  const ModernizeExistingSoftwarePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Section
            Container(
              width: double.infinity,
              color: const Color(0xFFFDE7CB),
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Modernize Existing Software",
                    style: TextStyle(
                      fontSize: 60,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange.shade800,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 700),
                    child: Text(
                      "Revamp your legacy software with modern, scalable, and secure\n"
                      "solutions tailored to your business needs.",
                      style: TextStyle(fontSize: 16, color: Colors.black87),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      // Home Button
                      TextButton(
                        onPressed: () {
                          Navigator.pushNamed(context,
                              '/'); // 👈 Replace '/' with your home route
                        },
                        child: Text(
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

                      Text(
                        'Migration Services',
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

            const SizedBox(height: 30),

            // Why Modernize Section
            Center(
              child: Column(
                children: [
                  const Text(
                    "Why Modernize Your Software?",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Stay competitive by replacing outdated systems with fast, secure, and scalable software.",
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),

                  // Cards Row
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 16,
                    runSpacing: 16,
                    children: [
                      _featureCard(Icons.bug_report, "Outdated Technology",
                          "Old systems are slow, insecure, and incompatible with modern tools."),
                      _featureCard(Icons.access_time, "Poor Performance",
                          "Legacy apps affect efficiency and lead to poor user experience."),
                      _featureCard(Icons.lock, "Security Risks",
                          "Modernization helps patch vulnerabilities and meet compliance."),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // How It Works Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 24),
              color: Colors.orange.shade200,
              child: Column(
                children: [
                  const Text(
                    "How It Works",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "Our streamlined modernization process ensures success at every step.",
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 16,
                    runSpacing: 16,
                    children: [
                      _featureCard(Icons.lightbulb, "1. Assess & Plan",
                          "We evaluate your current system and identify improvement areas."),
                      _featureCard(Icons.settings, "2. Redesign & Rebuild",
                          "We revamp the codebase, integrate APIs, and upgrade architecture."),
                      _featureCard(Icons.rocket_launch, "3. Deploy & Scale",
                          "We launch the modern system and support future scalability."),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // Key Benefits Section
            Center(
              child: Column(
                children: [
                  const Text(
                    "Key Benefits",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Here’s what you gain by modernizing your software with us.",
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),

                  // Responsive Wrap
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 15, // Further reduced spacing to prevent overflow
                    runSpacing: 15,
                    children: [
                      _benefitCard(Icons.flash_on, "Faster Performance"),
                      _benefitCard(
                          Icons.mobile_friendly, "Mobile & Cloud Ready"),
                      _benefitCard(Icons.people, "Better User Experience"),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // Free Consultation Section
            Container(
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
              color: Colors.orange.shade600,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Form Section
                  Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Get a Free Consultation",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          "Leave your contact information below and we’ll reach out to schedule your consultation.",
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: 300, // Adjusted width to match reference image
                          child: TextField(
                            decoration: const InputDecoration(
                              hintText: "Your Phone Number",
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        SizedBox(
                          width: 300, // Adjusted width to match reference image
                          child: TextField(
                            decoration: const InputDecoration(
                              hintText: "Name",
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        SizedBox(
                          width: 300, // Adjusted width to match reference image
                          child: TextField(
                            decoration: const InputDecoration(
                              hintText: "Email",
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black87,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 40,
                              vertical: 14,
                            ),
                          ),
                          child: const Text("Request Callback"),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 20),

                  // Image Section
                  Expanded(
                    flex: 1,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        "https://images.unsplash.com/photo-1522202176988-66273c2fd55f", // Placeholder
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
            ),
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
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Reusable feature card
  static Widget _featureCard(IconData icon, String title, String desc) {
    return Container(
      width: 260,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 12, spreadRadius: 12)
        ],
      ),
      child: Column(
        children: [
          Icon(icon, size: 40, color: Colors.orange),
          const SizedBox(height: 10),
          Text(title,
              style:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(desc, textAlign: TextAlign.center),
        ],
      ),
    );
  }

  // Reusable benefit card
  static Widget _benefitCard(IconData icon, String title) {
    return Container(
      width: 150, // Added fixed width to ensure consistent layout
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 32, color: Colors.orange),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
