import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/notificationService.dart';
import '../utils/event_storage.dart'; // tambahkan ini

import '../app_topbar.dart';
import 'event_page.dart';
import 'artist_page.dart';
import 'contact_page.dart';
import 'profile_page.dart';

import 'event_details/nct_dream_detail.dart';
import 'event_details/mark_detail.dart';
import 'event_details/nct_wish_detail.dart';
import 'event_details/stayc_detail.dart';

class HomePage extends StatefulWidget {
  final int initialIndex;
  const HomePage({super.key, this.initialIndex = 2});

  @override
  State<HomePage> createState() => _HomePageState();
  
}

class _HomePageState extends State<HomePage> {
  late int _selectedIndex;

  final List<String> _titles = [
    "Event",
    "Artist",
    "Home",
    "Contact",
    "Profile",
  ];

  final List<Widget> _pages = [];

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
    _pages.addAll([
      EventPage(),
      ArtistPage(),
      const CenterPage(),
      ContactPage(),
      const ProfilePage(),
    ]);
  }

  void _onTap(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildTopBar(context, _titles[_selectedIndex]),
      backgroundColor: Colors.black,
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onTap,
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.event), label: 'Event'),
          BottomNavigationBarItem(icon: Icon(Icons.music_note), label: 'Artist'),
          BottomNavigationBarItem(
            icon: CircleAvatar(
              backgroundColor: Colors.white,
              radius: 20,
              child: Icon(Icons.home, color: Colors.black),
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.contact_mail), label: 'Contact'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class CenterPage extends StatefulWidget {
  const CenterPage({super.key});

  @override
  State<CenterPage> createState() => _CenterPageState();
}

class _CenterPageState extends State<CenterPage> {
  late final PageController _pageController;
  Timer? _autoScrollTimer;
  int _currentIndex = 1;

  

  List<Map<String, dynamic>> upcomingEvents = [];

  final List<String> _originalImages = [
    'assets/slider1.jpg',
    'assets/slider2.jpg',
    'assets/slider3.jpg',
    'assets/slider4.jpg',
    'assets/slider5.jpg',
  ];

  List<String> get _loopedImages => [
        _originalImages.last,
        ..._originalImages,
        _originalImages.first,
      ];

  void _startAutoScroll() {
    _autoScrollTimer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (!_pageController.hasClients) return;

      _currentIndex++;
      _pageController.animateToPage(
        _currentIndex,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );

      if (_currentIndex == _loopedImages.length - 1) {
        Future.delayed(const Duration(milliseconds: 500), () {
          if (_pageController.hasClients) {
            _pageController.jumpToPage(1);
            _currentIndex = 1;
          }
        });
      }
    });
  }

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentIndex, viewportFraction: 0.9);
    _startAutoScroll();
    _loadEvents();
  }

  Future<void> _loadEvents() async {
    final loaded = await EventStorage.loadEvents();
    setState(() {
      upcomingEvents = loaded.isEmpty
          ? [
              {
                "image": "assets/event1.jpg",
                "title": "NCT Dream Concert 2025",
                "description": "Konser spektakuler NCT Dream di Jakarta tahun 2025.",
                "date": "2025-08-20T00:00:00.000"
              },
              {
                "image": "assets/event2.jpg",
                "title": "Mark Fansign in Jakarta 2025",
                "description": "Jumpa fans eksklusif bersama Mark dari NCT.",
                "date": "2025-09-10T00:00:00.000"
              },
              {
                "image": "assets/event3.jpg",
                "title": "NCT Wish First Concert",
                "description": "Penampilan perdana dari NCT Wish dalam konser besar mereka.",
                "date": "2025-07-15T00:00:00.000"
              },
              {
                "image": "assets/event4.jpg",
                "title": "STAYC Live Concert 2025",
                "description": "Konser live STAYC yang penuh energi dan kejutan.",
                "date": "2025-11-02T00:00:00.000"
              },
            ]
          : loaded;
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _autoScrollTimer?.cancel();
    super.dispose();
  }

  void _navigateToDetail(BuildContext context, String title) {
    Widget page;
    switch (title) {
      case "NCT Dream Concert 2025":
        page = const NCTDreamDetailPage();
        break;
      case "Mark Fansign in Jakarta 2025":
        page = const MarkDetailPage();
        break;
      case "NCT Wish First Concert":
        page = const NCTWishDetailPage();
        break;
      case "STAYC Live Concert 2025":
        page = const StaycDetailPage();
        break;
      default:
        page = const Scaffold(
          backgroundColor: Colors.black,
          body: Center(child: Text("No Detail", style: TextStyle(color: Colors.white))),
        );
    }

    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        child: const Icon(Icons.add, color: Colors.black),
        onPressed: () async {
          final newEvent = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddEventPage()),
          );

          if (newEvent != null) {
            setState(() {
              upcomingEvents.add(newEvent);
            });
            await EventStorage.saveEvents(upcomingEvents); // simpan ke SharedPreferences
          }
        },
      ),
      body: ListView(
        children: [
          const SizedBox(height: 16),
          SizedBox(
            height: 200,
            child: PageView.builder(
              controller: _pageController,
              itemCount: _loopedImages.length,
              itemBuilder: (context, index) {
                return Image.asset(_loopedImages[index], fit: BoxFit.cover);
              },
            ),
          ),
          const SizedBox(height: 24),
          const Center(
            child: Text(
              "Upcoming Events",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: upcomingEvents.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.7,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemBuilder: (context, index) {
                final event = upcomingEvents[index];
                return EventCard(
                  imagePath: event['image'],
                  title: event['title'],
                  onEdit: () async {
                    final updatedEvent = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => AddEventPage(editData: event),
                      ),
                    );

                    if (updatedEvent != null) {
                      setState(() {
                        upcomingEvents[index] = updatedEvent;
                      });
                      await EventStorage.saveEvents(upcomingEvents);
                      
                      NotificationService.addNotification({
                        'title': updatedEvent['title'],
                        'message': 'Event berhasil diperbarui!',
                        'timestamp': DateTime.now(),
                      });
                    }
                  },
                  onDelete: () async {
                    setState(() {
                      upcomingEvents.removeAt(index);
                    });
                    await EventStorage.saveEvents(upcomingEvents);

                    NotificationService.addNotification({
                      'title': 'Event Dihapus',
                      'message': 'Event telah berhasil dihapus.',
                      'timestamp': DateTime.now(),
                    });
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 24),
          Center(
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const HomePage(initialIndex: 0)),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              ),
              child: const Text(
                "Explore More Events  →",
                style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

class EventCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  const EventCard({
    required this.imagePath,
    required this.title,
    required this.onDelete,
    required this.onEdit,
  });

  void _navigateToDetail(BuildContext context) {
    Widget page;
    switch (title) {
      case "NCT Dream Concert 2025":
        page = const NCTDreamDetailPage();
        break;
      case "Mark Fansign in Jakarta 2025":
        page = const MarkDetailPage();
        break;
      case "NCT Wish First Concert":
        page = const NCTWishDetailPage();
        break;
      case "STAYC Live Concert 2025":
        page = const StaycDetailPage();
        break;
      default:
        page = const Scaffold(
          backgroundColor: Colors.black,
          body: Center(child: Text("No Detail Page", style: TextStyle(color: Colors.white))),
        );
    }

    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    final imageWidget = imagePath.contains('assets/')
        ? Image.asset(imagePath, fit: BoxFit.cover, width: double.infinity, height: 300)
        : Image.file(File(imagePath), fit: BoxFit.cover, width: double.infinity, height: 300);

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Stack(
        children: [
          imageWidget,
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              color: Colors.black54,
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Text(title, style: const TextStyle(color: Colors.white, fontSize: 16)),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      TextButton(
                        onPressed: onEdit,
                        child: const Text("Edit", style: TextStyle(color: Colors.amber)),
                      ),
                      TextButton(
                        onPressed: onDelete,
                        child: const Text("Delete", style: TextStyle(color: Colors.amber)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ElevatedButton(
                    onPressed: () => _navigateToDetail(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    ),
                    child: const Text("View Detail", style: TextStyle(color: Colors.black)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AddEventPage extends StatefulWidget {
  final Map<String, dynamic>? editData;
  const AddEventPage({super.key, this.editData});

  @override
  State<AddEventPage> createState() => _AddEventPageState();
}

class _AddEventPageState extends State<AddEventPage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  DateTime? _selectedDate;
  File? _selectedImage;

  @override
  void initState() {
    super.initState();

    if (widget.editData != null) {
      _titleController.text = widget.editData!['title'] ?? '';
      _descriptionController.text = widget.editData!['description'] ?? '';
      _selectedDate = DateTime.tryParse(widget.editData!['date'] ?? '');
      final imagePath = widget.editData!['image'];
      if (imagePath != null && !imagePath.contains('assets/')) {
        _selectedImage = File(imagePath);
      }
    }
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      setState(() {
        _selectedImage = File(picked.path);
      });
    }
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2023),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(data: ThemeData.dark(), child: child!);
      },
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  void _submitEvent() {
    if (_selectedImage != null &&
        _titleController.text.isNotEmpty &&
        _descriptionController.text.isNotEmpty &&
        _selectedDate != null) {
      final result = {
        'image': _selectedImage!.path,
        'title': _titleController.text,
        'description': _descriptionController.text,
        'date': _selectedDate!.toIso8601String(),
      };

      NotificationService.addNotification({
        'title': _titleController.text,
        'message': widget.editData == null
            ? 'Event berhasil ditambahkan!'
            : 'Event berhasil diedit!',
        'timestamp': DateTime.now().toIso8601String(),
      });

      Navigator.pop(context, result);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(widget.editData == null
              ? "Event berhasil ditambahkan!"
              : "Event berhasil diedit!"),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Isi semua data dan pilih gambar')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.editData != null;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(isEdit ? 'Edit Event' : 'Add New Event'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            GestureDetector(
              onTap: _pickImage,
              child: Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[800],
                  borderRadius: BorderRadius.circular(12),
                  image: _selectedImage != null
                      ? DecorationImage(
                          image: FileImage(_selectedImage!),
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child: _selectedImage == null
                    ? const Center(
                        child:
                            Icon(Icons.add_a_photo, color: Colors.white, size: 40),
                      )
                    : null,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _titleController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: 'Event Title',
                labelStyle: const TextStyle(color: Colors.white),
                filled: true,
                fillColor: Colors.grey[900],
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _descriptionController,
              style: const TextStyle(color: Colors.white),
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'Description',
                labelStyle: const TextStyle(color: Colors.white),
                filled: true,
                fillColor: Colors.grey[900],
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
            const SizedBox(height: 12),
            ListTile(
              tileColor: Colors.grey[850],
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              title: Text(
                _selectedDate == null
                    ? 'Pick Event Date'
                    : 'Event Date: ${_selectedDate!.toLocal().toString().split(' ')[0]}',
                style: const TextStyle(color: Colors.white),
              ),
              trailing: const Icon(Icons.calendar_today, color: Colors.white),
              onTap: _pickDate,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _submitEvent,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
              ),
              child: Text(
                isEdit ? 'Update Event' : 'Add Event',
                style: const TextStyle(color: Colors.black),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
