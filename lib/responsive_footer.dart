import 'package:flutter/material.dart';

class ResponsiveFooter extends StatelessWidget {
  const ResponsiveFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Check screen width
        if (constraints.maxWidth < 600) {
          // 📱 Mobile View → vertical layout
          return _buildFooterAxis(Axis.vertical,
              crossAxis: CrossAxisAlignment.start);
        } else if (constraints.maxWidth < 1000) {
          // 📲 Tablet View → 2-column
          return _buildFooterWrap(2);
        } else {
          // 🖥️ Desktop View → 3-column
          return _buildFooterWrap(3);
        }
      },
    );
  }

  Widget _buildFooterAxis(Axis axis,
      {CrossAxisAlignment crossAxis = CrossAxisAlignment.center}) {
    return Container(
      color: Colors.orange[200],
      padding: const EdgeInsets.all(16),
      child: Flex(
        direction: axis,
        crossAxisAlignment: crossAxis,
        children: [
          _aboutSection(),
          const SizedBox(height: 16, width: 16),
          _linksSection(),
          const SizedBox(height: 16, width: 16),
          _connectSection(),
        ],
      ),
    );
  }

  Widget _buildFooterWrap(int columns) {
    return Container(
      color: Colors.orange[200],
      padding: const EdgeInsets.all(24),
      child: Wrap(
        spacing: 40,
        runSpacing: 24,
        children: [
          SizedBox(width: 250, child: _aboutSection()),
          SizedBox(width: 200, child: _linksSection()),
          SizedBox(width: 250, child: _connectSection()),
        ],
      ),
    );
  }

  Widget _aboutSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text("mVruksha Softwares",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        SizedBox(height: 8),
        Text(
          "Feel free to reach out to us at any time with your mVruksha Softwares concerns; "
          "we're here to help and ensure your online presence meets your expectations.",
          style: TextStyle(fontSize: 14),
        ),
      ],
    );
  }

  Widget _linksSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text("Important Links",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        SizedBox(height: 8),
        Text("Home"),
        Text("About Us"),
        Text("Services"),
        Text("Careers"),
        Text("Contact Us"),
        Text("Privacy Policy"),
        Text("Terms of Use"),
      ],
    );
  }

  Widget _connectSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Stay Connected",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text("Subscribe to our newsletter"),
        const SizedBox(height: 8),
        Row(
          children: [
            ElevatedButton(onPressed: () {}, child: const Text("Go")),
            const SizedBox(width: 8),
            const Icon(Icons.camera_alt),
            const SizedBox(width: 8),
            const Icon(Icons.facebook),
            const SizedBox(width: 8),
            const Icon(Icons.grid_view),
          ],
        )
      ],
    );
  }
}
