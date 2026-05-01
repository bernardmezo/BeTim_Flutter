import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../components/umkm_image.dart';
import '../providers/app_provider.dart';
import 'businessdetail.dart';

class FavoritesWidget extends StatelessWidget {
  const FavoritesWidget({super.key});

  static String routeName = 'Favorites';
  static String routePath = '/favorites';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('UMKM Favorit')),
      body: Consumer<AppProvider>(
        builder: (context, provider, _) {
          final favorites = provider.bookmarkedUMKMs;
          if (favorites.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: const [
                    Icon(Icons.bookmark_border, size: 40),
                    SizedBox(height: 12),
                    Text(
                      'Belum ada UMKM favorit.\nSimpan dari halaman pencarian.',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: provider.refresh,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 540),
                    child: Column(
                      children: favorites.map((umkm) {
                        return Card(
                          margin: const EdgeInsets.only(bottom: 14),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(16),
                            onTap: () => context.pushNamed(
                              BusinessDetailWidget.routeName,
                              queryParameters: {'id': umkm.id.toString()},
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(14),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(14),
                                    child: UmkmImage(
                                      imageUrl: umkm.imageUrl,
                                      localImagePath: umkm.localImagePath,
                                      width: double.infinity,
                                      height: 180,
                                      fit: BoxFit.cover,
                                      placeholderIcon:
                                          Icons.storefront_outlined,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          umkm.name,
                                          textAlign: TextAlign.center,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleLarge,
                                        ),
                                      ),
                                      IconButton(
                                        onPressed: () =>
                                            provider.toggleBookmark(umkm.id),
                                        icon: const Icon(Icons.bookmark),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Center(
                                    child: Text(
                                      '${umkm.category} • ${umkm.location}',
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  if (umkm.priceRange.isNotEmpty) ...[
                                    const SizedBox(height: 8),
                                    Center(
                                      child: Text(
                                        'Harga: ${umkm.priceRange}',
                                        textAlign: TextAlign.center,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium,
                                      ),
                                    ),
                                  ],
                                  const SizedBox(height: 10),
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 8,
                                    alignment: WrapAlignment.center,
                                    children: [
                                      Chip(
                                          label: Text(
                                              '${umkm.rating.toStringAsFixed(1)} ★')),
                                      if (umkm.isFeatured)
                                        const Chip(label: Text('Featured')),
                                      ...umkm.tags
                                          .take(3)
                                          .map((tag) => Chip(label: Text(tag))),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
