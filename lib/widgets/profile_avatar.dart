import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/user/user_service.dart';

class ProfileAvatar extends ConsumerStatefulWidget {
  const ProfileAvatar({super.key});

  @override
  ConsumerState<ProfileAvatar> createState() => _ProfileAvatarState();
}

class _ProfileAvatarState extends ConsumerState<ProfileAvatar> {
  String? username;

  @override
  void initState() {
    super.initState();
    _loadUsername();
  }

  Future<void> _loadUsername() async {
    final userService = ref.read(userServiceProvider);
    final savedName = await userService.getUsername();
    if (mounted) {
      setState(() {
        username = savedName;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final firstLetter = (username != null && username!.isNotEmpty)
        ? username![0].toUpperCase()
        : '';

    return CircleAvatar(
      radius: 55,
      backgroundColor: Colors.blue,
      child: Text(
        firstLetter,
        style: const TextStyle(
          fontSize: 40,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
