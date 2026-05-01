import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../components/umkm_image.dart';
import '../providers/app_provider.dart';
import 'businessdetail.dart';

class SearchExploreWidget extends StatefulWidget {
  const SearchExploreWidget({super.key});

  static String routeName = 'SearchExplore';
  static String routePath = '/searchExplore';

  @override
  State<SearchExploreWidget> createState() => _SearchExploreWidgetState();
}

class _SearchExploreWidgetState extends State<SearchExploreWidget> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cari UMKM'),
        actions: [
          IconButton(
            tooltip: 'Lihat peta',
            onPressed: () => context.pushNamed('MapView'),
            icon: const Icon(Icons.map_outlined),
          ),
          IconButton(
            tooltip: 'Registrasi UMKM',
            onPressed: () => context.pushNamed('UMKMRegistration'),
            icon: const Icon(Icons.add_business_outlined),
          ),
        ],
      ),
      body: Consumer<AppProvider>(
        builder: (context, provider, _) {
          final categories = provider.categories;
          return RefreshIndicator(
            onRefresh: provider.refresh,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                TextField(
                  controller: _searchController,
                  decoration: const InputDecoration(
                    hintText: 'Cari nama, kategori, atau lokasi',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                  onChanged: provider.setSearchQuery,
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 42,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: categories.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final category = categories[index];
                      final selected = provider.selectedCategory == category;
                      return FilterChip(
                        selected: selected,
                        label: Text(category),
                        onSelected: (_) => provider.setCategoryFilter(category),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  initialValue: provider.selectedSort,
                  decoration: const InputDecoration(
                    labelText: 'Urutkan',
                    border: OutlineInputBorder(),
                  ),
                  items: provider.sortOptions
                      .map(
                        (option) => DropdownMenuItem<String>(
                          value: option,
                          child: Text(option),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value == null) {
                      return;
                    }
                    provider.setSortOption(value);
                  },
                ),
                const SizedBox(height: 12),
                Text(
                  'Menampilkan ${provider.umkms.length} UMKM',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 12),
                if (provider.isLoading)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (provider.umkms.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: const [
                          Icon(Icons.search_off, size: 32),
                          SizedBox(height: 8),
                          Text(
                              'Tidak ada UMKM yang cocok dengan filter saat ini.'),
                        ],
                      ),
                    ),
                  )
                else
                  ...provider.umkms.map(
                    (umkm) => Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () => context.pushNamed(
                          BusinessDetailWidget.routeName,
                          queryParameters: {'id': umkm.id.toString()},
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: UmkmImage(
                                  imageUrl: umkm.imageUrl,
                                  localImagePath: umkm.localImagePath,
                                  width: 92,
                                  height: 92,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            umkm.name,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleMedium,
                                          ),
                                        ),
                                        IconButton(
                                          visualDensity: VisualDensity.compact,
                                          tooltip: 'Bookmark',
                                          onPressed: () =>
                                              provider.toggleBookmark(umkm.id),
                                          icon: Icon(
                                            provider.isBookmarked(umkm.id)
                                                ? Icons.bookmark
                                                : Icons.bookmark_border,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 2),
                                    Text(umkm.category),
                                    const SizedBox(height: 4),
                                    Text(
                                      umkm.location,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style:
                                          Theme.of(context).textTheme.bodySmall,
                                    ),
                                    const SizedBox(height: 6),
                                    Row(
                                      children: [
                                        const Icon(Icons.star,
                                            size: 16, color: Colors.amber),
                                        const SizedBox(width: 4),
                                        Text(umkm.rating.toStringAsFixed(1)),
                                        if (provider.selectedSort ==
                                            'Terdekat') ...[
                                          const SizedBox(width: 8),
                                          Text(
                                            '• ${provider.distanceToReference(umkm).toStringAsFixed(2)} km',
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall,
                                          ),
                                        ],
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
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
