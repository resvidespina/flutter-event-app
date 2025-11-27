import 'package:flutter/material.dart';
import 'dart:io';
import 'dart:convert';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../utils/session.dart';
import '../app_topbar.dart';
import 'home_page.dart'; // untuk navigasi balik via BottomNavBar

class ProfilePage extends StatefulWidget {
  final int initialIndex;
  const ProfilePage({super.key, this.initialIndex = 4}); // default tab ke-5

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final ImagePicker _picker = ImagePicker();
  List<Map<String, dynamic>> activityList = [];

  String name = '';
  String email = '';
  File? selectedImage;

  @override
  void initState() {
    super.initState();
    _loadSessionData();
    _loadActivities();
  }

  Future<void> _loadSessionData() async {
    final n = await Session.getName();
    final e = await Session.getEmail();
    setState(() {
      name = n ?? '-';
      email = e ?? '-';
    });
  }

  Future<void> _loadActivities() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('activityList');
    if (data != null) {
      final decoded = jsonDecode(data) as List;
      setState(() {
        activityList = decoded.map((e) => {
          'title': e['title'],
          'location': e['location'],
          'date': e['date'],
          'image': e['image'] != null ? File(e['image']) : null,
        }).toList();
      });
    }
  }

  Future<void> _saveActivities() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(activityList.map((e) => {
      'title': e['title'],
      'location': e['location'],
      'date': e['date'],
      'image': e['image']?.path
    }).toList());
    await prefs.setString('activityList', encoded);
  }

  void _showActivityDialog({int? index}) {
    final isEditing = index != null;
    final titleController = TextEditingController(text: isEditing ? activityList[index!]['title'] : '');
    final locationController = TextEditingController(text: isEditing ? activityList[index!]['location'] : '');
    final dateController = TextEditingController(text: isEditing ? activityList[index!]['date'] : '');
    File? image = isEditing ? activityList[index!]['image'] : null;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.grey[900],
          title: Text(isEditing ? 'Edit Activity' : 'Add Activity', style: const TextStyle(color: Colors.white)),
          content: SingleChildScrollView(
            child: Column(
              children: [
                _buildInput("Title", titleController),
                const SizedBox(height: 8),
                _buildInput("Location", locationController),
                const SizedBox(height: 8),
                _buildInput("Date", dateController),
                const SizedBox(height: 8),
                ElevatedButton.icon(
                  onPressed: () async {
                    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
                    if (pickedFile != null) {
                      setState(() => image = File(pickedFile.path));
                    }
                  },
                  icon: const Icon(Icons.photo),
                  label: const Text("Choose Image"),
                ),
                if (image != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Image.file(image!, height: 100),
                  )
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel", style: TextStyle(color: Colors.white54)),
            ),
            ElevatedButton(
              onPressed: () async {
                if (titleController.text.isEmpty || locationController.text.isEmpty || dateController.text.isEmpty) return;

                setState(() {
                  if (isEditing) {
                    activityList[index!] = {
                      "title": titleController.text,
                      "location": locationController.text,
                      "date": dateController.text,
                      "image": image,
                    };
                  } else {
                    activityList.add({
                      "title": titleController.text,
                      "location": locationController.text,
                      "date": dateController.text,
                      "image": image,
                    });
                  }
                });

                await _saveActivities();
                Navigator.pop(context);
              },
              child: Text(isEditing ? "Update" : "Add"),
            ),
          ],
        );
      },
    );
  }

  Widget _buildInput(String label, TextEditingController controller) {
    return TextField(
      controller: controller,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white70),
        filled: true,
        fillColor: Colors.white10,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  void _deleteActivity(int index) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Delete Activity"),
        content: const Text("Yakin ingin menghapus aktivitas ini?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text("Cancel")),
          TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text("Delete", style: TextStyle(color: Colors.red))),
        ],
      ),
    );

    if (confirm ?? false) {
      setState(() => activityList.removeAt(index));
      await _saveActivities();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        children: [
          Center(
            child: Column(
              children: [
                const Text("My Profile", style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Container(width: 60, height: 3, color: Colors.red),
                const SizedBox(height: 10),
                CircleAvatar(
                  radius: 45,
                  backgroundImage: selectedImage != null
                      ? FileImage(selectedImage!)
                      : const AssetImage("assets/profile.jpeg") as ImageProvider,
                ),
                const SizedBox(height: 10),
                Text(name, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                Text(email, style: const TextStyle(color: Colors.white70, fontSize: 14)),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("History Kegiatan", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              IconButton(onPressed: () => _showActivityDialog(), icon: const Icon(Icons.add, color: Colors.white)),
            ],
          ),
          const SizedBox(height: 10),
          ...activityList.asMap().entries.map((entry) {
            final index = entry.key;
            final act = entry.value;
            return Card(
              color: Colors.white10,
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                contentPadding: const EdgeInsets.all(10),
                leading: act['image'] != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: Image.file(act['image'], width: 60, height: 60, fit: BoxFit.cover),
                      )
                    : const Icon(Icons.event, size: 40, color: Colors.white54),
                title: Text(act['title'], style: const TextStyle(color: Colors.white)),
                subtitle: Text("${act['date']} @ ${act['location']}", style: const TextStyle(color: Colors.white70, fontSize: 13)),
                trailing: PopupMenuButton<String>(
                  icon: const Icon(Icons.more_vert, color: Colors.white),
                  onSelected: (value) {
                    if (value == 'edit') _showActivityDialog(index: index);
                    if (value == 'delete') _deleteActivity(index);
                  },
                  itemBuilder: (context) => const [
                    PopupMenuItem(value: 'edit', child: Text('Edit')),
                    PopupMenuItem(value: 'delete', child: Text('Delete')),
                  ],
                ),
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}
