# Aplikasi Manajemen Event Organizer Kampus - RIZQY/2409116039/A'2024

## Deskripsi Aplikasi

Event Organizer Kampus adalah aplikasi mobile yang dibangun menggunakan Flutter untuk memudahkan mahasiswa dan pengelola kampus dalam mengelola dan mengorganisir acara kampus. Aplikasi ini menyediakan antarmuka yang intuitif dan menarik untuk membuat, mengedit, melihat, dan menghapus event dengan fitur kategorisasi yang komprehensif.

Aplikasi ini dirancang dengan fokus pada kemudahan penggunaan dan desain UI yang modern dengan menggunakan:

### Nilai Tambah
1. Update
2. Multi-page

## Fitur Aplikasi

### 1. **Menambah Event Baru**
   - Pengguna dapat membuat event baru dengan mengisi informasi:
     - Nama Event
     - Tanggal Event (dengan date picker)
     - Lokasi/Tempat
     - Deskripsi Event
     - Kategori Event (Umum, Seminar, Workshop, Konser, Olahraga, Sosial)
   - Validasi form untuk memastikan semua field terisi dengan benar

### 2. **Melihat Daftar Event**
   - Menampilkan semua event dalam bentuk kartu yang menarik
   - Untuk setiap event ditampilkan:
     - Nama event
     - Tanggal event
     - Lokasi event
     - Preview deskripsi
     - Badge kategori dengan warna dan icon unik
   - Empty state yang informatif jika belum ada event

### 3. **Mengedit Event**
   - Pengguna dapat mengubah informasi event yang sudah dibuat
   - Mengubah kategori event
   - Update semua detail event (nama, tanggal, lokasi, deskripsi)

### 4. **Menghapus Event**
   - Menghapus event dengan konfirmasi dialog
   - Snackbar feedback setelah event dihapus
   - Data event langsung hilang dari daftar

### 5. **Kategorisasi Event**
   - **Umum** - Acara umum (ikon: event)
   - **Seminar** - Kegiatan seminar dan diskusi (ikon: school)
   - **Workshop** - Workshop dan training (ikon: build)
   - **Konser** - Pertunjukan musik/konser (ikon: music_note)
   - **Olahraga** - Acara olahraga (ikon: sports_soccer)
   - **Sosial** - Kegiatan sosial (ikon: people)

### 6. **Antarmuka Modern**
   - Gradient header dengan warna purple dan magenta
   - Material Design 3
   - Responsive design untuk berbagai ukuran layar
   - Animasi floating action button
   - Color-coded categories untuk identifikasi visual yang lebih baik

## Widget yang Digunakan

### Layout Widgets
- **Scaffold**
- **CustomScrollView**
- **SliverPadding**
- **SliverToBoxAdapter**
- **SliverList**
- **SliverFillRemaining**
- **Column**
- **Row**
- **Expanded**
- **Stack**
- **Positioned**

### Navigasi & Action
- **FloatingActionButton.extended**
- **ScaleTransition**
- **Navigator**
- **MaterialPageRoute**

### Input dan Form
- **TextFormField**
- **Form**
- **DatePicker**

### UI Components - Display
- **AppBar**
- **Icon** 
- **Text** 
- **Container** 
- **Card**
- **Chip**
- **GestureDetector**
- **InkWell**
- **Material** 

### Dekoratif
- **LinearGradient** 
- **BoxDecoration** 
- **BorderRadius** 
- **Border** 
- **BoxShadow** 

### Dialog & Feedback
- **AlertDialog** 
- **TextButton** 
- **ScaffoldMessenger**
- **SnackBar** 

### State Management
- **StatefulWidget**
- **StatelessWidget**
- **setState**
- **TickerProviderStateMixin**

### Animation
- **AnimationController**
- **CurvedAnimation**
- **Tween**

## Dokumentasi Penggunaan Aplikasi

### Halaman Utama
<img width="621" height="965" alt="image" src="https://github.com/user-attachments/assets/141bde60-f61a-442c-bba6-9b0cc6f98a65" />

### Menu Tambah Event
<img width="619" height="967" alt="image" src="https://github.com/user-attachments/assets/d9cdb82c-ca05-42ed-8d6d-7b72d8c6bd8c" />

<img width="622" height="967" alt="image" src="https://github.com/user-attachments/assets/b9c64d45-24fa-47a3-b6b2-a6461eba46d0" />

### Menu Update Event
<img width="621" height="967" alt="image" src="https://github.com/user-attachments/assets/5efd8693-be5b-4b92-a0df-b49001ac33bd" />

<img width="619" height="965" alt="image" src="https://github.com/user-attachments/assets/141799eb-8d97-4836-876c-349de8c134bc" />

### Hapus Event
<img width="618" height="958" alt="image" src="https://github.com/user-attachments/assets/d9b202c3-9c9c-41ae-801c-2ddd179ba568" />

<img width="621" height="966" alt="image" src="https://github.com/user-attachments/assets/e8e81fbb-7e50-4357-93ee-879188ce3a60" />










