import 'package:flutter/material.dart';

/// SEARCH WIDGET
/// Pass [onChanged] callback to filter content in the parent screen.
class Search extends StatefulWidget {
  final ValueChanged<String>? onChanged;

  const Search({super.key, this.onChanged});

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  @override
  Widget build(BuildContext context) {
    return TextField(
      textInputAction: TextInputAction.search,
      onChanged: widget.onChanged,
      decoration: InputDecoration(
        fillColor: Colors.grey.shade200,
        filled: true,
        hintText: 'Search',
        prefixIcon: const Icon(Icons.search),
        enabledBorder: _border,
        focusedBorder: _border,
        errorBorder: _border,
      ),
    );
  }

  OutlineInputBorder get _border {
    return OutlineInputBorder(
      borderSide: BorderSide.none,
      borderRadius: BorderRadius.circular(12),
    );
  }
}
