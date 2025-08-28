import 'package:flutter/material.dart';

class ClientsPartnersPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 24),
              Text(
                'Clients & Partners',
                style: TextStyle(
                  fontSize: 56,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFFFB300),
                ),
              ),
              SizedBox(height: 16),
              Text(
                'Strong relationships drive powerful results. At mVruksha Softwares, our clients and partners are more than collaborators — they’re part of our journey.',
                style: TextStyle(fontSize: 24, color: Colors.black87),
              ),
              SizedBox(height: 40),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 2,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        'assets/images/clients&partners.png',
                        fit: BoxFit.cover,
                        height: 320,
                      ),
                    ),
                  ),
                  SizedBox(width: 32),
                  Expanded(
                    flex: 3,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Clients & Partners',
                          style: TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                        SizedBox(height: 16),
                        RichText(
                          text: TextSpan(
                            style:
                                TextStyle(fontSize: 20, color: Colors.black87),
                            children: [
                              TextSpan(text: 'At '),
                              TextSpan(
                                text: 'mVruksha Softwares',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              TextSpan(
                                text:
                                    ', we believe long-term success comes from strong, meaningful relationships. Our clients trust us not only for our technical expertise but for our dedication, transparency, and commitment to their vision.\n\n',
                              ),
                              TextSpan(
                                text:
                                    "Whether it's a growing startup or an established enterprise, our approach is always collaborative. We work closely with each partner to deliver impactful solutions that drive real value and transformation.\n\n",
                              ),
                              TextSpan(
                                text:
                                    '"Together with our partners, we build more than just software — we build progress."\n\n',
                                style: TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              TextSpan(
                                text:
                                    "Ready to be a part of this journey? Let's collaborate and create something remarkable together.",
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 24),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pushNamed(context, '/contact');
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            padding: EdgeInsets.symmetric(
                                horizontal: 32, vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text(
                            'Contact Us',
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 60),
              // Footer Section
              // Footer Section
              Container(
                width: double.infinity,
                color: const Color(0xFFFFCC99),
                padding:
                    const EdgeInsets.symmetric(vertical: 40, horizontal: 60),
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
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20)),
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
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20)),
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
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20)),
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
                                          borderRadius:
                                              BorderRadius.circular(6),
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
      ),
    );
  }
}
