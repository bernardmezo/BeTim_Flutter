import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;
import 'package:provider/provider.dart';

import '../providers/app_provider.dart';

class UMKMRegistrationWidget extends StatefulWidget {
  const UMKMRegistrationWidget({super.key});

  static String routeName = 'UMKMRegistration';
  static String routePath = '/uMKMRegistration';

  @override
  State<UMKMRegistrationWidget> createState() => _UMKMRegistrationWidgetState();
}

class _UMKMRegistrationWidgetState extends State<UMKMRegistrationWidget> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _categoryController = TextEditingController();
  final _addressController = TextEditingController();
  final _locationController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _hoursController = TextEditingController();
  final _imageUrlController = TextEditingController();
  final _latitudeController = TextEditingController();
  final _longitudeController = TextEditingController();
  final _ownerNameController = TextEditingController();
  final _ownerPhoneController = TextEditingController();
  final _productsController = TextEditingController();
  final _galleryController = TextEditingController();

  bool _submitting = false;
  final ImagePicker _imagePicker = ImagePicker();
  XFile? _pickedImage;

  @override
  void initState() {
    super.initState();
    _categoryController.text = 'Makanan';
    _hoursController.text = '08:00 - 21:00';
    _latitudeController.text = '-6.3705';
    _longitudeController.text = '106.8270';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _categoryController.dispose();
    _addressController.dispose();
    _locationController.dispose();
    _descriptionController.dispose();
    _hoursController.dispose();
    _imageUrlController.dispose();
    _latitudeController.dispose();
    _longitudeController.dispose();
    _ownerNameController.dispose();
    _ownerPhoneController.dispose();
    _productsController.dispose();
    _galleryController.dispose();
    super.dispose();
  }

  List<String> _splitLines(String text) {
    return text
        .split(RegExp(r'[\n,]'))
        .map((item) => item.trim())
        .where((item) => item.isNotEmpty)
        .toList();
  }

  Future<void> _pickLocalImage() async {
    final selected = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
      maxWidth: 1800,
    );
    if (selected == null) {
      return;
    }

    setState(() {
      _pickedImage = selected;
    });
  }

  Future<void> _submit() async {
    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid || _submitting) {
      return;
    }

    setState(() => _submitting = true);
    try {
      final latitude = double.parse(_latitudeController.text.trim());
      final longitude = double.parse(_longitudeController.text.trim());

      await context.read<AppProvider>().registerUMKM(
            name: _nameController.text.trim(),
            category: _categoryController.text.trim(),
            address: _addressController.text.trim(),
            location: _locationController.text.trim(),
            description: _descriptionController.text.trim(),
            hours: _hoursController.text.trim(),
        priceRange: '',
            imageUrl: _pickedImage == null
                ? _imageUrlController.text.trim()
                : '',
            localImagePath: _pickedImage?.path ?? '',
            imageFileName: _pickedImage == null
                ? path.basename(Uri.tryParse(_imageUrlController.text.trim())?.path ?? 'remote_image')
                : path.basename(_pickedImage!.path),
            imageSource: _pickedImage == null ? 'remote' : 'local',
            latitude: latitude,
            longitude: longitude,
            ownerName: _ownerNameController.text.trim(),
            ownerPhone: _ownerPhoneController.text.trim(),
            products: _splitLines(_productsController.text),
            tags: _splitLines(_categoryController.text),
            gallery: [
              if (_pickedImage != null) _pickedImage!.path,
              ..._splitLines(_galleryController.text),
            ],
          );

      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('UMKM berhasil didaftarkan.')),
      );
      Navigator.of(context).pop();
    } finally {
      if (mounted) {
        setState(() => _submitting = false);
      }
    }
  }

  String? _required(String? value) {
    if ((value ?? '').trim().isEmpty) {
      return 'Field wajib diisi';
    }
    return null;
  }

  String? _validateImageSource(String? value) {
    if (_pickedImage != null) {
      return null;
    }
    if ((value ?? '').trim().isEmpty) {
      return 'Isi URL gambar atau pilih gambar lokal';
    }
    return null;
  }

  String? _validDouble(String? value) {
    final text = (value ?? '').trim();
    if (text.isEmpty) {
      return 'Field wajib diisi';
    }
    if (double.tryParse(text) == null) {
      return 'Harus berupa angka';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registrasi UMKM')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _LabeledField(
              label: 'Nama UMKM',
              child: TextFormField(
                controller: _nameController,
                validator: _required,
                decoration: const InputDecoration(border: OutlineInputBorder()),
              ),
            ),
            _LabeledField(
              label: 'Kategori',
              child: TextFormField(
                controller: _categoryController,
                validator: _required,
                decoration: const InputDecoration(border: OutlineInputBorder()),
              ),
            ),
            _LabeledField(
              label: 'Alamat',
              child: TextFormField(
                controller: _addressController,
                validator: _required,
                decoration: const InputDecoration(border: OutlineInputBorder()),
              ),
            ),
            _LabeledField(
              label: 'Lokasi (kecamatan/area)',
              child: TextFormField(
                controller: _locationController,
                validator: _required,
                decoration: const InputDecoration(border: OutlineInputBorder()),
              ),
            ),
            _LabeledField(
              label: 'Deskripsi',
              child: TextFormField(
                controller: _descriptionController,
                validator: _required,
                maxLines: 3,
                decoration: const InputDecoration(border: OutlineInputBorder()),
              ),
            ),
            _LabeledField(
              label: 'Jam Operasional',
              child: TextFormField(
                controller: _hoursController,
                validator: _required,
                decoration: const InputDecoration(border: OutlineInputBorder()),
              ),
            ),
            _LabeledField(
              label: 'Gambar Utama (URL atau pilih dari galeri)',
              child: TextFormField(
                controller: _imageUrlController,
                validator: _validateImageSource,
                decoration: const InputDecoration(border: OutlineInputBorder()),
              ),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: OutlinedButton.icon(
                onPressed: _pickLocalImage,
                icon: const Icon(Icons.photo_library_outlined),
                label: const Text('Pilih Gambar Lokal'),
              ),
            ),
            if (_pickedImage != null)
              Padding(
                padding: const EdgeInsets.only(top: 8, bottom: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('File terpilih: ${path.basename(_pickedImage!.path)}'),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.file(
                        File(_pickedImage!.path),
                        height: 140,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ),
            Row(
              children: [
                Expanded(
                  child: _LabeledField(
                    label: 'Latitude',
                    child: TextFormField(
                      controller: _latitudeController,
                      validator: _validDouble,
                      decoration: const InputDecoration(border: OutlineInputBorder()),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _LabeledField(
                    label: 'Longitude',
                    child: TextFormField(
                      controller: _longitudeController,
                      validator: _validDouble,
                      decoration: const InputDecoration(border: OutlineInputBorder()),
                    ),
                  ),
                ),
              ],
            ),
            _LabeledField(
              label: 'Nama Pemilik',
              child: TextFormField(
                controller: _ownerNameController,
                validator: _required,
                decoration: const InputDecoration(border: OutlineInputBorder()),
              ),
            ),
            _LabeledField(
              label: 'No. Telepon',
              child: TextFormField(
                controller: _ownerPhoneController,
                validator: _required,
                decoration: const InputDecoration(border: OutlineInputBorder()),
              ),
            ),
            _LabeledField(
              label: 'Produk/Layanan (pisahkan dengan koma atau baris baru)',
              child: TextFormField(
                controller: _productsController,
                validator: _required,
                maxLines: 3,
                decoration: const InputDecoration(border: OutlineInputBorder()),
              ),
            ),
            _LabeledField(
              label: 'Galeri URL (pisahkan dengan koma atau baris baru)',
              child: TextFormField(
                controller: _galleryController,
                validator: _required,
                maxLines: 3,
                decoration: const InputDecoration(border: OutlineInputBorder()),
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: _submitting ? null : _submit,
              icon: _submitting
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.app_registration),
              label: Text(_submitting ? 'Menyimpan...' : 'Daftarkan UMKM'),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _LabeledField extends StatelessWidget {
  const _LabeledField({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label),
          const SizedBox(height: 6),
          child,
        ],
      ),
    );
  }
}
