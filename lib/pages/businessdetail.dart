import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:timeago/timeago.dart' as timeago;

import '../components/umkm_image.dart';
import '../models/umkm_review.dart';
import '../providers/app_provider.dart';

class BusinessDetailWidget extends StatefulWidget {
  const BusinessDetailWidget({super.key, this.id});

  static String routeName = 'BusinessDetail';
  static String routePath = '/businessDetail';

  final String? id;

  @override
  State<BusinessDetailWidget> createState() => _BusinessDetailWidgetState();
}

class _BusinessDetailWidgetState extends State<BusinessDetailWidget> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _commentController = TextEditingController();
  double _pendingRating = 5;

  int? get _umkmId => int.tryParse(widget.id ?? '');

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final id = _umkmId;
      if (id != null && mounted) {
        context.read<AppProvider>().loadReviews(id);
      }
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _showReviewBottomSheet(BuildContext context, int umkmId) async {
    _nameController.clear();
    _commentController.clear();
    _pendingRating = 5;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            16,
            12,
            16,
            MediaQuery.of(context).viewInsets.bottom + 16,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _nameController,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Nama Anda',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Text('Rating'),
                  Expanded(
                    child: Slider(
                      value: _pendingRating,
                      min: 1,
                      max: 5,
                      divisions: 8,
                      label: _pendingRating.toStringAsFixed(1),
                      onChanged: (value) =>
                          setState(() => _pendingRating = value),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              TextField(
                controller: _commentController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Ulasan',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () async {
                    final name = _nameController.text.trim();
                    final comment = _commentController.text.trim();
                    if (name.isEmpty || comment.isEmpty) {
                      return;
                    }
                    await context.read<AppProvider>().addReview(
                          umkmId: umkmId,
                          userName: name,
                          rating: _pendingRating,
                          comment: comment,
                        );
                    if (!context.mounted) {
                      return;
                    }
                    Navigator.of(context).pop();
                  },
                  icon: const Icon(Icons.send_outlined),
                  label: const Text('Kirim Ulasan'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final umkmId = _umkmId;
    if (umkmId == null) {
      return const Scaffold(
        body: Center(child: Text('ID UMKM tidak valid.')),
      );
    }

    return Consumer<AppProvider>(
      builder: (context, provider, _) {
        final umkm = provider.getById(umkmId);
        if (umkm == null) {
          return const Scaffold(
            body: Center(child: Text('UMKM tidak ditemukan.')),
          );
        }

        final reviews = provider.currentReviews;
        return Scaffold(
          appBar: AppBar(
            title: Text(umkm.name),
            actions: [
              IconButton(
                tooltip: 'Bookmark',
                onPressed: () => provider.toggleBookmark(umkm.id),
                icon: Icon(
                  provider.isBookmarked(umkm.id)
                      ? Icons.bookmark
                      : Icons.bookmark_border,
                ),
              ),
              IconButton(
                tooltip: 'Lihat di peta',
                onPressed: () => context.pushNamed('MapView'),
                icon: const Icon(Icons.map_outlined),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () => _showReviewBottomSheet(context, umkm.id),
            icon: const Icon(Icons.rate_review_outlined),
            label: const Text('Beri Ulasan'),
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: UmkmImage(
                  imageUrl: umkm.imageUrl,
                  localImagePath: umkm.localImagePath,
                  height: 210,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  placeholderIcon: Icons.storefront_outlined,
                ),
              ),
              const SizedBox(height: 12),
              Text(umkm.category,
                  style: Theme.of(context).textTheme.labelLarge),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.star, size: 18, color: Colors.amber),
                  const SizedBox(width: 4),
                  Text(umkm.rating.toStringAsFixed(1)),
                  const Spacer(),
                  Text(umkm.hours),
                ],
              ),
              if (umkm.priceRange.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text('Harga: ${umkm.priceRange}'),
              ],
              const SizedBox(height: 10),
              Text(umkm.description),
              const SizedBox(height: 16),
              _SectionCard(
                title: 'Tag & Kategori',
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    Chip(label: Text(umkm.category)),
                    if (umkm.isFeatured) const Chip(label: Text('Featured')),
                    ...umkm.tags.map((tag) => Chip(label: Text(tag))),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              _SectionCard(
                title: 'Informasi Bisnis',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _InfoRow(
                        icon: Icons.location_on_outlined, text: umkm.address),
                    _InfoRow(icon: Icons.place_outlined, text: umkm.location),
                    _InfoRow(
                        icon: Icons.person_outline,
                        text: 'Pemilik: ${umkm.ownerName}'),
                    _InfoRow(
                        icon: Icons.phone_outlined,
                        text: 'Kontak: ${umkm.ownerPhone}'),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              _SectionCard(
                title: 'Produk / Layanan',
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: umkm.products
                      .map((product) => Chip(label: Text(product)))
                      .toList(),
                ),
              ),
              const SizedBox(height: 12),
              _SectionCard(
                title: 'Galeri',
                child: SizedBox(
                  height: 120,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: umkm.gallery.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final item = umkm.gallery[index];
                      final isRemote = item.startsWith('http://') ||
                          item.startsWith('https://');
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: UmkmImage(
                          imageUrl: isRemote ? item : '',
                          localImagePath: isRemote ? '' : item,
                          width: 160,
                          height: 120,
                          fit: BoxFit.cover,
                          placeholderIcon: Icons.broken_image_outlined,
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 12),
              _SectionCard(
                title: 'Rating & Ulasan',
                child: reviews.isEmpty
                    ? const Text('Belum ada ulasan. Jadilah pengulas pertama!')
                    : Column(
                        children: reviews
                            .map((review) => _ReviewTile(review: review))
                            .toList(),
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            child,
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18),
          const SizedBox(width: 8),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}

class _ReviewTile extends StatelessWidget {
  const _ReviewTile({required this.review});

  final UmkmReview review;

  @override
  Widget build(BuildContext context) {
    final dateText = review.createdAt == null
        ? 'Waktu tidak diketahui'
        : timeago.format(review.createdAt!, locale: 'id');

    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(review.userName),
      subtitle: Text(review.comment),
      trailing: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.star, size: 16, color: Colors.amber),
              const SizedBox(width: 2),
              Text(review.rating.toStringAsFixed(1)),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            dateText,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
