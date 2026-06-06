import 'package:flutter/material.dart';

class SearchWidget extends StatelessWidget {
  final ValueChanged<String>? onChanged;
  const SearchWidget({super.key, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(color: const Color(0xFFF8F8F8), borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          const Icon(Icons.search, color: Color(0xFFF5B612)),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              onChanged: onChanged,
              decoration: const InputDecoration(hintText: 'Find your favorite furniture', border: InputBorder.none, hintStyle: TextStyle(color: Colors.grey, fontSize: 14)),
            ),
          ),
          const Icon(Icons.tune, color: Color(0xFFF5B612), size: 20)
        ],
      ),
    );
  }
}