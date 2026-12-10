# proyek-akhir-ml-rice

Proyek Akhir Pembelajaran Mesin, Topik 1: klasifikasi varietas beras Cammeo vs Osmancik berdasarkan fitur morfologi (UCI Rice (Cammeo and Osmancik), ID 545, DOI 10.24432/C5MW4Z, lisensi CC BY 4.0) dengan baseline mayoritas, KNN, Decision Tree, dan SVM (RBF).

## Isi

- `Topik1_Rice_Klasifikasi_Notebook_Final.ipynb`: notebook eksperimen lengkap (audit data, EDA, split stratified 80:20, Pipeline, CV + tuning di data latih, evaluasi uji, analisis kesalahan, interpretasi fitur, uji ketahanan).
- `hasil_rice/`: tabel CSV, `ringkasan.txt`, dan gambar (`figures/`) hasil eksekusi notebook.
- `Laporan_Proyek_Akhir_Topik1_Rice.pdf` / `.typ`: laporan akhir dan sumber Typst-nya.
- `assets/`: logo dan diagram alir eksperimen untuk laporan.

## Menjalankan ulang

```bash
pip install numpy pandas scikit-learn scipy matplotlib ucimlrepo jupyter
jupyter nbconvert --to notebook --execute --inplace Topik1_Rice_Klasifikasi_Notebook_Final.ipynb
```

Dataset diunduh otomatis dari UCI melalui `ucimlrepo`. Seed: `42`. Versi yang dipakai: Python 3.14.4, NumPy 2.3.5, pandas 2.3.3, scikit-learn 1.8.0, SciPy 1.16.3, Matplotlib 3.10.7, ucimlrepo 0.0.7.

Kompilasi laporan: `typst compile Laporan_Proyek_Akhir_Topik1_Rice.typ`.
