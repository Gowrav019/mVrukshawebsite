import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'contact_us_page.dart';
import 'our_journey_page.dart';
import 'client_server.dart';
import 'consulation.dart';
import 'migration.dart';
import '24x7_support.dart';
import 'technical_training.dart';
import 'internship_program.dart';
import 'faq(blogs).dart';
import 'custom_software_development.dart';
import 'modernize_existing_software.dart';
import 'package:responsive_framework/responsive_framework.dart';

void main() {
  runApp(MyApp());
}

// --- Login/Register Section Widget ---
class LoginRegisterSection extends StatelessWidget {
  const LoginRegisterSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        constraints: BoxConstraints(maxWidth: 500),
        margin: EdgeInsets.symmetric(vertical: 32, horizontal: 16),
        padding: EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: DefaultTabController(
          length: 2,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TabBar(
                labelColor: Colors.black,
                indicatorColor: Colors.orange,
                tabs: [
                  Tab(text: 'Login'),
                  Tab(text: 'Register'),
                ],
              ),
              SizedBox(
                height: 420,
                child: TabBarView(
                  children: [
                    _LoginFormWidget(),
                    // Wrap Register form in SingleChildScrollView to prevent overflow
                    SingleChildScrollView(
                      child: _RegisterFormWidget(),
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

// Login Form Widget
class _LoginFormWidget extends StatefulWidget {
  @override
  State<_LoginFormWidget> createState() => _LoginFormWidgetState();
}

class _LoginFormWidgetState extends State<_LoginFormWidget> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;
  String? _errorMessage;

  void _login() {
    if (_formKey.currentState!.validate()) {
      if (_usernameController.text == 'admin' &&
          _passwordController.text == 'password') {
        setState(() => _errorMessage = null);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Login successful!')),
        );
      } else {
        setState(() => _errorMessage = 'Invalid username or password');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(height: 24),
          TextFormField(
            controller: _usernameController,
            decoration: InputDecoration(
              labelText: 'Username',
              border: UnderlineInputBorder(),
              prefixIcon: Icon(Icons.person),
            ),
            validator: (value) =>
                value == null || value.isEmpty ? 'Enter username' : null,
          ),
          SizedBox(height: 16),
          TextFormField(
            controller: _passwordController,
            obscureText: _obscurePassword,
            decoration: InputDecoration(
              labelText: 'Password',
              border: UnderlineInputBorder(),
              prefixIcon: Icon(Icons.lock),
              suffixIcon: IconButton(
                icon: Icon(
                    _obscurePassword ? Icons.visibility : Icons.visibility_off),
                onPressed: () =>
                    setState(() => _obscurePassword = !_obscurePassword),
              ),
            ),
            validator: (value) =>
                value == null || value.isEmpty ? 'Enter password' : null,
          ),
          SizedBox(height: 16),
          if (_errorMessage != null)
            Text(_errorMessage!, style: TextStyle(color: Colors.red)),
          SizedBox(height: 24),
          ElevatedButton(
            onPressed: _login,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange[800],
              padding: EdgeInsets.symmetric(vertical: 16),
              textStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            child: Text('Login'),
          ),
        ],
      ),
    );
  }
}

// Register Form Widget (Enroll Now)
class _RegisterFormWidget extends StatefulWidget {
  @override
  State<_RegisterFormWidget> createState() => _RegisterFormWidgetState();
}

class _RegisterFormWidgetState extends State<_RegisterFormWidget> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _linkedinController = TextEditingController();
  final TextEditingController _descController = TextEditingController();

  void _submit() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Enrollment submitted!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(height: 24),
          Text('Register Now',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
          SizedBox(height: 8),
          Text(
            'Submit your details and our team will reach out to guide you through the enrollment process.',
            style: TextStyle(color: Colors.grey[700]),
          ),
          SizedBox(height: 24),
          TextFormField(
            controller: _nameController,
            decoration: InputDecoration(
              labelText: 'Full Name',
              border: UnderlineInputBorder(),
            ),
            validator: (value) =>
                value == null || value.isEmpty ? 'Enter your name' : null,
          ),
          SizedBox(height: 16),
          TextFormField(
            controller: _emailController,
            decoration: InputDecoration(
              labelText: 'Email Address',
              border: UnderlineInputBorder(),
            ),
            validator: (value) =>
                value == null || value.isEmpty ? 'Enter your email' : null,
          ),
          SizedBox(height: 16),
          TextFormField(
            controller: _phoneController,
            decoration: InputDecoration(
              labelText: 'Phone Number',
              border: UnderlineInputBorder(),
            ),
            validator: (value) => value == null || value.isEmpty
                ? 'Enter your phone number'
                : null,
          ),
          SizedBox(height: 16),
          TextFormField(
            controller: _linkedinController,
            decoration: InputDecoration(
              labelText: 'LinkedIn Profile (optional)',
              border: UnderlineInputBorder(),
            ),
          ),
          SizedBox(height: 16),
          TextFormField(
            controller: _descController,
            maxLines: 2,
            decoration: InputDecoration(
              labelText: 'Briefly describe your background or experience',
              border: UnderlineInputBorder(),
            ),
          ),
          SizedBox(height: 24),
          ElevatedButton(
            onPressed: _submit,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange[800],
              padding: EdgeInsets.symmetric(vertical: 16),
              textStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            child: Text('Register'),
          ),
        ],
      ),
    );
  }
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'mVruksha Softwares',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      builder: (context, child) => ResponsiveWrapper.builder(
        child,
        maxWidth: 1200,
        minWidth: 480,
        defaultScale: true,
        breakpoints: [
          ResponsiveBreakpoint.resize(480, name: MOBILE),
          ResponsiveBreakpoint.autoScale(800, name: TABLET),
          ResponsiveBreakpoint.autoScale(1200, name: DESKTOP),
          ResponsiveBreakpoint.autoScale(2460, name: "4K"),
        ],
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(),
        '/migration': (context) => MigrationPage(),
        '/contact': (context) => const ContactUsPage(),
        '/ourjourney': (context) => const OurJourneyPage(),
        '/24X7support': (context) => const SupportPage(),
        '/technicaltraining': (context) => TechnicalTrainingPage(),
        '/internshipprogram': (context) => InternshipProgramsPage(),
        '/faqblogs': (context) => FaqBlogsPage(),
        '/customsoftwaredevelopment': (context) => CustomSoftwarePage(),
        '/modernizexistingsoftware': (context) =>
            ModernizeExistingSoftwarePage(),
      },
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60),
        child: AppBar(
          backgroundColor: Colors.white,
          elevation: 2,
          title: Row(
            children: [
              Image.asset('assets/images/logo1.png', height: 80),
              SizedBox(width: 8),
              Text(
                'mVruksha Softwares',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: 40),
              _buildMenu(context),
              Spacer(),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushNamed(
                      context, '/contact'); // 👈 navigate to Contact Us
                },
                icon: Icon(Icons.call, size: 18, color: Colors.purple),
                label: Text('CALL US', style: TextStyle(color: Colors.purple)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  elevation: 0,
                ),
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            CarouselSlider(
              options: CarouselOptions(
                height: MediaQuery.of(context).size.height - kToolbarHeight,
                autoPlay: true,
                autoPlayInterval: Duration(seconds: 2),
                enlargeCenterPage: true,
              ),
              items: [
                'assets/images/manogna.png',
                'assets/images/surya vruksha.png',
                'assets/images/restaurant_dashboard.png',
                'assets/images/resort_ride.png'
              ].map((i) {
                return Builder(
                  builder: (BuildContext context) {
                    return Container(
                      width: MediaQuery.of(context).size.width * 0.95,
                      margin: EdgeInsets.symmetric(horizontal: 5.0),
                      decoration: BoxDecoration(
                        color: Colors.white,
                      ),
                      child: Image.asset(i, fit: BoxFit.cover),
                    );
                  },
                );
              }).toList(),
            ),
            // --- YouTube Promo Section ---
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withOpacity(0.85),
                    Colors.black.withOpacity(0.7),
                  ],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
              ),
              padding: EdgeInsets.symmetric(vertical: 32, horizontal: 32),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Phone mockup or image
                  Expanded(
                    flex: 2,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // You can add your own phone mockup images here if desired
                        Image.asset(
                          'assets/images/youtube.png',
                          height: 260,
                          fit: BoxFit.contain,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 32),
                  // Text and button
                  Expanded(
                    flex: 3,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Mitha Raghavendra',
                          style: TextStyle(
                            color: Color(0xFFFFD600),
                            fontWeight: FontWeight.bold,
                            fontSize: 36,
                          ),
                        ),
                        SizedBox(height: 20),
                        RichText(
                          text: TextSpan(
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                            ),
                            children: [
                              TextSpan(
                                text:
                                    'Join us on this journey to explore the Ramayana and Mahabharata in a way that’s devotional, educational, and family-friendly. ',
                              ),
                              TextSpan(
                                text:
                                    'Our channel is a place where epic stories meet family time. Relive the Ramayana and Mahabharata in an easy-to-understand and engaging way, so that children, parents, and elders can all enjoy these treasures of Indian culture—together.',
                                style: TextStyle(
                                  color: Color(0xFFFFD600),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              TextSpan(
                                text:
                                    ' Skip the wait and enjoy with your family and friends',
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 28),
                        ElevatedButton.icon(
                          onPressed: () async {
                            const url =
                                'https://youtu.be/M54Pc-LddOE?si=odlpsfH-dBQLTskZ';
                            final uri = Uri.parse(url);
                            if (await canLaunchUrl(uri)) {
                              await launchUrl(uri,
                                  mode: LaunchMode.externalApplication);
                            }
                          },
                          icon: Icon(Icons.play_circle_fill,
                              color: Colors.white, size: 28),
                          label: Padding(
                            padding: EdgeInsets.symmetric(
                                vertical: 8.0, horizontal: 8),
                            child: Text(
                              'Watch Now',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.redAccent,
                            padding: EdgeInsets.symmetric(
                                horizontal: 24, vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // --- Login/Register Section Widget ---
            LoginRegisterSection(),
            StatsSection(),
            AboutUsSection(),
            FeaturesSection(),
            RecentWorkSection(),
            ProcessSection(),
            TestimonialsSection(),
            FooterSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildMenu(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        PopupMenuButton<String>(
          child: Text('About Us ▼', style: TextStyle(color: Colors.black)),
          onSelected: (value) {
            if (value == 'Our Journey') {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => OurJourneyPage()),
              );
            } else if (value == 'Clients & Partners') {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ClientsPartnersPage()),
              );
            }
          },
          itemBuilder: (context) => [
            PopupMenuItem(value: 'Our Journey', child: Text('Our Journey')),
            PopupMenuItem(
              value: 'Clients & Partners',
              child: Text('Clients & Partners'),
            ),
          ],
        ),
        SizedBox(width: 20),
        PopupMenuButton<String>(
          child: Text('Services ▼', style: TextStyle(color: Colors.black)),
          onSelected: (value) {
            if (value == 'Cloud Services') {
              showDialog(
                context: context,
                builder: (context) => SimpleDialog(
                  title: Text('Cloud Services'),
                  children: [
                    SimpleDialogOption(
                        child: Text('Consultation'),
                        onPressed: () {
                          Navigator.pop(context);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => ConsultationPage()),
                          );
                        }),
                    SimpleDialogOption(
                        child: Text('Migration'),
                        onPressed: () {
                          Navigator.pop(context);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const MigrationPage()),
                          );
                        }),
                    SimpleDialogOption(
                        child: Text('24x7 Support'),
                        onPressed: () {
                          Navigator.pop(context);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => SupportPage()),
                          );
                        }),
                  ],
                ),
              );
            } else if (value == 'Software Development') {
              showDialog(
                context: context,
                builder: (context) => SimpleDialog(
                  title: Text('Software Development'),
                  children: [
                    SimpleDialogOption(
                        child: Text('Custom Software Development'),
                        onPressed: () {
                         Navigator.pop(context);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const CustomSoftwarePage()),
                          );
                        }),
                    SimpleDialogOption(
                        child: Text('Modernize Existing Software'),
                        onPressed: () {
                          Navigator.pop(context);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>const ModernizeExistingSoftwarePage()),
                          );
                        }),
                    SimpleDialogOption(
                        child: Text('Interactive Web Development'),
                        onPressed: () {
                          /* Handle Interactive Web Development */ Navigator
                              .pop(context);
                        }),
                    SimpleDialogOption(
                        child: Text('Mobile App Development'),
                        onPressed: () {
                          /* Handle Mobile App Development */ Navigator.pop(
                              context);
                        }),
                  ],
                ),
              );
            } else if (value == 'Digital Marketing') {
              showDialog(
                context: context,
                builder: (context) => SimpleDialog(
                  title: Text('Digital Marketing'),
                  children: [
                    SimpleDialogOption(
                        child: Text('SEO'),
                        onPressed: () {
                          /* Handle SEO */ Navigator.pop(context);
                        }),
                    SimpleDialogOption(
                        child: Text('Social Media Marketing'),
                        onPressed: () {
                          /* Handle Social Media Marketing */ Navigator.pop(
                              context);
                        }),
                  ],
                ),
              );
            }
          },
          itemBuilder: (context) => [
            PopupMenuItem(
                value: 'Cloud Services', child: Text('Cloud Services')),
            PopupMenuItem(
                value: 'Software Development',
                child: Text('Software Development')),
            PopupMenuItem(
                value: 'Digital Marketing', child: Text('Digital Marketing')),
          ],
        ),
        SizedBox(width: 20),
        PopupMenuButton<String>(
          child: Text('Learn & Build ▼', style: TextStyle(color: Colors.black)),
          onSelected: (value) {
            if (value == 'Technical Training') {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const TechnicalTrainingPage()),
              );
            } else if (value == 'Internship Program') {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const InternshipProgramsPage()),
              );
            } else if (value == 'FAQs (Blog)') {
               Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const FaqBlogsPage()),
               );
              // TODO: Navigate to FAQ page
            }
          },
          itemBuilder: (context) => [
            const PopupMenuItem(
                value: 'Technical Training', child: Text('Technical Training')),
            const PopupMenuItem(
                value: 'Internship Program', child: Text('Internship Program')),
            const PopupMenuItem(
                value: 'FAQs (Blog)', child: Text('FAQs (Blog)')),
          ],
        ),
        SizedBox(width: 20),
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ContactUsPage()),
            );
          },
          child: Text('Contact Us', style: TextStyle(color: Colors.black)),
        ),
        // Removed CALL US button from here
      ],
    );
  }
}

// The new OurJourneyPage is now imported from our_journey_page.dart

// ClientsPartnersPage is now imported from client_server.dart

// --- Homepage Sections ---

class StatsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xFFFDF6ED),
      padding: EdgeInsets.symmetric(vertical: 32, horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _StatItem(icon: Icons.assignment, label: '25+', desc: 'Projects'),
          _divider(),
          _StatItem(
              icon: Icons.people, label: '25+', desc: 'Satisfied Clients'),
          _divider(),
          _StatItem(icon: Icons.handshake, label: '5+', desc: 'Years'),
          _divider(),
          _StatItem(
              icon: Icons.support_agent,
              label: '24/7',
              desc: 'Customer Support'),
        ],
      ),
    );
  }

  Widget _divider() => Container(height: 60, width: 1, color: Colors.grey[300]);
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String desc;
  const _StatItem(
      {required this.icon, required this.label, required this.desc});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
            radius: 28,
            backgroundColor: Colors.orange[100],
            child: Icon(icon, color: Colors.orange, size: 32)),
        SizedBox(height: 8),
        Text(label,
            style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.black87)),
        SizedBox(height: 4),
        Text(desc, style: TextStyle(color: Colors.orange, fontSize: 16)),
      ],
    );
  }
}

class AboutUsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xFFD28B00),
      padding: EdgeInsets.symmetric(vertical: 40, horizontal: 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('About Us',
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 48,
                        color: Colors.white)),
                SizedBox(height: 20),
                Text(
                  'We are mVruksha Softwares, a technology solutions company that brings digital alive with expertise balanced with business RoI. Our passion is to provide efficient and robust solutions that are cost-effective, making them accessible to a global clientele. We are a full stack pod with analysts, architects, and engineers who design and develop experience across the full tech stack.',
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
                SizedBox(height: 24),
                OutlinedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/ourjourney');
                  },
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.white),
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  ),
                  child: Text('More About  »',
                      style: TextStyle(
                          fontSize: 22,
                          color: Colors.white,
                          fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
          SizedBox(width: 24),
          Expanded(
            flex: 3,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset('assets/images/home.png',
                  fit: BoxFit.cover, height: 300),
            ),
          ),
        ],
      ),
    );
  }
}

class FeaturesSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xFFFDE7CB),
      padding: EdgeInsets.symmetric(vertical: 32, horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _FeatureCard(
              icon: Icons.settings,
              title: 'Customization',
              desc: 'Tailor our product to suit your needs.'),
          _FeatureCard(
              icon: Icons.support_agent,
              title: 'Support',
              desc: '24/7 customer support for all your inquiries.'),
          _FeatureCard(
              icon: Icons.verified,
              title: 'Reliability',
              desc: 'Robust and reliable systems with proven uptime.'),
          _FeatureCard(
              icon: Icons.security,
              title: 'Security',
              desc: 'Top-tier security practices to protect your data.'),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String desc;
  const _FeatureCard(
      {required this.icon, required this.title, required this.desc});
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        width: 260,
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 40, color: Colors.orange),
            SizedBox(height: 16),
            Text(title,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22)),
            SizedBox(height: 8),
            Text(desc, style: TextStyle(fontSize: 16, color: Colors.black54)),
            SizedBox(height: 8),
            Text('Learn more',
                style: TextStyle(
                    color: Colors.orange, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}

class RecentWorkSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Color(0xFFFDE7CB),
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Some recent work',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          SizedBox(height: 16),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _WorkImage('assets/images/manogna.png'),
                _WorkImage('assets/images/surya vruksha.png'),
                _WorkImage('assets/images/restaurant_dashboard.png'),
                _WorkImage('assets/images/resort_ride.png'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _WorkImage(String path) => Padding(
        padding: EdgeInsets.symmetric(horizontal: 8),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(path, width: 320, height: 180, fit: BoxFit.cover),
        ),
      );
}

class ProcessSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xFFFDE7CB),
      padding: EdgeInsets.symmetric(vertical: 48, horizontal: 16),
      child: Column(
        children: [
          Text('We build. You grow.',
              style: TextStyle(fontSize: 44, fontWeight: FontWeight.bold)),
          SizedBox(height: 12),
          Text('Our process is simple, fast, and made for Indian brands.',
              style: TextStyle(fontSize: 20)),
          SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _ProcessStep(
                  num: '01',
                  icon: Icons.favorite,
                  title: 'Connect',
                  desc:
                      "Share your goals and brand vision. We'll hop on a quick call and understand your landing page needs."),
              _ProcessStep(
                  num: '02',
                  icon: Icons.language,
                  title: 'Develop',
                  desc:
                      'We design, build, and test your landing page using modern tech stack—fast, clean, and SEO-ready.'),
              _ProcessStep(
                  num: '03',
                  icon: Icons.layers,
                  title: 'Deliver',
                  desc:
                      'Final launch-ready landing page delivered with clean code, docs, and post-delivery support if needed.'),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProcessStep extends StatelessWidget {
  final String num;
  final IconData icon;
  final String title;
  final String desc;
  const _ProcessStep(
      {required this.num,
      required this.icon,
      required this.title,
      required this.desc});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.topRight,
          children: [
            CircleAvatar(
                radius: 36,
                backgroundColor: Colors.white,
                child: Icon(icon, size: 36, color: Colors.black)),
            Positioned(
              right: 0,
              top: 0,
              child: CircleAvatar(
                  radius: 14,
                  backgroundColor: Colors.orange,
                  child: Text(num,
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold))),
            ),
          ],
        ),
        SizedBox(height: 16),
        Text(title,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
        SizedBox(height: 8),
        Container(
            width: 260,
            child: Text(desc,
                textAlign: TextAlign.center, style: TextStyle(fontSize: 16))),
      ],
    );
  }
}

class TestimonialsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Color(0xFFFDE7CB),
      padding: EdgeInsets.symmetric(vertical: 48, horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Our work process make your dream true',
              style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold)),
          SizedBox(height: 24),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _TestimonialCard(
                    name: 'Aarav Mehta',
                    role: 'Startup Founder',
                    review:
                        'mVruksha Softwares delivered a sleek and responsive website for our startup. The process was smooth and professional.',
                    rating: 5),
                _TestimonialCard(
                    name: 'Nisha Verma',
                    role: 'Product Manager',
                    review:
                        'Their dashboard design helped us visualize KPIs clearly. Great experience working with the mVruksha team.',
                    rating: 5),
                _TestimonialCard(
                    name: 'Rajat Kumar',
                    role: 'Marketing Lead',
                    review:
                        'Our digital marketing campaign got a significant boost thanks to mVruksha Softwares targeted strategy.',
                    rating: 5),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TestimonialCard extends StatelessWidget {
  final String name;
  final String role;
  final String review;
  final int rating;
  const _TestimonialCard(
      {required this.name,
      required this.role,
      required this.review,
      required this.rating});
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 12),
      child: Container(
        width: 340,
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(child: Icon(Icons.person)),
                SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name,
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 18)),
                    Text(role, style: TextStyle(color: Colors.black54)),
                  ],
                ),
              ],
            ),
            SizedBox(height: 16),
            Text(review, style: TextStyle(fontSize: 16)),
            SizedBox(height: 12),
            Row(
              children: List.generate(rating,
                  (i) => Icon(Icons.star, color: Colors.orange, size: 20)),
            ),
          ],
        ),
      ),
    );
  }
}

class FooterSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color.fromARGB(255, 255, 204, 153),
      padding: EdgeInsets.symmetric(vertical: 32, horizontal: 24),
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
                    Row(
                      children: [
                        Image.asset('assets/images/logo1.png', height: 60),
                        SizedBox(width: 8),
                        Text('   mVruksha\nSOFTWARES',
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 22)),
                      ],
                    ),
                    SizedBox(height: 12),
                    Text(
                        "Feel free to reach out to us at any time with your mVruksha Softwares concerns; we're here to help and ensure your online presence meets your expectations.",
                        style: TextStyle(fontSize: 16)),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.location_on, size: 18),
                        SizedBox(width: 4),
                        Text('Bangalore, Karnataka'),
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
                            fontWeight: FontWeight.bold, fontSize: 18)),
                    SizedBox(height: 8),
                    Text('Home'),
                    Text('About'),
                    Text('Services'),
                    Text('Careers'),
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
                            fontWeight: FontWeight.bold, fontSize: 18)),
                    SizedBox(height: 8),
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
                            fontWeight: FontWeight.bold, fontSize: 18)),
                    SizedBox(height: 8),
                    Text('Subscribe to our newsletter'),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: 'Enter your email',
                              filled: true,
                              fillColor: Colors.white,
                              border: OutlineInputBorder(),
                            ),
                          ),
                        ),
                        SizedBox(width: 8),
                        ElevatedButton(onPressed: () {}, child: Text('Go')),
                      ],
                    ),
                    SizedBox(height: 12),
                    Row(
                      children: [
                        Icon(Icons.alternate_email, size: 28),
                        SizedBox(width: 8),
                        Icon(Icons.facebook, size: 28),
                        SizedBox(width: 8),
                        Icon(Icons.business_center, size: 28),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 24),
          Divider(),
          Center(
            child: Text(
                'Made with ❤ by mVruksha Softwares\n© 2025 mVruksha Softwares. All rights reserved.',
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}
