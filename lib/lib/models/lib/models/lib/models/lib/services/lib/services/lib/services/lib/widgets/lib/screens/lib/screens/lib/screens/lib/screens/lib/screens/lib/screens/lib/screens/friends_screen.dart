import 'package:flutter/material.dart';
import '../models/friend_challenge.dart';

class FriendsScreen extends StatelessWidget {
  final List<FriendChallenge> friends;
  final void Function(String name, String form, String challengeText)
      onAddFriend;

  const FriendsScreen({
    super.key,
    required this.friends,
    required this.onAddFriend,
  });

  Future<void> _showAddFriendDialog(BuildContext context) async {
    String name = '';
    String form = 'Super Saiyan';
    String challenge = 'Allenamento 4x/settimana per 30 giorni';

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF131722),
        title: const Text('Nuova sfida amico'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                decoration: const InputDecoration(labelText: 'Nome amico'),
                onChanged: (v) => name = v.trim(),
              ),
              TextFormField(
                initialValue: form,
                decoration: const InputDecoration(labelText: 'Forma attuale'),
                onChanged: (v) => form = v.trim(),
              ),
              TextFormField(
                initialValue: challenge,
                decoration: const InputDecoration(labelText: 'Sfida'),
                onChanged: (v) => challenge = v.trim(),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Annulla'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Aggiungi'),
          ),
        ],
      ),
    );

    if (ok == true && name.isNotEmpty) {
      onAddFriend(name, form.isEmpty ? 'Base' : form, challenge);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddFriendDialog(context),
        child: const Icon(Icons.person_add),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: friends.length,
        itemBuilder: (context, index) {
          final f = friends[index];
          return Card(
            color: const Color(0xFF131722),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        f.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        f.form,
                        style: const TextStyle(
                          color: Color(0xFFF97316),
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    f.challengeText,
                    style: const TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 10),
                  LinearProgressIndicator(
                    value: (f.progressPercent.clamp(0, 100)) / 100,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Completamento: ${f.progressPercent}%',
                    style: const TextStyle(fontSize: 12, color: Colors.white60),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
