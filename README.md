# Pengaruh Model *Project-Based Learning* Berbasis *Flipped Classroom* terhadap Kualitas Hasil Proyek, Keterlibatan Belajar Daring, dan Regulasi Diri Mahasiswa

[![License: MIT](https://img.shields.io/badge/Code%20License-MIT-blue.svg)](LICENSE)
[![Data License: CC BY 4.0](https://img.shields.io/badge/Data%20License-CC%20BY%204.0-lightgrey.svg)](https://creativecommons.org/licenses/by/4.0/)

Repositori ini memuat dataset teranonimkan, dokumen protokol penelitian, serta skrip analisis statistik reproduksibel untuk studi kuasi-eksperimen mengenai integrasi *Flipped Classroom* ke dalam *Project-Based Learning* (PjBL) di perguruan tinggi.

---

## Pernyataan Ketersediaan Data (*Data Availability Statement*)

> **Data Availability Statement:**
> *The anonymized datasets, analytical rubric scoring records, Learning Management System (LMS) engagement logs, self-regulated learning survey responses, and reproducible Python analysis scripts supporting the findings of this study are openly available in this GitHub repository (`pjbl-flipped-classroom-quasi-exp`). All participant identifiers have been pseudonymized using HMAC-SHA256 cryptographic hashing in accordance with ethical approval from the Institutional Research and Community Service Board (LPPM), Universitas Katolik Indonesia Santu Paulus Ruteng.*

---

## Struktur Repositori

```text
pjbl-flipped-classroom-quasi-exp/
├── data/
│   ├── data_nilai_proyek_uts_uas.csv      # Skor proyek (penilai 1 & 2), komponen rubrik (1–5), UTS, UAS (N = 120; valid n = 118)
│   ├── data_lms_edlink_eksperimen.csv     # Log aktivitas LMS Edlink per sesi (sesi 1–12) kelas eksperimen (N = 60; valid n = 59)
│   └── data_survei_regulasi_diri.csv      # Respons kuesioner SRL Zimmerman 15 item (pra vs pasca perlakuan)
├── docs/
│   ├── rancangan_kuasi_eksperimen.md      # Rancangan eksperimen, variabel, dan rencana analisis awal
│   └── protokol_pengumpulan_data.md       # Prosedur standar pengumpulan dan validasi data lapangan
├── scripts/
│   └── analisis_kuasi_eksperimen.py       # Skrip utama reproduksi uji Mann-Whitney, ANCOVA, ICC, Wilcoxon, & korelasi
├── results/                               # Direktori keluaran hasil analisis
├── requirements.txt                       # Daftar dependensi pustaka Python
├── LICENSE                                # Lisensi MIT (kode) & CC-BY 4.0 (data)
└── README.md                              # Dokumentasi utama & pernyataan ketersediaan data
```

---

## Kamus Data (*Codebook*)

### 1. `data/data_nilai_proyek_uts_uas.csv`
* `pid`: Pseudonim unik mahasiswa berbasis *hash* kriptografi HMAC-SHA256.
* `kelas`: Kode kelas paralel (`A` dan `B` = eksperimen; `C` dan `D` = kontrol).
* `kelompok`: Kelompok perlakuan (`eksperimen` = PjBL + Flipped Classroom LMS Edlink; `kontrol` = PjBL konvensional tatap muka).
* `nilai_proyek_rubrik_komponen_1_5`: Skor 5 komponen rubrik (skala 1–5) dipisahkan titik koma (`K1;K2;K3;K4;K5`).
* `nilai_tugas_proyek_0_100`: Skor komposit kualitas proyek terverifikasi (skala 0–100) dengan rumus: $(0,20 K_1 + 0,25 K_2 + 0,25 K_3 + 0,15 K_4 + 0,15 K_5) 	imes 20$.
* `nilai_penilai_2_0_100`: Skor evaluasi independen dari penilai kedua (*blinded rater*) untuk perhitungan keandalan antar-penilai ($	ext{ICC}(2,1) = 0,912$; $\kappa_w = 0,887$).
* `nilai_uts` & `nilai_uas`: Skor Ujian Tengah Semester (pekan ke-8) dan Ujian Akhir Semester (skala 0–100).
* `status_nilai_valid`: Status kelengkapan data (`valid` untuk $n = 118$; `tidak_dikumpulkan` untuk 2 subjek yang tidak menyelesaikan tugas akhir karena alasan kesehatan/mengundurkan diri).

### 2. `data/data_lms_edlink_eksperimen.csv`
* `pid`, `kelas`: Identitas teranonimkan mahasiswa kelompok eksperimen.
* `sesi`: Urutan pertemuan perkuliahan (`1` hingga `12`).
* `ada_tugas`: Indikator keberadaan tagihan tugas pada sesi tersebut (`1` = ada tugas pada sesi 1–8 dan 11–12; `0` = sesi non-tugas pada sesi 9–10).
* `tindakan_materi`, `tindakan_tugas`, `tindakan_video`, `total_tindakan`: Frekuensi log interaksi mahasiswa per kategori aktivitas di LMS Edlink.

### 3. `data/data_survei_regulasi_diri.csv`
* `pid`, `kelas`, `kelompok`: Identitas dan kelompok perlakuan mahasiswa.
* `waktu`: Waktu pengambilan survei (`pra` = minggu ke-1; `pasca` = akhir semester).
* `P1`–`P5`: Subskala Perencanaan (*Forethought*, skala Likert 1–5).
* `F1`–`F5`: Subskala Pelaksanaan (*Performance*, skala Likert 1–5).
* `R1`–`R5`: Subskala Refleksi Diri (*Self-Reflection*, skala Likert 1–5; butir `R5` merupakan item negatif yang dibalik skornya `6 - R5` saat analisis).

---

## Cara Menjalankan Reproduksi Analisis

1. Kloning repositori ini dan pasang dependensi Python:
   ```bash
   git clone https://github.com/<username-github-anda>/pjbl-flipped-classroom-quasi-exp.git
   cd pjbl-flipped-classroom-quasi-exp
   pip install -r requirements.txt
   ```
2. Jalankan skrip analisis utama:
   ```bash
   python scripts/analisis_kuasi_eksperimen.py
   ```

---

## Sitasi

Jika Anda menggunakan dataset atau kode dalam repositori ini, silakan sitasi sebagai berikut:

> Kurniawan, Y. (2026). *Dataset dan Skrip Analisis Kuasi-Eksperimen: Pengaruh Model Project-Based Learning Berbasis Flipped Classroom terhadap Kualitas Hasil Proyek, Keterlibatan Belajar Daring, dan Regulasi Diri Mahasiswa* [Data set & software]. GitHub. https://github.com/<username-github-anda>/pjbl-flipped-classroom-quasi-exp
