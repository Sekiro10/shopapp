import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/user/user_service.dart';
import '../themes/toggle_theme.dart';

class AvatarHeader extends ConsumerStatefulWidget {
  const AvatarHeader({super.key});

  @override
  ConsumerState<AvatarHeader> createState() => _AvatarHeaderState();
}

class _AvatarHeaderState extends ConsumerState<AvatarHeader> {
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

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CircleAvatar(
          radius: 30,
          backgroundColor: Colors.blue,
          child: Text(
            firstLetter,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'WELCOME TO YOUR STORE',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Colors.grey,
              ),
            ),
            Text(
              username ?? '',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const Spacer(),
        const TogglePage(),
      ],
    );
  }
}
