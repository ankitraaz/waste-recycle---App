import 'package:flutter/material.dart';
import 'package:waste_recycle/pages/settings_page.dart';
import 'package:waste_recycle/pages/upload_itmes.dart';
import 'package:waste_recycle/services/category_item.dart';
import 'package:waste_recycle/services/widget_support.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  /// Navigate to upload page with the selected category
  void navigateToUpload(String category) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => UploadPage(category: category)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Row with a greeting and user profile picture
              Padding(
                padding: const EdgeInsets.only(left: 20.0, top: 20.0),
                child: Row(
                  children: [
                    Text('Hello, ', style: AppWidget.headlinetextstyle(26)),
                    Text('Ankit', style: AppWidget.greentextstyle(25)),
                    const Spacer(),
                    Padding(
                      padding: const EdgeInsets.only(right: 20.0),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const SettingsPage(),
                            ),
                          );
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.asset(
                            'assets/images/Ankit pic.jpg',
                            height: 60,
                            width: 50,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30.0),

              // Main banner image
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset('assets/images/homerec.png'),
                  ),
                ),
              ),
              const SizedBox(height: 20.0),

              // Categories Section Title
              Padding(
                padding: const EdgeInsets.only(left: 20.0),
                child: Text(
                  'Categories',
                  style: AppWidget.headlinetextstyle(22.0),
                ),
              ),
              const SizedBox(height: 20.0),

              // Horizontal scrollable list for categories
              SizedBox(
                height: 120,
                child: ListView(
                  padding: const EdgeInsets.only(left: 20, right: 20),
                  scrollDirection: Axis.horizontal,
                  children: [
                    GestureDetector(
                      onTap: () => navigateToUpload('Plastic'),
                      child: CategoryItem(
                        title: 'Plastic',
                        imagePath: 'assets/images/plas.png',
                      ),
                    ),
                    const SizedBox(width: 20),
                    GestureDetector(
                      onTap: () => navigateToUpload('Paper'),
                      child: CategoryItem(
                        title: 'Paper',
                        imagePath: 'assets/images/papertrash.png',
                      ),
                    ),
                    const SizedBox(width: 20),
                    GestureDetector(
                      onTap: () => navigateToUpload('Glass'),
                      child: CategoryItem(
                        title: 'Glass',
                        imagePath: 'assets/images/glasstrash.png',
                      ),
                    ),
                    const SizedBox(width: 20),
                    GestureDetector(
                      onTap: () => navigateToUpload('Metal'),
                      child: CategoryItem(
                        title: 'Metal',
                        imagePath: 'assets/images/metaltrash.png',
                      ),
                    ),
                    const SizedBox(width: 20),
                    GestureDetector(
                      onTap: () => navigateToUpload('Battery'),
                      child: CategoryItem(
                        title: 'Battery',
                        imagePath: 'assets/images/battery.png',
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.only(left: 22.0),
                child: Text(
                  'Pending Request',
                  style: AppWidget.headlinetextstyle(20),
                ),
              ),
              const SizedBox(height: 20.0),
              Container(
                margin: EdgeInsets.only(left: 20.0, right: 20.0),
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20.0),
                  border: Border.all(color: Colors.black45, width: 2.0),
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.location_on, color: Colors.green),
                        const SizedBox(width: 10.0),
                        Text(
                          'Electronic City, Bengaluru',
                          style: AppWidget.normaltextstyle(20.0),
                        ),
                      ],
                    ),
                    const Divider(),
                    Image.asset(
                      'assets/images/dri.png',
                      height: 150,
                      width: 150,
                    ),
                    const SizedBox(height: 10.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.layers, color: Colors.green, size: 30.0),
                        const SizedBox(height: 10.0),
                        Text('3', style: AppWidget.normaltextstyle(24.0)),
                      ],
                    ),
                    const SizedBox(height: 10.0),
                  ],
                ),
              ),
              const SizedBox(height: 30.0),
            ],
          ),
        ),
      ),
    );
  }
}
