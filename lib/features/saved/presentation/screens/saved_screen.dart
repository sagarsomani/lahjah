import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../provider/favourite_prover.dart';

class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider =
    Provider.of<FavoriteProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Saved Packages"),
      ),
      body: provider.savedPackages.isEmpty
          ? const Center(
        child: Text(
          "No saved packages yet",
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey,
          ),
        ),
      )
          : ListView.builder(
        itemCount:
        provider.savedPackages.length,
        itemBuilder: (context, index) {
          final item =
          provider.savedPackages[index];

          return Card(
            margin:
            const EdgeInsets.all(12),
            child: ListTile(
              leading: Image.asset(
                item['image'],
                width: 60,
                fit: BoxFit.cover,
              ),

              title:
              Text(item['title']),

              subtitle: Text(
                "⭐ ${item['rating']}",
              ),

              trailing: Row(
                mainAxisSize:
                MainAxisSize.min,
                children: [
                  Text(item['price']),

                  const SizedBox(
                      width: 12),

                  IconButton(
                    onPressed: () {
                      provider
                          .toggleFavorite(
                        title:
                        item['title'],
                        image:
                        item['image'],
                        price:
                        item['price'],
                      );
                    },
                    icon: const Icon(
                      Icons.favorite,
                      color: Colors.red,
                    ),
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