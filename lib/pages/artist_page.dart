import 'package:flutter/material.dart';

class ArtistPage extends StatelessWidget {
  const ArtistPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> artists = [
      {
        "name": "NCT WISH",
        "description":
            "Fresh unit of NCT delivering energetic and global-friendly performances.",
        "image": "assets/artist1.jpg",
      },
      {
        "name": "Nadin Amizah",
        "description":
            "Indie singer with poetic lyrics and deeply emotional melodies.",
        "image": "assets/artist2.jpg",
      },
      {
        "name": "Rony Parulian",
        "description":
            "Powerful ballad singer rising in the Indonesian music scene.",
        "image": "assets/artist3.jpg",
      },
      {
        "name": "Paul",
        "description":
            "Singer-songwriter blending R&B and pop with heartfelt lyrics.",
        "image": "assets/artist4.jpg",
      },
      {
        "name": "Lesti Kejora",
        "description":
            "Dangdut diva with a golden voice and strong fanbase.",
        "image": "assets/artist5.jpg",
      },
      {
        "name": "Raisa",
        "description":
            "Elegant pop star known for timeless Indonesian love songs.",
        "image": "assets/artist6.jpg",
      },
      {
        "name": "NCT DREAM",
        "description":
            "Youthful sub-unit of NCT with catchy tunes and high energy.",
        "image": "assets/artist7.jpg",
      },
      {
        "name": "Rossa",
        "description":
            "Queen of ballads with a long-standing iconic career.",
        "image": "assets/artist8.jpg",
      },
      {
        "name": "Ziva Magnolya",
        "description":
            "Young vocal powerhouse with emotional delivery.",
        "image": "assets/artist9.jpg",
      },
      {
        "name": "Ramengvrl",
        "description":
            "Indonesian rapper breaking barriers with bold style.",
        "image": "assets/artist10.jpg",
      },
      {
        "name": "IU",
        "description":
            "Korean soloist beloved for her angelic voice and artistry.",
        "image": "assets/artist11.jpg",
      },
      {
        "name": "Treasure",
        "description":
            "YG boy group known for explosive performances and charm.",
        "image": "assets/artist12.jpg",
      },
      {
        "name": "Pamungkas",
        "description":
            "Indie-pop artist with soul-stirring lyrics and unique tone.",
        "image": "assets/artist13.jpg",
      },
      {
        "name": "Jungkook (BTS)",
        "description":
            "Main vocalist of BTS with global influence and vocal talent.",
        "image": "assets/artist14.jpg",
      },
      {
        "name": "Coldplay",
        "description":
            "British band with anthemic songs and worldwide tours.",
        "image": "assets/artist15.jpg",
      },
      {
        "name": "ENHYPEN",
        "description":
            "Rising K-pop group combining visuals and performance power.",
        "image": "assets/artist16.jpg",
      },
      {
        "name": "Fiersa Besari",
        "description":
            "Lyricist and musician sharing deep thoughts through folk tunes.",
        "image": "assets/artist17.jpg",
      },
      {
        "name": "Red Velvet",
        "description":
            "K-pop girl group mixing elegance, pop, and charisma.",
        "image": "assets/artist18.jpg",
      },
      {
        "name": "Noah",
        "description":
            "Legendary Indonesian band with timeless rock-pop hits.",
        "image": "assets/artist19.jpg",
      },
      {
        "name": "Tulus",
        "description":
            "Pop-jazz singer known for expressive vocals and musical warmth.",
        "image": "assets/artist20.jpg",
      },
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        children: [
          const Center(
            child: Text(
              "Artists Who Have Been With Us",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 4),
          const Center(
            child: SizedBox(
              width: 60,
              height: 3,
              child: DecoratedBox(
                decoration: BoxDecoration(color: Colors.red),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Artist List
          ...artists.map((artist) {
            return Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      artist['image']!,
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          artist['name']!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          artist['description']!,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            ClipOval(
                              child: Image.asset(
                                'assets/instagram.jpeg',
                                width: 24,
                                height: 24,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(width: 12),
                            ClipOval(
                              child: Image.asset(
                                'assets/spotify.jpeg',
                                width: 24,
                                height: 24,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
