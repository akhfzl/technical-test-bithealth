📘 Tugas Pemrograman – 3 Studi Kasus

Repositori ini berisi tiga studi kasus terpisah, masing-masing berada dalam folder berbeda.
Setiap folder dapat dijalankan secara independen sesuai kebutuhan.

🚀 Instalasi Dependensi

Sebelum menjalankan project, install seluruh dependensi:

pip install -r requirements.txt

📂 Soal Nomor 1 – Basic Data Processing (Folder: NumberOne/)
📝 Langkah Menjalankan

Buka notebook pada folder NumberOne

Jalankan seluruh cell dari atas ke bawah

Output akan tampil otomatis di bagian akhir notebook

Studi kasus ini mencakup:

Pembuatan CSV

Data wrangling

Tokenisasi gejala

Filtering pasien dengan kondisi tertentu

📂 Soal Nomor 2 – SQL Query & Data Modeling (Folder: NumberTwo/)
🗄️ Langkah Menjalankan

Buat database (MySQL / PostgreSQL / SQLite — bebas)

Buat tabel sesuai struktur yang diberikan

Insert data sampling pasien, kunjungan, dan gejala

Jalankan query final untuk mendapatkan hasil

Studi kasus ini mencakup:

Relasi database (patients, visits, symptoms)

Insert data

Query filtering + ordering

📂 Soal Nomor 3 – FastAPI + LLM Recommendation (Folder: NumberThree/)
🤖 Fitur

Membangun API sederhana untuk merekomendasikan departemen rumah sakit berdasarkan input pasien menggunakan:

FastAPI

Google API AI Studio (Gemini)

🧪 Contoh Input
{
"gender": "female",
"age": 62,
"symptoms": ["pusing", "mual", "sulit berjalan"]
}

🛠️ Cara Menjalankan

Pastikan Anda sudah memiliki API Key Google AI Studio

Export API key ke environment variable:

setx GOOGLE_API_KEY "YOUR_KEY"

Jalankan server:

uvicorn NumberThree.src.app.main:app --reload
