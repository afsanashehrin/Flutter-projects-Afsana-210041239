// lib/features/home/presentation/widgets/collection_card.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../data/models/collection_model.dart';

class CollectionCard extends StatelessWidget {
  final CollectionModel collection;
  
  const CollectionCard({super.key, required this.collection});

  @override
  Widget build(BuildContext context) {
    // Use a simple placeholder if no image is available
    final hasImage = collection.imageUrl != null && collection.imageUrl!.isNotEmpty;
    
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          context.push('/collection/${collection.id}');
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Collection Image
            Container(
              height: 200,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
                color: hasImage ? null : Colors.grey[200],
                image: hasImage 
                    ? DecorationImage(
                        image: NetworkImage(collection.imageUrl!),
                        fit: BoxFit.cover,
                      )
                    : null,
              ),
              child: hasImage 
                  ? null
                  : Center(
                      child: Icon(
                        Icons.collections,
                        size: 64,
                        color: Colors.grey[400],
                      ),
                    ),
            ),
            
            // Collection Details
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    collection.name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  
                  const SizedBox(height: 8),
                  
                  // Product Count
                  Text(
                    '${collection.productCount} ${collection.productCount == 1 ? 'product' : 'products'}',
                    style: TextStyle(
                      fontSize: 14,
                      color: collection.productCount > 0 ? Colors.green : Colors.grey,
                      fontWeight: collection.productCount > 0 ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}