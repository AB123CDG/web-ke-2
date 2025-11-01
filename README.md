# Absen Digital — Cara Mendapatkan Link HTTPS

Panduan singkat untuk membuat URL HTTPS yang dapat diakses publik untuk situs statis pada folder proyek ini.

Opsi yang tersedia
- Ngrok — cepat dan sementara (bagus untuk demo lokal). Memberi URL https://... yang dapat diakses dari internet.
- GitHub Pages — hosting gratis permanen untuk situs statis (HTTPS otomatis).
- Netlify — hosting statis gratis dengan deploy cepat dan HTTPS.

Pilihan 1 — Ngrok (cepat, sementara)
1. Daftar dan download ngrok dari https://ngrok.com.
2. Pasang ngrok dan pastikan perintah `ngrok` tersedia di PATH atau letakkan `ngrok.exe` di folder proyek.
3. Jalankan server lokal. Contoh (PowerShell):

```powershell
cd "c:\Users\kusna\OneDrive\Documents\coding rpl\WEB KE 2"
python -m http.server 8000
```

4. Di PowerShell baru jalankan:

```powershell
ngrok http 8000
```

5. ngrok akan menampilkan URL HTTPS seperti `https://abcd-1234.ngrok.io` — itulah link yang dapat Anda bagikan.

Catatan: Link ngrok bersifat sementara (kecuali Anda memakai domain reserved / akun berbayar).

Pilihan 2 — GitHub Pages (lebih permanen)
1. Buat repository di GitHub (misal `absen-digital`).
2. Di folder proyek, inisialisasi git, commit, dan push ke GitHub (gantilah URL remote dengan repo Anda):

```powershell
cd "c:\Users\kusna\OneDrive\Documents\coding rpl\WEB KE 2"
git init
git add .
git commit -m "Initial commit: absen digital site"
# Setelah membuat repo di GitHub, tambahkan remote origin dan push
git remote add origin https://github.com/USERNAME/REPO.git
git branch -M main
git push -u origin main
```

3. Di GitHub > Settings > Pages, pilih branch `main` dan folder `/ (root)` sebagai source.
4. GitHub Pages akan memberi URL `https://USERNAME.github.io/REPO/` (HTTPS otomatis) dalam beberapa menit.

Pilihan 3 — Netlify (deploy cepat)
1. Daftar di https://app.netlify.com.
2. Pilih "New site from Git" untuk menyambungkan repo GitHub, atau gunakan drag & drop pada dashboard untuk upload folder.
3. Setelah deploy, Netlify memberikan URL HTTPS yang bisa disesuaikan.

Catatan teknis dan batasan
- Semua solusi gratis punya batasan: ngrok sementara, GitHub Pages hanya untuk konten statis (tanpa server-side), Netlify memungkinkan fungsi serverless jika diperlukan.
- Implementasi saat ini menyimpan data di localStorage klien. Untuk menyimpan data yang dapat diakses antar-device permanen, butuh backend (mis. Firebase, server + database).

Skrip PowerShell otomatis (sudah disertakan)
- File `serve-and-ngrok.ps1` sudah ditambahkan ke folder proyek. Skrip ini akan:
  - Menjalankan `python -m http.server 8000` di folder proyek.
  - Menjalankan `ngrok http 8000`.
  - Mencari URL publik ngrok melalui API lokal `http://127.0.0.1:4040/api/tunnels` dan otomatis membuka browser ke `<public_url>/absen_link.html`.
  - Menunggu Anda menekan Enter untuk menghentikan server dan ngrok.

Cara cepat menjalankan skrip (PowerShell)

```powershell
cd "c:\Users\kusna\OneDrive\Documents\coding rpl\WEB KE 2"
.\serve-and-ngrok.ps1
```

Pastikan `python` dan `ngrok` tersedia di PATH sebelum menjalankan skrip. Jika public URL tidak terdeteksi otomatis, buka http://127.0.0.1:4040 untuk melihat tunnels ngrok.

Jika Anda ingin saya bantu lebih lanjut (menyiapkan GitHub repo, deploy Netlify, atau menyimpan data ke backend seperti Firebase), beri tahu pilihan Anda dan saya akan siapkan langkah selanjutnya.
Absen Digital — Cara Mendapatkan Link HTTPS

File ini berisi panduan cepat untuk membuat link HTTPS untuk situs statis yang ada di folder ini.

Opsi yang disediakan:
- Ngrok — cepat dan sementara (bagus untuk demo lokal). Memberi URL https://... yang dapat diakses dari internet.
- GitHub Pages — hosting gratis permanen untuk situs statis (HTTPS otomatis) jika Anda punya akun GitHub.
- Netlify — hosting statis gratis dengan deploy cepat dan HTTPS.

Pilihan 1 — Ngrok (cepat, sementara)
1. Daftar dan download ngrok dari https://ngrok.com.
2. Pasang ngrok dan pastikan perintah `ngrok` tersedia di PATH atau letakkan file ngrok di folder proyek.
3. Jalankan server lokal (contoh dengan Python):

````powershell
cd "c:\Users\kusna\OneDrive\Documents\coding rpl\WEB KE 2"
python -m http.server 8000
````

4. Di PowerShell baru jalankan:

````powershell
ngrok http 8000
````

5. ngrok akan menampilkan URL HTTPS seperti https://abcd-1234.ngrok.io — itulah link yang dapat Anda bagikan.

Catatan: Link ngrok bersifat sementara (setiap kali Anda menjalankan ngrok, URL baru dibuat kecuali Anda menggunakan reserved domain/premium).

Pilihan 2 — GitHub Pages (lebih permanen)
1. Buat repository di GitHub, misal nama `absen-digital`.
2. Di folder proyek, inisialisasi git, commit, dan push ke GitHub:

````powershell
cd "c:\Users\kusna\OneDrive\Documents\coding rpl\WEB KE 2"
git init
git add .
git commit -m "Initial commit: absen digital site"
# Setelah membuat repo di GitHub, tambahkan remote origin dan push
git remote add origin https://github.com/USERNAME/REPO.git
git branch -M main
git push -u origin main
````

3. Di GitHub > Settings > Pages, pilih branch `main` dan folder `/ (root)` sebagai source. Simpan.
4. Beberapa menit kemudian, GitHub Pages akan memberi URL `https://USERNAME.github.io/REPO/` (HTTPS otomatis).

Pilihan 3 — Netlify (deploy cepat)
1. Daftar di https://app.netlify.com.
2. Pilih "New site from Git" untuk menyambungkan repo GitHub, atau gunakan drag & drop pada dashboard untuk upload folder.
3. Setelah deploy, Netlify memberikan URL HTTPS custom.

Catatan teknis dan batasan
- Semua solusi gratis punya batasan: ngrok sementara, GitHub Pages hanya untuk konten statis (tanpa server-side), Netlify mendukung fungsi serverless untuk kebutuhan khusus.
- Pada implementasi saat ini, data disimpan di localStorage pada browser klien. Untuk mendapatkan data yang dapat diakses antar-device secara permanen, Anda perlu backend (mis. Firebase, server + database) atau memindahkan penyimpanan ke layanan cloud.

Jika Anda mau, saya bisa:
- Menyiapkan repository GitHub (instruksi lebih lanjut dan bantuan push); atau
- Menyediakan langkah deploy Netlify; atau
- Menambahkan skrip PowerShell untuk menjalankan server lokal dan ngrok (saya tambahkan file `serve-and-ngrok.ps1`).

Pilih opsi yang Anda inginkan, lalu saya bantu lanjutkan.
