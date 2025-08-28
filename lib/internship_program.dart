import 'package:flutter/material.dart';

class InternshipProgramsPage extends StatelessWidget {
  const InternshipProgramsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: const Text(
          "Internship-Programs",
          style: TextStyle(
            color: Colors.orange,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ), 
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Section
            ConstrainedBox(
              constraints:
                  const BoxConstraints(maxWidth: 700), // 👈 controls width
              child: const Text(
                "Our Internship Programs at mVruksha Softwares provide" "students and aspiring professionals with hands-on" "experience, mentorship, and real-world projects that" "prepare them for successful tech careers.",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black87,
                  height: 1.5, // 👈 better line spacing
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(
                        context, '/'); // 👈 Replace '/' with your home route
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
                  'Internship-Programs',
                  style: TextStyle(
                    fontSize: 18,
                    color: Color(0xFFFFB300),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            // Banner Image with Title
            Stack(
              alignment: Alignment.center,
              children: [
                Image.asset("assets/images/internship(1).png",
                    fit: BoxFit.cover, width: double.infinity, height: 250),
                Container(
                  width: double.infinity,
                  height: 250,
                  color: Colors.black.withOpacity(0.4),
                ),
                const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Internship Programs",
                      style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Gain real-world experience and launch your career with confidence.",
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Why Join Section
            const Center(
              child: Text(
                "Why Join Our Internship Program?",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: Card(
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset("assets/images/real_project.png",
                              height: 150, fit: BoxFit.cover),
                          const Padding(
                            padding: EdgeInsets.all(12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Real Projects",
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold)),
                                SizedBox(height: 5),
                                Text(
                                    "Work on live projects with guidance from mentors. Get hands-on experience with real-world challenges."),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Card(
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset("assets/images/mentorship.png",
                              height: 150, fit: BoxFit.cover),
                          const Padding(
                            padding: EdgeInsets.all(12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Mentorship",
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold)),
                                SizedBox(height: 5),
                                Text(
                                    "Learn from experienced professionals and receive personalized guidance throughout your internship."),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Card(
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset("assets/images/career_growth.png",
                              height: 150, fit: BoxFit.cover),
                          const Padding(
                            padding: EdgeInsets.all(12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Career Growth",
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold)),
                                SizedBox(height: 5),
                                Text(
                                    "Improve your resume, boost your confidence, and stand out to employers in competitive tech roles."),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // Apply Section
            Stack(
              alignment: Alignment.center,
              children: [
                Image.asset(
                  "assets/images/apply_banner.png",
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: 400,
                ),
                Container(
                  width: double.infinity,
                  height: 400,
                  color: Colors.black.withOpacity(0.6),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Ready to Build Your Future?",
                      style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "Apply now to our internship programs and start your journey toward a successful tech career\nwith mVruksha Softwares.",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                    const SizedBox(height: 15),

                    // 🔥 Apply Now Button with Form Dialog
                    ElevatedButton.icon(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return Dialog(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(20.0),
                                child: SingleChildScrollView(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Center(
                                        child: Text(
                                          "Internship Application",
                                          style: TextStyle(
                                              fontSize: 20,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.black87),
                                        ),
                                      ),
                                      const SizedBox(height: 20),

                                      // Name
                                      TextField(
                                        decoration: InputDecoration(
                                          labelText: "Name",
                                          hintText: "Your Name",
                                          border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 16),

                                      // Email
                                      TextField(
                                        decoration: InputDecoration(
                                          labelText: "Email",
                                          hintText: "Your Email",
                                          border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                        ),
                                        keyboardType:
                                            TextInputType.emailAddress,
                                      ),
                                      const SizedBox(height: 16),

                                      // Phone
                                      TextField(
                                        decoration: InputDecoration(
                                          labelText: "Phone Number",
                                          hintText: "Your Number",
                                          border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                        ),
                                        keyboardType: TextInputType.phone,
                                      ),
                                      const SizedBox(height: 16),

                                      // Message
                                      TextField(
                                        maxLines: 3,
                                        decoration: InputDecoration(
                                          labelText: "Message",
                                          hintText:
                                              "Tell us about your interest...",
                                          border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 20),

                                      // Submit button
                                      SizedBox(
                                        width: double.infinity,
                                        child: ElevatedButton(
                                          onPressed: () {
                                            // TODO: Handle form submission here
                                            Navigator.pop(
                                                context); // close after submit
                                          },
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: Colors.orange,
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 30, vertical: 14),
                                            shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(8)),
                                          ),
                                          child: const Text(
                                            "Submit Application",
                                            style:
                                                TextStyle(color: Colors.white),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      },
                      icon:
                          const Icon(Icons.rocket_launch, color: Colors.white),
                      label: const Text("Apply Now"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 30, vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Footer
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
