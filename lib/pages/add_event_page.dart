import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/event_model.dart';

class AddEventPage extends StatefulWidget {
  const AddEventPage({super.key});

  @override
  State<AddEventPage> createState() => _AddEventPageState();
}

class _AddEventPageState extends State<AddEventPage> {
  final _formKey = GlobalKey<FormState>();

  final namaController = TextEditingController();
  final lokasiController = TextEditingController();
  final deskripsiController = TextEditingController();
  final tanggalController = TextEditingController();

  String selectedKategori = 'Umum';

  final List<String> kategoriOptions = [
    'Umum',
    'Seminar',
    'Workshop',
    'Konser',
    'Olahraga',
    'Sosial',
  ];

  Future<void> pilihTanggal() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );

    if (pickedDate != null) {
      setState(() {
        tanggalController.text =
            DateFormat('dd MMMM yyyy').format(pickedDate);
      });
    }
  }

  Color _getCategoryColor(String kategori) {
    switch (kategori.toLowerCase()) {
      case 'seminar':
        return const Color(0xFFEC4899);
      case 'workshop':
        return const Color(0xFF3B82F6);
      case 'konser':
        return const Color(0xFFD946EF);
      case 'olahraga':
        return const Color(0xFFEAB308);
      case 'sosial':
        return const Color(0xFF10B981);
      default:
        return const Color(0xFF7C3AED);
    }
  }

  IconData _getCategoryIcon(String kategori) {
    switch (kategori.toLowerCase()) {
      case 'seminar':
        return Icons.school;
      case 'workshop':
        return Icons.build;
      case 'konser':
        return Icons.music_note;
      case 'olahraga':
        return Icons.sports_soccer;
      case 'sosial':
        return Icons.people;
      default:
        return Icons.event;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Tambah Event",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: const Color(0xFF7C3AED),
        foregroundColor: Colors.white,
      ),
      body: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.all(20),
            sliver: SliverToBoxAdapter(
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSectionTitle("📋 Informasi Event"),
                    const SizedBox(height: 16),
                    _buildTextFormField(
                      controller: namaController,
                      label: "Nama Event",
                      icon: Icons.event_rounded,
                      validator: (value) => value!.isEmpty
                          ? "Nama event tidak boleh kosong"
                          : null,
                    ),
                    const SizedBox(height: 16),
                    _buildTextFormField(
                      controller: tanggalController,
                      label: "Tanggal Event",
                      icon: Icons.calendar_today_rounded,
                      readOnly: true,
                      onTap: pilihTanggal,
                      validator: (value) => value!.isEmpty
                          ? "Pilih tanggal event"
                          : null,
                    ),
                    const SizedBox(height: 16),
                    _buildTextFormField(
                      controller: lokasiController,
                      label: "Lokasi/Tempat",
                      icon: Icons.location_on_rounded,
                      validator: (value) =>
                          value!.isEmpty ? "Lokasi tidak boleh kosong" : null,
                    ),
                    const SizedBox(height: 16),
                    _buildTextFormField(
                      controller: deskripsiController,
                      label: "Deskripsi Event",
                      icon: Icons.description_rounded,
                      maxLines: 4,
                      validator: (value) => value!.isEmpty
                          ? "Deskripsi tidak boleh kosong"
                          : null,
                    ),
                    const SizedBox(height: 24),
                    _buildSectionTitle("🏷️ Kategori"),
                    const SizedBox(height: 16),
                    _buildCategorySelector(),
                    const SizedBox(height: 32),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            final eventBaru = EventModel(
                              nama: namaController.text,
                              tanggal: tanggalController.text,
                              lokasi: lokasiController.text,
                              deskripsi: deskripsiController.text,
                              kategori: selectedKategori,
                            );

                            Navigator.pop(context, eventBaru);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: const Text(
                                  "✓ Event berhasil ditambahkan!",
                                ),
                                backgroundColor: const Color(0xFF10B981),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                behavior: SnackBarBehavior.floating,
                                margin: const EdgeInsets.all(16),
                              ),
                            );
                          }
                        },
                        icon: const Icon(Icons.check_rounded, size: 20),
                        label: const Text(
                          "Simpan Event",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Color(0xFF1F2937),
        letterSpacing: -0.3,
      ),
    );
  }

  Widget _buildTextFormField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    int maxLines = 1,
    bool readOnly = false,
    VoidCallback? onTap,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      readOnly: readOnly,
      onTap: onTap,
      maxLines: maxLines,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(
          icon,
          color: const Color(0xFF7C3AED),
        ),
        filled: true,
        fillColor: const Color(0xFFFAFAFA),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: Color(0xFFE5E7EB),
            width: 1.5,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: Color(0xFFE5E7EB),
            width: 1.5,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: Color(0xFF7C3AED),
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: Color(0xFFEF4444),
            width: 2,
          ),
        ),
        labelStyle: const TextStyle(
          color: Color(0xFF6B7280),
          fontWeight: FontWeight.w500,
        ),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 16,
        ),
      ),
    );
  }

  Widget _buildCategorySelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Pilih Kategori",
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF6B7280),
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: kategoriOptions.map((kategori) {
            final isSelected = selectedKategori == kategori;
            final color = _getCategoryColor(kategori);
            final icon = _getCategoryIcon(kategori);

            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedKategori = kategori;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? color : color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: color,
                    width: isSelected ? 2 : 1.5,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      icon,
                      size: 16,
                      color: isSelected ? Colors.white : color,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      kategori,
                      style: TextStyle(
                        color: isSelected ? Colors.white : color,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }



  @override
  void dispose() {
    namaController.dispose();
    lokasiController.dispose();
    deskripsiController.dispose();
    tanggalController.dispose();
    super.dispose();
  }
}
