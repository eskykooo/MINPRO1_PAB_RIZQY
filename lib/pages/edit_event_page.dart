import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/event_model.dart';

class EditEventPage extends StatefulWidget {
  final EventModel event;

  const EditEventPage({super.key, required this.event});

  @override
  State<EditEventPage> createState() => _EditEventPageState();
}

class _EditEventPageState extends State<EditEventPage> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController namaController;
  late TextEditingController tanggalController;
  late TextEditingController lokasiController;
  late TextEditingController deskripsiController;

  late String selectedKategori;

  final List<String> kategoriOptions = [
    'Umum',
    'Seminar',
    'Workshop',
    'Konser',
    'Olahraga',
    'Sosial',
  ];

  @override
  void initState() {
    super.initState();
    namaController =
        TextEditingController(text: widget.event.nama);
    tanggalController =
        TextEditingController(text: widget.event.tanggal);
    lokasiController =
        TextEditingController(text: widget.event.lokasi);
    deskripsiController =
        TextEditingController(text: widget.event.deskripsi);
    selectedKategori = widget.event.kategori;
  }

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
          "Edit Event",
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
                    _buildSectionTitle("📋 Update Informasi Event"),
                    const SizedBox(height: 16),
                    _buildTextFormField(
                      controller: namaController,
                      label: "Nama Event",
                      icon: Icons.event_rounded,
                    ),
                    const SizedBox(height: 16),
                    _buildTextFormField(
                      controller: tanggalController,
                      label: "Tanggal Event",
                      icon: Icons.calendar_today_rounded,
                      readOnly: true,
                      onTap: pilihTanggal,
                    ),
                    const SizedBox(height: 16),
                    _buildTextFormField(
                      controller: lokasiController,
                      label: "Lokasi/Tempat",
                      icon: Icons.location_on_rounded,
                    ),
                    const SizedBox(height: 16),
                    _buildTextFormField(
                      controller: deskripsiController,
                      label: "Deskripsi Event",
                      icon: Icons.description_rounded,
                      maxLines: 4,
                    ),
                    const SizedBox(height: 24),
                    _buildSectionTitle("🏷️ Kategori"),
                    const SizedBox(height: 16),
                    _buildCategorySelector(),
                    const SizedBox(height: 32),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.close_rounded),
                            label: const Text("Batal"),
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {
                              final eventUpdate = EventModel(
                                nama: namaController.text,
                                tanggal: tanggalController.text,
                                lokasi: lokasiController.text,
                                deskripsi: deskripsiController.text,
                                kategori: selectedKategori,
                              );

                              Navigator.pop(context, eventUpdate);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: const Text(
                                    "✓ Event berhasil diperbarui!",
                                  ),
                                  backgroundColor: const Color(0xFF10B981),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  behavior: SnackBarBehavior.floating,
                                  margin: const EdgeInsets.all(16),
                                ),
                              );
                            },
                            icon: const Icon(Icons.check_rounded, size: 20),
                            label: const Text("Update Event"),
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ),
                      ],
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
  }) {
    return TextFormField(
      controller: controller,
      readOnly: readOnly,
      onTap: onTap,
      maxLines: maxLines,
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
    tanggalController.dispose();
    lokasiController.dispose();
    deskripsiController.dispose();
    super.dispose();
  }
}
