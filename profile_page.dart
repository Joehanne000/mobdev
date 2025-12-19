import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: const [
                    CircleAvatar(
                      radius: 50,
                      backgroundImage: NetworkImage(
                        'https://i.imgur.com/QCNbOAo.png',
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Joehanne Harry Tauschek',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      'IT / Flutter Student',
                      style: TextStyle(color: Colors.grey),
                    ),
                    SizedBox(height: 12),
                    Text(
                      'I am passionate about mobile app development and UI/UX design using Flutter.',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'My Gallery',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              children: const [
                GalleryImage(url: 'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee'),
                GalleryImage(url: 'https://images.unsplash.com/photo-1501785888041-af3ef285b470'),
                GalleryImage(url: 'https://images.unsplash.com/photo-1491553895911-0055eca6402d'),
                GalleryImage(url: 'https://images.unsplash.com/photo-1503264116251-35a269479413'),
                GalleryImage(url: 'https://images.unsplash.com/photo-1519681393784-d120267933ba'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class GalleryImage extends StatelessWidget {
  final String url;

  const GalleryImage({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.network(
        url,
        fit: BoxFit.cover,
      ),
    );
  }
}
