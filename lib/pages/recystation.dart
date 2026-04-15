import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:authentic/fihcier_configuration.dart';
import 'package:intl/intl.dart';


class Profile {
  final String? id;
  final String name;
  final String post;
  final DateTime date;
  final int likes;

  Profile({
    this.id,
    required this.name,
    required this.post,
    required this.date,
    this.likes = 0,
  });

  factory Profile.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return Profile(
      id: doc.id,
      name: data['name'] ?? '',
      post: data['post'] ?? '',
      date: (data['date'] as Timestamp).toDate(),
      likes: data['likes'] ?? 0,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'post': post,
      'date': Timestamp.fromDate(date),
      'likes': likes,
    };
  }
}

class Recystation extends StatefulWidget {
  const Recystation({super.key});

  @override
  State<Recystation> createState() => _RecystationState();
}

class _RecystationState extends State<Recystation> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String collectionPath = 'profiles';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
            'Recystation',
            style: TextStyle(
              fontSize: 25,
              color: const Color(0xFF4C6C49),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF4C6C49),
        onPressed: () => _showAddProfileDialog(context),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: _firestore.collection(collectionPath).orderBy('date', descending: true).snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Erreur: ${snapshot.error}'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final profiles = snapshot.data!.docs
              .map((doc) => Profile.fromFirestore(doc))
              .toList();

          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: profiles.length,
            itemBuilder: (context, index) {
              final profile = profiles[index];
              return _buildProfileCard(profile, context);
            },
          );
        },
      ),
    );
  }

  Widget _buildProfileCard(Profile profile, BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(8),
      height: ScreenUtils.screenHeight(context) * 0.3,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFF4C6C49)),
      ),
      child: Stack(
        children: [
          Positioned(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  profile.name,
                  style: const TextStyle(
                    fontSize: 25,
                    color: Color(0xFF4C6C49),
                  ),
                ),
                Text(
                  DateFormat('dd/MM/yyyy').format(profile.date),
                  style: const TextStyle(
                    fontSize: 25,
                    color: Color(0xFF4C6C49),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 50,
            child: Container(
              padding: const EdgeInsets.all(8),
              height: ScreenUtils.screenHeight(context) * 0.2,
              width: ScreenUtils.screenWidth(context) * 0.8,
              child: SingleChildScrollView(
                child: Text(
                  profile.post,
                  style: const TextStyle(
                    fontSize: 20,
                    color: Color(0xFF4C6C49),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 2,
            right: 5,
            child: Row(
              children: [
                IconButton(
                  onPressed: () => _likeProfile(profile),
                  icon: Icon(
                    Icons.favorite,
                    color: profile.likes > 0 ? Colors.red : Colors.grey,
                  ),
                ),
                if (profile.likes > 0) Text(
                  profile.likes.toString(),
                  style: const TextStyle(color: Colors.red),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showAddProfileDialog(BuildContext context) {
    final nameController = TextEditingController();
    final postController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Ajouter un nouveau profil'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Nom*'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: postController,
                decoration: const InputDecoration(labelText: 'Post*'),
                maxLines: 5,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4C6C49),
            ),
            onPressed: () async {
              if (nameController.text.isEmpty || postController.text.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Veuillez remplir tous les champs')));
                return;
              }

              try {
                await _firestore.collection(collectionPath).add({
                  'name': nameController.text,
                  'post': postController.text,
                  'date': Timestamp.now(),
                  'likes': 0,
                });
                if (mounted) Navigator.pop(context);
              } catch (e) {
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Erreur: $e')));
                }
              }
            },
            child: const Text('Ajouter', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Future<void> _likeProfile(Profile profile) async {
    try {
      await _firestore.collection(collectionPath).doc(profile.id).update({
        'likes': FieldValue.increment(1),
      });
    } catch (e) {
      debugPrint('Erreur lors du like: $e');
    }
  }
}