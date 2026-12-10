#set document(
  title: "Klasifikasi Varietas Beras Cammeo dan Osmancik Berdasarkan Fitur Morfologi Menggunakan KNN, Decision Tree, dan SVM",
  author: "Sarah Aliyah, Muhammad Ridho Dwi Kuncoro, Nayla Shifa Aurelia, Ahmad Sauqhi Badrani, Muhammad Reza Ramadhan",
)

#set page(
  paper: "a4",
  margin: (top: 2.2cm, bottom: 2.1cm, left: 2.5cm, right: 2.2cm),
)

#set text(
  font: "Times New Roman",
  size: 12pt,
  lang: "id",
)

#set par(
  justify: true,
  leading: 0.48em,
  spacing: 0.65em,
)

#show raw: set text(font: ("Consolas", "Liberation Mono"), size: 0.85em)

#show heading.where(level: 1): it => {
  set text(size: 12pt, weight: "bold")
  v(0.75em, weak: true)
  block(sticky: true, width: 100%, align(center)[#it])
  v(0.45em, weak: true)
}

#show heading.where(level: 2): it => {
  set text(size: 12pt, weight: "bold")
  v(0.65em, weak: true)
  block(sticky: true, width: 100%, align(left)[#it])
  v(0.32em, weak: true)
}

#show figure.where(kind: table): set figure.caption(position: top)
#show figure.caption: it => {
  set text(size: 10pt)
  it
}

#let booktab(columns: auto, align: auto, inset: (x: 4pt, y: 3.5pt), size: 9pt, ..args) = {
  set text(size: size)
  set par(justify: false)
  table(
    columns: columns,
    align: align,
    stroke: (_, y) => (
      top: if y == 0 { 0.9pt + black } else if y == 1 { 0.5pt + black } else { none },
      bottom: 0.9pt + black,
    ),
    inset: inset,
    ..args
  )
}

#let cit(n) = text(weight: "regular")[#super[#text(size: 8.5pt)[[#n]]]]

// ============================================================================
// HALAMAN SAMPUL (TANPA NOMOR HALAMAN, MENGIKUTI FORMAT SAMPUL IPB)
// ============================================================================
#page(margin: (top: 2.4cm, bottom: 2.2cm, left: 2.5cm, right: 2.5cm), header: none, footer: none)[
  #set par(justify: false)
  #align(center)[
    #text(size: 13pt, weight: "bold")[LAPORAN PROYEK AKHIR]

    #v(0.55em)
    #text(size: 12.5pt, weight: "bold")[MATA KULIAH PEMBELAJARAN MESIN]

    #v(0.75em)
    #text(size: 12pt, weight: "bold")[
      “KLASIFIKASI VARIETAS BERAS CAMMEO DAN OSMANCIK BERDASARKAN FITUR MORFOLOGI MENGGUNAKAN KNN, DECISION TREE, DAN SVM”
    ]

    #v(0.8em)
    #text(size: 11pt)[Diajukan untuk memenuhi tugas proyek akhir MK. Pembelajaran Mesin (KEB354) - Topik 1]

    #v(1.15em)
    #text(size: 12pt, weight: "bold")[Disusun oleh:]

    #v(0.7em)
    #block(width: 11.4cm)[
      #set text(size: 11.5pt)
      #grid(
        columns: (1fr, auto),
        row-gutter: 0.5em,
        align: (left, right),
        [Sarah Aliyah], [M0405241016],
        [Muhammad Ridho Dwi Kuncoro], [M0405241030],
        [Nayla Shifa Aurelia], [M0405241060],
        [Ahmad Sauqhi Badrani], [M0405241068],
        [Muhammad Reza Ramadhan], [M0405241074],
      )
    ]

    #v(1.3em)
    #image("assets/logo_ipb.png", width: 5.4cm)

    #v(1.4em)
    #text(size: 12pt, weight: "bold")[
      PROGRAM STUDI SARJANA KECERDASAN BUATAN

      #v(0.32em)
      SEKOLAH SAINS DATA, MATEMATIKA DAN INFORMATIKA

      #v(0.32em)
      IPB UNIVERSITY

      #v(0.32em)
      BOGOR

      #v(0.32em)
      2026
    ]
  ]
]

// ============================================================================
// HALAMAN DEPAN (ROMAWI i, ii, iii): ABSTRAK, DAFTAR ISI, DAFTAR TABEL/GAMBAR
// ============================================================================
#set page(
  header: context {
    set text(size: 9pt, fill: black)
    [Klasifikasi Varietas Beras Cammeo dan Osmancik]
    v(-0.45em)
    line(length: 100%, stroke: 0.4pt + luma(140))
  },
  footer: context {
    align(center)[#text(size: 10pt)[#counter(page).display("i")]]
  },
)
#counter(page).update(1)

#heading(outlined: false, numbering: none)[ABSTRAK]

Keragaman ukuran dan bentuk biji beras menentukan nilai mutu serta kesesuaian pasar, sedangkan pemeriksaan manual membutuhkan waktu lama dan rentan subjektivitas. Penelitian ini membandingkan tiga algoritme klasifikasi tabular, yaitu #emph[k-Nearest Neighbors] (KNN), #emph[Decision Tree], dan #emph[Support Vector Machine] (SVM) dengan kernel RBF, untuk membedakan varietas beras bersertifikasi asal Turki, Cammeo dan Osmancik, berdasarkan tujuh fitur morfologi hasil ekstraksi citra. Dataset UCI ID 545 sebanyak 3.810 observasi diaudit tanpa nilai hilang maupun duplikat, lalu dibagi secara #emph[stratified split] 80:20 menjadi 3.048 data latih dan 762 data uji. Penskalaan `StandardScaler` untuk KNN dan SVM diterapkan di dalam `Pipeline` selama 5-#emph[fold stratified cross-validation] dengan metrik utama #emph[macro-F1] akibat ketimpangan kelas moderat. Ketiga algoritme melampaui #emph[baseline] mayoritas (#emph[macro-F1] 0,3639). SVM (#emph[C] = 10, #emph[gamma] = 0,1) terpilih dengan skor validasi silang tertinggi sebesar 0,9320 ± 0,0122, serta meraih #emph[accuracy] 0,9134 dan #emph[macro-F1] 0,9110 pada data uji dengan 66 kesalahan dari 762 observasi. Uji McNemar eksak menunjukkan selisih kinerja terhadap KNN (#emph[p] = 1,0000) dan #emph[Decision Tree] (#emph[p] = 0,7744) tidak signifikan secara statistik, sementara kesalahan terkonsentrasi pada zona tumpang tindih fitur ukuran. #emph[Repeated cross-validation] 50 lipatan menempatkan SVM di peringkat pertama 40 kali, tetapi selisihnya tetap tidak signifikan.

*Kata kunci:* klasifikasi varietas beras, fitur morfologi biji, #emph[Support Vector Machine], #emph[macro-F1], analisis kesalahan.

#pagebreak()

#[
  #set text(size: 10.5pt)
  #set par(leading: 0.36em, spacing: 0.35em)
  #heading(outlined: false, numbering: none)[DAFTAR ISI]
  #outline(title: none, indent: 1.4em, depth: 2)
]

#pagebreak()

#[
  #set text(size: 10.5pt)
  #set par(leading: 0.35em, spacing: 0.32em)
  #heading(outlined: false, numbering: none)[DAFTAR TABEL]
  #outline(title: none, target: figure.where(kind: table))

  #v(0.65em)
  #heading(outlined: false, numbering: none)[DAFTAR GAMBAR]
  #outline(title: none, target: figure.where(kind: image))
]

// ============================================================================
// ISI UTAMA: BAB 1 SAMPAI BAB 5 (PENOMORAN ARAB 1..)
// ============================================================================
#pagebreak()
#set heading(numbering: "1.1")
#counter(heading).update(0)
#counter(page).update(1)
#set page(
  footer: context {
    align(center)[#text(size: 10pt)[#counter(page).display("1")]]
  },
)

#heading(level: 1, numbering: none, outlined: false)[BAB 1 PENDAHULUAN]
#counter(heading).update(0)
#place(hide[#heading(level: 1, numbering: "1", outlined: true)[Pendahuluan]])

== Konteks domain

Beras bukan sekadar komoditas. Bagi konsumen, varietas menentukan rasa, tekstur, dan harga; bagi pedagang dan pengawas pangan, varietas yang tercampur berarti mutu yang tidak jujur. Masalahnya, pemeriksaan visual oleh petugas berjalan lambat, melelahkan, dan hasilnya bisa berbeda antarpenilai. Di Indonesia, persyaratan mutu beras pun dirumuskan melalui karakteristik fisik butir, misalnya persentase butir kepala dan butir patah#cit("13"). Di titik inilah pengukuran morfologi berbasis citra digital menjadi menarik: ciri fisik yang selama ini dinilai dengan mata dapat diubah menjadi angka yang objektif, lalu dipelajari oleh model pembelajaran mesin#cit("1"). Pendekatan ini terus berkembang, termasuk klasifikasi lima varietas beras langsung dari citra dengan #emph[deep learning]#cit("12"). Proyek ini sengaja memilih jalur yang lebih sederhana dan lebih mudah diperiksa, yaitu fitur morfologi tabular dengan model klasik.

Dataset penelitian ini berasal dari dua varietas beras bersertifikasi yang dibudidayakan di Turki, yaitu Cammeo dan Osmancik#cit("1, 2"). Meskipun data bersumber dari Turki, pendekatan identifikasi varietas berbasis ciri fisik biji tetap relevan secara metodologis bagi sistem penyortiran pangan di Indonesia. Data masukan berupa tujuh fitur morfologi numerik hasil ekstraksi citra tiap biji beras, seperti luas piksel, keliling kontur, sumbu utama elips, dan eksentrisitas#cit("2"), bukan berkas citra mentah. Dengan sifat data tersebut, pemodelan termasuk kategori klasifikasi biner pada data tabular.

== Permasalahan dan tujuan

Penelitian ini mengkaji kemampuan tujuh fitur morfologi biji beras dalam memisahkan varietas Cammeo dan Osmancik, serta menentukan algoritme klasifikasi dengan kinerja validasi terbaik tanpa kebocoran data (#emph[data leakage]). Tujuan khusus proyek akhir ini meliputi:
1. mengevaluasi daya pembeda tujuh fitur morfologi terhadap dua varietas beras melalui analisis eksploratif pada data latih;
2. membangun serta membandingkan model KNN, #emph[Decision Tree], dan SVM (RBF) terhadap #emph[baseline] mayoritas kelas dengan protokol `Pipeline` dan validasi silang terstratifikasi;
3. menguji kemampuan generalisasi model terpilih pada data uji, menelusuri pola kesalahan berdasarkan arah klasifikasi, serta menginterpretasikan kontribusi fitur dan batas keberlakuannya.

== Pertanyaan analisis

1. Seberapa baik fitur morfologi biji membedakan varietas Cammeo dan Osmancik?
2. Algoritme mana yang memperoleh hasil validasi silang terbaik, bagaimana perbandingannya secara statistik pada data uji, dan apa alasan teknisnya?
3. Pola kesalahan apa yang paling sering terjadi, serta fitur morfologi mana yang paling berpengaruh terhadap keputusan model?

#heading(level: 1, numbering: none, outlined: false)[BAB 2 DATASET DAN #emph[EXPLORATORY DATA ANALYSIS]]
#counter(heading).update(1)
#place(hide[#heading(level: 1, numbering: "1", outlined: true)[Dataset dan #emph[Exploratory Data Analysis]]])

== Sumber, lisensi, dan kamus variabel

Data bersumber dari UCI Machine Learning Repository ID 545 berjudul #emph[Rice (Cammeo and Osmancik)] (`https://archive.ics.uci.edu/dataset/545/rice+cammeo+and+osmancik`, DOI `10.24432/C5MW4Z`) yang dipublikasikan oleh Cinar dan Koklu (2019)#cit("1, 2"). Dataset berlisensi #emph[Creative Commons Attribution 4.0 International] (CC BY 4.0) dan dimuat melalui paket `ucimlrepo` versi 0.0.7. Rincian kamus variabel (#emph[data dictionary]) resmi UCI tercantum pada Tabel 1.

#figure(
  booktab(
    columns: (3.4cm, 1.15cm, 1.5cm, 1.3cm, 1fr),
    align: (left, left, left, left, left),
    size: 8.5pt,
    table.header([*Variabel*], [*Peran*], [*Tipe*], [*Satuan*], [*Definisi Resmi (UCI ID 545)*]),
    [`Area`], [Fitur], [Integer], [Piksel], [Jumlah piksel di dalam batas kontur biji beras.],
    [`Perimeter`], [Fitur], [Kontinu], [Piksel], [Keliling kontur dengan menghitung jarak antarpiksel di tepi biji beras.],
    [`Major_Axis_Length`], [Fitur], [Kontinu], [Piksel], [Panjang garis terpanjang yang dapat ditarik pada biji beras (sumbu utama).],
    [`Minor_Axis_Length`], [Fitur], [Kontinu], [Piksel], [Panjang garis terpendek yang dapat ditarik pada biji beras (sumbu minor).],
    [`Eccentricity`], [Fitur], [Kontinu], [Rasio], [Tingkat kelonjongan elips dengan momen inersia sama (0 = lingkaran, mendekati 1 = lonjong).],
    [`Convex_Area`], [Fitur], [Integer], [Piksel], [Jumlah piksel poligon cembung terkecil (#emph[convex hull]) yang melingkupi biji beras.],
    [`Extent`], [Fitur], [Kontinu], [Rasio], [Rasio luas area biji beras terhadap luas kotak pembatasnya (#emph[bounding box]).],
    [`Class`], [Target], [Biner], [Kategori], [Varietas beras bersertifikasi: `Cammeo` atau `Osmancik`.],
  ),
  caption: [Kamus variabel resmi (#emph[data dictionary]) dataset UCI ID 545.],
) <tab_dict>

== Audit kualitas data dan distribusi kelas

Audit kualitas dasar terhadap 3.810 observasi memastikan nol nilai hilang pada ketujuh fitur dan kolom target `Class`, nol nilai tak hingga, serta nol baris duplikat pada fitur maupun gabungan fitur dan target. Seluruh fitur bertipe numerik (`int64` untuk `Area` dan `Convex_Area`; `float64` untuk lima fitur lainnya), sehingga prapemrosesan tidak memerlukan imputasi maupun penyandian (#emph[encoding]).

#figure(
  image("hasil_rice/figures/01_distribusi_kelas.png", width: 6.8cm),
  caption: [Distribusi kelas Osmancik dan Cammeo pada seluruh dataset (#emph[n] = 3.810).],
) <fig_dist>

Gambar 1 memperlihatkan proporsi 57,22% Osmancik (2.180 biji) dan 42,78% Cammeo (1.630 biji). Ketimpangan moderat ini membuat penebak kelas mayoritas sudah meraih #emph[accuracy] 0,5722. Oleh karena itu, audit kualitas dasar dilakukan sebelum pemisahan guna menetapkan skema #emph[stratified split] dan memilih #emph[macro-F1] sebagai metrik utama. Eksplorasi statistik fitur selanjutnya dijalankan khusus pada data latih.

== Statistik deskriptif dan temuan visualisasi

Tabel 2 merangkum statistik deskriptif beserta rata-rata dan median per kelas pada 3.048 observasi data latih (1.304 Cammeo dan 1.744 Osmancik). Biji Cammeo berukuran lebih besar daripada Osmancik dengan selisih relatif rata-rata `Area` sebesar +22,75% (median +23,12%), `Convex_Area` +22,99%, dan `Major_Axis_Length` +16,70%. Sebaliknya, `Extent` hanya berbeda -3,04% pada rata-rata dan -3,15% pada median.

#figure(
  booktab(
    columns: (3.5cm, 1.25cm, 1.55cm, 1.25cm, 1.45cm, 1.6cm, 1.6cm, 1.6cm, 1.6cm),
    align: (left, right, right, right, right, right, right, right, right),
    size: 8.0pt,
    inset: (x: 3.5pt, y: 3.2pt),
    table.header(
      [*Fitur*], [*Min*], [*Rata-rata*], [*Std*], [*Maks*],
      [*Rata Cam.*], [*Rata Osm.*], [*Med. Cam.*], [*Med. Osm.*]
    ),
    [`Area`], [7.551], [12.678,7], [1.729,3], [18.913], [14.183,0], [11.553,9], [14.233,5], [11.560,5],
    [`Perimeter`], [359,10], [454,37], [35,70], [548,45], [487,87], [429,33], [488,85], [429,24],
    [`Major_Axis_Length`], [145,26], [188,76], [17,52], [239,01], [205,60], [176,17], [205,86], [175,54],
    [`Minor_Axis_Length`], [59,53], [86,40], [5,71], [107,54], [88,86], [84,56], [88,88], [84,74],
    [`Eccentricity`], [0,777], [0,887], [0,021], [0,948], [0,901], [0,876], [0,902], [0,876],
    [`Convex_Area`], [7.723], [12.964,5], [1.775,0], [19.099], [14.517,0], [11.803,8], [14.571,5], [11.815,5],
    [`Extent`], [0,498], [0,662], [0,077], [0,861], [0,651], [0,671], [0,634], [0,654],
  ),
  caption: [Statistik deskriptif, rata-rata, dan median per kelas pada data latih (#emph[n] = 3.048).],
) <tab_eda>

#figure(
  image("hasil_rice/figures/02_boxplot_fitur_per_kelas.png", width: 12.6cm),
  caption: [#emph[Boxplot] tujuh fitur morfologi berdasarkan varietas pada data latih.],
) <fig_box>

Tabel 2 dan Gambar 2 memperlihatkan perbedaan skala antarfitur yang lebar: `Area` dan `Convex_Area` bernilai belasan ribu, sedangkan `Eccentricity` dan `Extent` bernilai di bawah 1. Standardisasi wajib diterapkan agar jarak Euklides pada KNN dan kernel RBF pada SVM tidak didominasi fitur berskala besar. Gambar 2 juga menunjukkan kotak antarkuartil `Extent` saling bertumpuk penuh sehingga daya pembedanya rendah.

#figure(
  grid(
    columns: (1fr, 1fr),
    gutter: 0.45cm,
    image("hasil_rice/figures/04_korelasi_fitur.png", width: 100%),
    image("hasil_rice/figures/06_pca_eda.png", width: 100%),
  ),
  caption: [Matriks korelasi antarfitur (kiri) dan proyeksi PCA dua komponen pada data latih (kanan).],
) <fig_corr_pca>

#figure(
  image("hasil_rice/figures/05_scatter_dua_fitur.png", width: 11.4cm),
  caption: [Keterpisahan kelas pada pasangan fitur ukuran (kiri) serta pasangan bentuk dan rasio (kanan).],
) <fig_scat>

Matriks korelasi pada Gambar 3 (kiri) menunjukkan multikolinearitas tinggi pada kelompok fitur ukuran: `Area` berkorelasi 1,00 dengan `Convex_Area`, `Area` dengan `Perimeter` sebesar 0,97, serta `Perimeter` dengan `Major_Axis_Length` sebesar 0,97. Pada Gambar 4, pasangan `Area` dan `Major_Axis_Length` membentuk dua kelompok bergeser dengan zona tumpang tindih di sekitar `Area` 12.000 sampai 14.000. Pasangan `Eccentricity` dan `Extent` saling bercampur. Proyeksi PCA dua komponen (Gambar 3, kanan) menangkap 86,9% variansi total (PC1 sebesar 65,4% didominasi fitur ukuran; PC2 sebesar 21,5% didominasi `Eccentricity` dan `Minor_Axis_Length`). Karena 13,1% variansi tersisa, pemodelan tetap menggunakan seluruh tujuh fitur.

#heading(level: 1, numbering: none, outlined: false)[BAB 3 METODOLOGI]
#counter(heading).update(2)
#place(hide[#heading(level: 1, numbering: "1", outlined: true)[Metodologi]])

== Diagram alir eksperimen

Alur eksperimen dirancang untuk menjaga pemisahan ketat antara pengembangan model dan evaluasi akhir. Gambar 5 memperlihatkan bahwa data dibagi setelah audit kualitas dasar selesai. Seluruh eksplorasi mendalam, pembangunan #emph[baseline], penyusunan `Pipeline`, pencarian #emph[hyperparameter], dan uji sensitivitas fitur hanya berlangsung di ruang data latih.

#figure(
  image("assets/diagram_alir_eksperimen.png", width: 10.0cm),
  caption: [Diagram alir eksperimen klasifikasi varietas beras dengan penguncian data uji.],
) <fig_flow>

== Pembagian data

Pemisahan menggunakan #emph[stratified split] 80:20 (`SEED = 42`) menghasilkan 3.048 observasi latih dan 762 observasi uji dengan proporsi kelas seragam sebesar 57,22% Osmancik (Tabel 3).

#figure(
  booktab(
    columns: (3.4cm, 1.8cm, 1.8cm, 1.8cm, 3.2cm),
    align: (left, right, right, right, right),
    size: 8.8pt,
    table.header([*Bagian Data*], [*Jumlah*], [*Cammeo*], [*Osmancik*], [*Proporsi Osmancik (%)*]),
    [Data latih (80%)], [3.048], [1.304], [1.744], [57,22],
    [Data uji (20%)], [762], [326], [436], [57,22],
    [Total], [3.810], [1.630], [2.180], [57,22],
  ),
  caption: [Komposisi data latih dan data uji hasil #emph[stratified split] 80:20.],
) <tab_split>

== Teknik prapemrosesan

Data bebas dari nilai hilang dan kategori teks sehingga tidak memerlukan imputasi maupun penyandian. Untuk mencegah kebocoran rata-rata dan simpangan baku antarlipatan validasi silang, `StandardScaler` dipasang di dalam `Pipeline` khusus untuk model KNN dan SVM (RBF). Model #emph[Decision Tree] dibungkus dalam `Pipeline` tanpa standardisasi agar antarmuka kode seragam, karena pohon keputusan memisahkan data berdasarkan ambang nilai tunggal sehingga tidak dipengaruhi skala fitur. Dampak multikolinearitas fitur ukuran diuji melalui penghapusan fitur bertahap pada validasi silang data latih.

== Algoritme pembanding

Tiga keluarga algoritme dipilih untuk mewakili mekanisme klasifikasi yang berbeda:
1. #emph[k-Nearest Neighbors] (KNN): pengklasifikasi berbasis jarak lokal pada ruang fitur terstandardisasi#cit("3") untuk menguji daya pisah ketetanggaan di zona batas yang padat.
2. #emph[Decision Tree]: model pohon biner berbasis reduksi ketidakmurnian Gini dengan pemisahan ambang tunggal per fitur#cit("4"), sehingga menghasilkan aturan eksplisit dan tahan terhadap fitur redundan.
3. #emph[Support Vector Machine] (SVM) kernel RBF: pengklasifikasi margin maksimum yang memetakan fitur secara implisit ke ruang berdimensi lebih tinggi guna membentuk batas nonlinear#cit("5").

== Skema validasi, metrik, dan ruang pencarian

Pemilihan model dan penyetelan #emph[hyperparameter] menerapkan `GridSearchCV` dengan 5-#emph[fold stratified cross-validation] (`SEED = 42`, sekitar 610 sampel validasi per lipatan). Metrik seleksi utama adalah `f1_macro` (`refit = "f1_macro"`) agar kedua kelas berbobot seimbang#cit("6"), didampingi #emph[accuracy], #emph[precision], dan #emph[recall]. Model acuan menggunakan `DummyClassifier(strategy="most_frequent")`. Ruang pencarian parameter tercantum pada Tabel 4.

#figure(
  booktab(
    columns: (2.8cm, 6.8cm, 4.4cm),
    align: (left, left, left),
    size: 8.6pt,
    table.header([*Model*], [*Ruang Pencarian Parameter Utama*], [*Prapemrosesan di Pipeline*]),
    [KNN], [`n_neighbors` dalam `{3, 5, 7, 9, 11, 15, 21}`], [`StandardScaler` per lipatan],
    [#emph[Decision Tree]], [`max_depth` dalam `{3, 5, 7, 10, None}`; `min_samples_leaf` dalam `{1, 5, 10, 20}`], [Tanpa standardisasi],
    [SVM (RBF)], [`C` dalam `{0,1, 1, 10, 100}`; `gamma` dalam `{"scale", 0,01, 0,1, 1}`], [`StandardScaler` per lipatan],
  ),
  caption: [Ruang pencarian #emph[hyperparameter] pada 5-#emph[fold stratified cross-validation].],
) <tab_grid>

Saat nilai terbaik menyentuh tepi #emph[grid], uji sensitivitas dijalankan pada data latih dengan memperluas rentang pencarian (KNN hingga #emph[k] = 61; #emph[Decision Tree] `max_depth` mulai 2 dan `min_samples_leaf` hingga 40) tanpa mengubah kriteria seleksi utama. Uji sensitivitas fitur turut membandingkan seluruh tujuh fitur melawan penghapusan `Convex_Area` serta `Extent` pada data latih. Pada data uji, perbedaan pasangan model diuji secara formal menggunakan uji McNemar eksak dua sisi (`scipy.stats.binomtest`)#cit("8").

Sebagai pemeriksaan ketahanan yang tidak memengaruhi seleksi, konfigurasi terbaik tiap model dievaluasi ulang dengan #emph[repeated stratified 5-fold cross-validation] sebanyak 10 ulangan (50 lipatan) di data latih. Selisih berpasangan diuji dengan #emph[corrected resampled t-test], karena lipatan yang saling tumpang tindih membuat #emph[t-test] biasa terlalu optimistis#cit("9"). Pada data uji, kualitas pemeringkatan skor dilaporkan dengan ROC-AUC#cit("10"), sedangkan kontribusi fitur kolinear diukur dengan #emph[grouped permutation importance]: `Area` dan `Convex_Area` diacak bersama agar tidak tercipta kombinasi nilai yang mustahil secara fisik#cit("11").

== Perangkat dan lingkungan

Eksperimen dijalankan pada Python 3.14.4 dengan NumPy 2.3.5, pandas 2.3.3, scikit-learn 1.8.0#cit("7"), SciPy 1.16.3, Matplotlib 3.10.7, dan `ucimlrepo` 0.0.7, serta ketetapan `SEED = 42`.

#heading(level: 1, numbering: none, outlined: false)[BAB 4 HASIL DAN PEMBAHASAN]
#counter(heading).update(3)
#place(hide[#heading(level: 1, numbering: "1", outlined: true)[Hasil dan Pembahasan]])

== Hasil #emph[baseline] dan validasi silang

Model #emph[baseline] menghasilkan rata-rata #emph[accuracy] validasi silang sebesar 0,5722 ± 0,0005 dan #emph[macro-F1] 0,3639 ± 0,0002 karena hanya memprediksi Osmancik sehingga kelas Cammeo gagal dikenali. Tabel 5 dan Gambar 6 menunjukkan bahwa ketiga model pembelajaran mesin melampaui #emph[baseline] dengan selisih #emph[macro-F1] lebih dari 0,56 poin.

#figure(
  booktab(
    columns: (3.0cm, 4.4cm, 2.8cm, 2.8cm),
    align: (left, left, right, right),
    size: 8.6pt,
    table.header([*Model*], [*Parameter Terbaik*], [*CV Macro-F1*], [*CV Accuracy*]),
    [#emph[Baseline] (mayoritas)], [-], [0,3639 ± 0,0002], [0,5722 ± 0,0005],
    [KNN], [`n_neighbors=21`], [0,9280 ± 0,0092], [0,9295 ± 0,0091],
    [#emph[Decision Tree]], [`max_depth=3`, `min_samples_leaf=1`], [0,9247 ± 0,0079], [0,9265 ± 0,0078],
    [SVM (RBF)], [`C=10`, `gamma=0.1`], [*0,9320 ± 0,0122*], [*0,9334 ± 0,0122*],
  ),
  caption: [Hasil 5-#emph[fold stratified cross-validation] pada data latih (#emph[n] = 3.048).],
) <tab_cv>

#figure(
  booktab(
    columns: (2.4cm, 2.0cm, 2.5cm, 2.2cm, 2.3cm, 2.3cm),
    align: (left, right, right, right, right, right),
    size: 8.6pt,
    table.header([*Lipatan*], [*KNN*], [*Decision Tree*], [*SVM (RBF)*], [*SVM - KNN*], [*SVM - DT*]),
    [Fold 1], [0,9244], [0,9204], [0,9362], [+0,0118], [+0,0158],
    [Fold 2], [0,9345], [0,9331], [0,9379], [+0,0034], [+0,0048],
    [Fold 3], [0,9332], [0,9280], [0,9348], [+0,0016], [+0,0068],
    [Fold 4], [0,9114], [0,9114], [0,9083], [-0,0031], [-0,0031],
    [Fold 5], [0,9362], [0,9308], [0,9429], [+0,0067], [+0,0121],
  ),
  caption: [Rincian skor #emph[macro-F1] per lipatan dan selisih berpasangan pada data latih.],
) <tab_fold>

#figure(
  image("hasil_rice/figures/07_perbandingan_cv.png", width: 8.6cm),
  caption: [Perbandingan rata-rata dan simpangan baku #emph[macro-F1] pada 5-#emph[fold] validasi silang.],
) <fig_cv>

Rincian tiap lipatan pada Tabel 6 mengungkapkan variasi kinerja antarlipatan validasi. SVM (RBF) unggul pada Fold 1, 2, 3, dan 5, tetapi turun menjadi 0,9083 pada Fold 4, sehingga simpangan bakunya (0,0122) paling besar dibandingkan KNN (0,0092) dan #emph[Decision Tree] (0,0079).

== Pengaruh #emph[hyperparameter], batas #emph[grid], dan sensitivitas fitur

Gambar 7 memvisualisasikan kepekaan ketiga algoritme terhadap perubahan parameter. Pada KNN, skor meningkat seiring bertambahnya #emph[k] hingga mencapai 0,9280 pada tepi #emph[grid] (#emph[k] = 21) karena batas keputusan lebih mulus pada zona campuran. Pada #emph[Decision Tree], skor tertinggi muncul di pohon dangkal (`max_depth` = 3) dan merosot hingga 0,8844 saat pohon tidak dibatasi (`max_depth` = `None`, `min_samples_leaf` = 1) akibat #emph[overfitting]. Untuk SVM (RBF), kombinasi `C` = 10 dan `gamma` = 0,1 berada di tengah area stabil (sekitar 0,930), sementara konfigurasi ekstrem (`C` = 100, `gamma` = 1) turun ke 0,9094.

#figure(
  grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 0.25cm,
    image("hasil_rice/figures/08_knn_k_vs_skor.png", width: 100%),
    image("hasil_rice/figures/09_dt_heatmap.png", width: 100%),
    image("hasil_rice/figures/10_svm_heatmap.png", width: 100%),
  ),
  caption: [Pengaruh parameter KNN (kiri), #emph[heatmap] #emph[Decision Tree] (tengah), dan #emph[heatmap] SVM RBF (kanan).],
) <fig_grid>

Perluasan #emph[grid] pada data latih menghasilkan #emph[k] = 51 dengan skor 0,9310 untuk KNN (+0,0030) serta `max_depth` = 2 dengan skor 0,9255 untuk #emph[Decision Tree] (+0,0007). Karena peningkatan tersebut lebih kecil daripada variasi antarlipatan, konfigurasi #emph[grid] utama dipertahankan. Pada Tabel 7, penghapusan `Convex_Area` maupun `Extent` sedikit menurunkan #emph[macro-F1] pada ketiga model, sehingga ketujuh fitur tetap digunakan.

#figure(
  booktab(
    columns: (3.1cm, 2.5cm, 4.4cm, 5.2cm),
    align: (left, right, right, right),
    size: 8.6pt,
    table.header([*Model*], [*7 Fitur (Utuh)*], [*6 Fitur (Tanpa `Convex_Area`)*], [*5 Fitur (Tanpa `Convex_Area` & `Extent`)*]),
    [KNN], [0,9280], [0,9279], [0,9257],
    [#emph[Decision Tree]], [0,9247], [0,9238], [0,9238],
    [SVM (RBF)], [*0,9320*], [0,9299], [0,9283],
  ),
  caption: [Uji sensitivitas penghapusan fitur redundan terhadap #emph[macro-F1] validasi silang.],
) <tab_sens_feat>

== Pemilihan model

Sesuai aturan seleksi preregistrasi sebelum data uji dibuka, SVM (RBF) (`C` = 10, `gamma` = 0,1) dipilih karena mencatat skor rata-rata #emph[macro-F1] validasi silang tertinggi sebesar 0,9320 ± 0,0122. Selisih rata-rata terhadap KNN (-0,0041) dan #emph[Decision Tree] (-0,0073) lebih kecil daripada simpangan baku antarlipatan SVM (0,0122), sehingga keunggulan tersebut masih berada dalam rentang variasi pencuplikan. #emph[Decision Tree] (`max_depth` = 3) dicatat sebagai alternatif yang lebih ringkas dan mudah dijelaskan.

Keputusan ini sengaja tidak diubah setelah data uji dibuka. Mengganti model setelah melihat hasil uji memang menggoda, terlebih ketika #emph[Decision Tree] ternyata membuat dua kesalahan lebih sedikit. Namun, langkah itu sama saja dengan menyetel model memakai data uji, dan estimasi kinerja yang dilaporkan akan menjadi bias optimistis#cit("14").

== Evaluasi pada data uji dan uji McNemar

Data uji (#emph[n] = 762) dibuka satu kali untuk mengukur generalisasi model terpilih dan melaporkan kinerja seluruh model pembanding. Tabel 8 memperlihatkan bahwa ketiga model pembelajaran mesin melampaui #emph[baseline] mayoritas (#emph[accuracy] 0,5722, #emph[macro-F1] 0,3639, dan 326 kesalahan). SVM (RBF) meraih #emph[accuracy] 0,9134 dan #emph[macro-F1] 0,9110 dengan 66 kesalahan (8,66%). Meskipun #emph[Decision Tree] menghasilkan 64 kesalahan (#emph[macro-F1] 0,9136), tabel ini hanya bersifat pelaporan akhir dan tidak membatalkan seleksi berbasis validasi silang.

#figure(
  booktab(
    columns: (3.55cm, 1.55cm, 1.55cm, 1.9cm, 1.9cm, 1.15cm, 1.5cm),
    align: (left, right, right, right, right, right, right),
    size: 8.3pt,
    inset: (x: 3.4pt, y: 3.4pt),
    table.header([*Model*], [*Accuracy*], [*Macro-F1*], [*Macro-Prec.*], [*Macro-Rec.*], [*Salah*], [*Salah (%)*]),
    [#emph[Baseline] (mayoritas)], [0,5722], [0,3639], [0,2861], [0,5000], [326], [42,78],
    [KNN (`k=21`)], [0,9134], [0,9112], [0,9131], [0,9096], [66], [8,66],
    [#emph[Decision Tree] (`depth=3`)], [0,9160], [0,9136], [0,9170], [0,9111], [64], [8,40],
    [SVM (RBF) (Terpilih)], [0,9134], [0,9110], [0,9139], [0,9088], [66], [8,66],
  ),
  caption: [Perbandingan kinerja seluruh model dan #emph[baseline] pada data uji (#emph[n] = 762).],
) <tab_test>

#figure(
  booktab(
    columns: (3.4cm, 2.0cm, 2.0cm, 2.0cm, 2.0cm),
    align: (left, right, right, right, right),
    size: 8.6pt,
    table.header([*Kelas / Ringkasan*], [*Precision*], [*Recall*], [*F1-Score*], [*Support*]),
    [`Cammeo`], [0,9167], [0,8773], [0,8966], [326],
    [`Osmancik`], [0,9111], [0,9404], [0,9255], [436],
    [*Macro avg*], [0,9139], [0,9088], [0,9110], [762],
    [*Weighted avg*], [0,9135], [0,9134], [0,9131], [762],
  ),
  caption: [Laporan klasifikasi per kelas model terpilih SVM (RBF) pada data uji.],
) <tab_rep>

Uji McNemar eksak dua sisi terhadap prediksi uji menghasilkan #emph[b] = 6 dan #emph[c] = 6 kasus berbeda (#emph[p] = 1,0000) antara SVM dan KNN, serta #emph[b] = 5 dan #emph[c] = 7 kasus berbeda (#emph[p] = 0,7744) antara SVM dan #emph[Decision Tree]. Dengan nilai #emph[p] > 0,05 pada kedua uji, selisih 0 sampai 2 kesalahan di data uji tidak bermakna secara statistik.

== Analisis kesalahan terstruktur

Tabel 9 dan Gambar 8 menunjukkan ketimpangan arah kesalahan SVM (RBF): sebanyak 40 dari 326 biji Cammeo (12,27%) diprediksi sebagai Osmancik (#emph[recall] 0,8773), sedangkan 26 dari 436 biji Osmancik (5,96%) diprediksi sebagai Cammeo (#emph[recall] 0,9404).

#figure(
  image("hasil_rice/figures/11_confusion_matrix_terpilih.png", width: 10.8cm),
  caption: [#emph[Confusion matrix] SVM (RBF) pada data uji dalam jumlah observasi (kiri) dan rasio per kelas (kanan).],
) <fig_cm>

Jika seluruh 66 kasus salah digabung dan dibandingkan dengan kasus benar, selisih rata-ratanya tampak kurang dari 3% (`Area` 12.481,3 terhadap 12.637,3 atau -1,235%) karena dua arah kesalahan saling meniadakan. Untuk mengungkap pola aslinya, Tabel 10 memecah observasi uji ke dalam empat kelompok hasil prediksi dan Gambar 9 memperlihatkan sebaran fiturnya.

#figure(
  booktab(
    columns: (2.4cm, 1.55cm, 1.55cm, 1.55cm, 1.55cm, 1.55cm, 1.55cm, 1.55cm, 1.55cm),
    align: (left, right, right, right, right, right, right, right, right),
    size: 7.4pt,
    inset: (x: 3.0pt, y: 3.1pt),
    table.header(
      [*Fitur*],
      [*Rata Cam. Benar*], [*Rata Cam → Osm*], [*Rata Osm → Cam*], [*Rata Osm. Benar*],
      [*Med. Cam. Benar*], [*Med. Cam → Osm*], [*Med. Osm → Cam*], [*Med. Osm. Benar*]
    ),
    [`Area`], [14.361,7], [12.086,2], [13.089,2], [11.434,5], [14.370,5], [12.064,0], [13.036,5], [11.484,0],
    [`Perimeter`], [491,16], [446,75], [467,34], [427,38], [488,92], [447,12], [466,76], [427,99],
    [`Major_Ax`], [207,54], [186,74], [195,99], [175,53], [207,16], [187,50], [195,41], [175,65],
    [`Minor_Ax`], [89,11], [83,46], [86,14], [84,01], [89,22], [83,06], [85,81], [84,23],
    [`Eccent.`], [0,903], [0,894], [0,898], [0,877], [0,903], [0,896], [0,900], [0,876],
    [`Conv_Area`], [14.688,3], [12.373,5], [13.389,5], [11.681,0], [14.683,0], [12.375,0], [13.383,5], [11.722,5],
    [`Extent`], [0,654], [0,656], [0,620], [0,667], [0,637], [0,631], [0,598], [0,652],
  ),
  caption: [Profil rata-rata dan median empat kelompok prediksi pada data uji (286, 40, 26, dan 410 observasi).],
) <tab_err4>

Tabel 10 dan Gambar 9 membuktikan adanya pergeseran ciri fisik pada dua arah kesalahan. Biji Cammeo yang salah (`Cammeo → Osmancik`) memiliki rata-rata `Area` 12.086,2 dan `Major_Axis_Length` 186,74, turun dari Cammeo benar (14.361,7 dan 207,54) menuju rentang Osmancik. Sebaliknya, biji Osmancik yang salah (`Osmancik → Cammeo`) berukuran lebih panjang (`Area` 13.089,2 dan `Major_Axis_Length` 195,99) dengan median `Eccentricity` 0,900 yang mendekati Cammeo benar (0,903). Enam contoh observasi salah disajikan pada Tabel 11.

#figure(
  booktab(
    columns: (1.1cm, 1.75cm, 1.8cm, 1.35cm, 1.45cm, 1.85cm, 1.85cm, 1.45cm, 1.45cm, 1.35cm),
    align: (right, left, left, right, right, right, right, right, right, right),
    size: 7.7pt,
    inset: (x: 3.5pt, y: 3.2pt),
    table.header(
      [*Indeks*], [*Aktual*], [*Prediksi*], [*`Area`*], [*`Perim.`*],
      [*`Major_Ax`*], [*`Minor_Ax`*], [*`Eccent.`*], [*`Conv_Ar`*], [*`Extent`*]
    ),
    [206], [`Cammeo`], [`Osmancik`], [12.162], [454,78], [191,12], [82,32], [0,9025], [12.493], [0,7452],
    [492], [`Cammeo`], [`Osmancik`], [13.059], [456,44], [185,98], [90,20], [0,8745], [13.339], [0,6194],
    [1321], [`Cammeo`], [`Osmancik`], [12.040], [441,02], [182,75], [85,15], [0,8848], [12.372], [0,7474],
    [3396], [`Osmancik`], [`Cammeo`], [13.619], [467,77], [193,68], [90,47], [0,8842], [13.926], [0,5867],
    [2798], [`Osmancik`], [`Cammeo`], [12.013], [458,36], [195,08], [79,64], [0,9129], [12.330], [0,6102],
    [3555], [`Osmancik`], [`Cammeo`], [12.959], [473,61], [206,23], [80,63], [0,9204], [13.309], [0,5952],
  ),
  caption: [Contoh enam observasi salah klasifikasi oleh SVM (RBF) pada data uji.],
) <tab_err_samples>

#figure(
  image("hasil_rice/figures/13_error_boxplot.png", width: 13.4cm),
  caption: [Distribusi fitur kunci untuk empat kelompok hasil prediksi pada data uji.],
) <fig_err_box>

#figure(
  image("hasil_rice/figures/14_error_pca.png", width: 8.2cm),
  caption: [Lokasi titik salah klasifikasi (tanda silang) pada proyeksi PCA data uji.],
) <fig_err_pca>

Pada proyeksi PCA data uji (Gambar 10), seluruh kesalahan berkumpul di zona perbatasan kedua varietas (`PC1` antara -1 sampai +1,5), bukan di wilayah pencilan ekstrem. Pola ini memastikan sumber kesalahan utama berasal dari tumpang tindih alami ukuran dan bentuk biji.

== Interpretasi fitur dan struktur keputusan

Gambar 11 membandingkan kepentingan fitur menurut reduksi Gini pada #emph[Decision Tree] (kiri) dan #emph[permutation importance] pada SVM RBF di data uji (`n_repeats` = 20, kanan), sementara Gambar 12 menampilkan aturan pohon keputusan secara lengkap.

#figure(
  grid(
    columns: (1fr, 1fr),
    gutter: 0.35cm,
    image("hasil_rice/figures/15_dt_feature_importance.png", width: 100%),
    image("hasil_rice/figures/16_permutation_importance.png", width: 100%),
  ),
  caption: [#emph[Feature importance] #emph[Decision Tree] (kiri) dan #emph[permutation importance] SVM RBF pada data uji (kanan).],
) <fig_imp>

#figure(
  image("hasil_rice/figures/15b_dt_struktur_pohon.png", width: 13.4cm),
  caption: [Struktur aturan eksplisit #emph[Decision Tree] terbaik (`max_depth` = 3) pada data latih.],
) <fig_tree>

Interpretasi fitur menghasilkan dua temuan utama:
1. *Struktur ringkas Decision Tree:* pohon berkedalaman 3 bergantung pada `Major_Axis_Length` (kontribusi relatif Gini 0,9760), diikuti `Perimeter` (0,0214) dan `Minor_Axis_Length` (0,0026). Akar pohon memisah data pada ambang `Major_Axis_Length <= 192,169` piksel; biji yang lebih pendek masuk ke cabang Osmancik, sedangkan biji yang lebih panjang menuju cabang Cammeo lalu disaring oleh `Perimeter` (467,861) dan `Minor_Axis_Length` (88,663). Nilai kepentingan `Area` dan `Convex_Area` nol karena sudah terwakili oleh sumbu utama.
2. *Artefak kolinearitas pada #emph[permutation importance] SVM:* pengacakan `Convex_Area` menurunkan #emph[macro-F1] sebesar 0,4069 ± 0,0168, melampaui `Eccentricity` (0,0428), `Major_Axis_Length` (0,0230), dan `Area` (0,0227). Angka 0,4069 sebagian besar merupakan artefak korelasi 1,00 antara `Area` dan `Convex_Area`. Pengacakan tunggal `Convex_Area` menciptakan kombinasi nilai yang mustahil secara fisik (luas cembung menyimpang jauh dari luas biji), sehingga titik uji terlempar ke area kosong dalam ruang jarak RBF. Karena itu, #emph[permutation importance] individual tidak cocok dijadikan pemeringkat murni bagi fitur berkorelasi tinggi. Kedua metode sepakat menempatkan `Extent` sebagai fitur tidak berpengaruh (0,0000 pada pohon dan -0,0011 pada permutasi).

== Uji ketahanan: #emph[repeated CV], ROC-AUC, dan #emph[grouped permutation]

Satu kali validasi silang dan satu kali #emph[split] meninggalkan dua keberatan yang wajar. Pertama, apakah urutan SVM, KNN, lalu #emph[Decision Tree] hanya kebetulan cara lipatan dibagi? Kedua, apakah angka 0,4069 untuk `Convex_Area` bisa dipercaya? Tabel 12, Tabel 13, dan Gambar 13 menjawab keduanya. Seluruh pemeriksaan ini bersifat pelaporan; model terpilih tetap SVM (RBF).

#figure(
  booktab(
    columns: (3.0cm, 3.4cm, 2.2cm, 3.6cm, 2.2cm),
    align: (left, right, right, right, right),
    size: 8.4pt,
    table.header([*Model*], [*Repeated CV Macro-F1*], [*Peringkat 1*], [*Selisih SVM (#emph[p] terkoreksi)*], [*ROC-AUC Uji*]),
    [KNN (`k=21`)], [0,9273 ± 0,0093], [8 dari 50], [+0,0035 (0,1638)], [0,9675],
    [#emph[Decision Tree] (`depth=3`)], [0,9243 ± 0,0100], [5 dari 50], [+0,0064 (0,0538)], [*0,9691*],
    [SVM (RBF)], [*0,9308 ± 0,0091*], [*40 dari 50*], [-], [0,9570],
  ),
  caption: [#emph[Repeated stratified 5-fold CV] (10 ulangan, data latih) dan ROC-AUC pada data uji (kelas positif Osmancik).],
) <tab_robust>

Hasilnya tegas sekaligus merendahkan hati. SVM memang konsisten di depan: peringkat pertama di 40 dari 50 lipatan, mengalahkan KNN di 41 lipatan dan #emph[Decision Tree] di 44 lipatan. Akan tetapi, rata-rata keunggulannya hanya 0,0035 dan 0,0064 poin, dan #emph[corrected resampled t-test] tidak signifikan pada taraf 5% (#emph[p] = 0,1638 dan #emph[p] = 0,0538). ROC-AUC bahkan membalik urutan: SVM (0,9570) berada di bawah KNN (0,9675) dan #emph[Decision Tree] (0,9691). Kurva SVM tertinggal di wilayah #emph[false positive rate] rendah, artinya ada butir Cammeo yang diberi skor sangat "Osmancik". Perlu dicatat, #emph[Decision Tree] hanya memiliki 8 nilai skor unik sehingga kurvanya kasar. Pesannya jelas: pada ambang bawaan ketiga model setara, dan jika ambang kelak perlu digeser, SVM bukan pilihan yang otomatis paling unggul.

#figure(
  booktab(
    columns: (7.6cm, 4.4cm),
    align: (left, right),
    size: 8.4pt,
    table.header([*Fitur atau grup yang diacak (SVM RBF, data uji)*], [*Penurunan Macro-F1*]),
    [`Convex_Area` saja (permutasi tunggal, Gambar 11)], [0,4069 ± 0,0168],
    [`Area` + `Convex_Area` (diacak bersama)], [0,2622 ± 0,0188],
    [Seluruh blok ukuran (`Area`, `Convex_Area`, `Perimeter`, `Major_Axis_Length`)], [0,3810 ± 0,0190],
    [`Eccentricity`], [0,0427 ± 0,0056],
    [`Major_Axis_Length`], [0,0218 ± 0,0055],
    [`Minor_Axis_Length`], [0,0097 ± 0,0038],
    [`Perimeter`], [0,0057 ± 0,0049],
    [`Extent`], [-0,0000 ± 0,0027],
  ),
  caption: [#emph[Grouped permutation importance] model SVM (RBF) pada data uji (20 ulangan).],
) <tab_grp>

#figure(
  grid(
    columns: (1fr, 1.25fr),
    gutter: 0.35cm,
    image("hasil_rice/figures/18_roc_uji.png", width: 100%),
    image("hasil_rice/figures/19_grouped_permutation.png", width: 100%),
  ),
  caption: [Kurva ROC ketiga model pada data uji (kiri) dan #emph[grouped permutation importance] SVM RBF (kanan).],
) <fig_robust>

Tabel 13 membongkar artefak `Convex_Area`. Ketika `Area` dan `Convex_Area` diacak bersama, penurunan #emph[macro-F1] turun menjadi 0,2622. Lebih mencolok lagi, mengacak #emph[seluruh] empat fitur ukuran sekaligus hanya menurunkan 0,3810, masih di bawah 0,4069. Menghancurkan seluruh informasi ukuran ternyata merugikan model lebih sedikit daripada mengacak satu kolom saja. Itu bukti bahwa angka 0,4069 terutama mengukur reaksi model terhadap titik yang mustahil secara fisik, bukan informasi unik `Convex_Area`#cit("11"). Angka 0,2622 pun belum sepenuhnya bersih, karena pasangan luas yang diacak masih tidak konsisten dengan `Perimeter` dan `Major_Axis_Length` (korelasi sekitar 0,97). Kesimpulan yang aman: blok ukuran adalah sumber informasi dominan, `Eccentricity` berada di urutan berikutnya, dan `Extent` tidak berguna; urutan di dalam blok ukuran tidak dapat dipastikan.

#heading(level: 1, numbering: none, outlined: false)[BAB 5 KESIMPULAN DAN KETERBATASAN]
#counter(heading).update(4)
#place(hide[#heading(level: 1, numbering: "1", outlined: true)[Kesimpulan dan Keterbatasan]])

== Jawaban terhadap tujuan

1. *Kemampuan fitur morfologi:* ketujuh fitur morfologi mampu membedakan varietas Cammeo dan Osmancik dengan baik. Pada data uji (#emph[n] = 762), model terpilih mencapai #emph[accuracy] 0,9134 dan #emph[macro-F1] 0,9110, melampaui #emph[baseline] mayoritas (#emph[accuracy] 0,5722, #emph[macro-F1] 0,3639). Sebanyak 8,66% observasi tetap salah diprediksi pada zona tumpang tindih kedua varietas.
2. *Perbandingan algoritme:* SVM (RBF) (`C` = 10, `gamma` = 0,1) terpilih berdasarkan #emph[macro-F1] validasi silang tertinggi (0,9320 ± 0,0122). Namun, selisihnya terhadap KNN (0,9280) dan #emph[Decision Tree] (0,9247) berada di bawah simpangan baku antarlipatan, dan uji McNemar pada data uji (#emph[p] = 1,0000 terhadap KNN; #emph[p] = 0,7744 terhadap #emph[Decision Tree]) menunjukkan ketiganya tidak berbeda secara signifikan. #emph[Repeated CV] 50 lipatan menegaskan bahwa SVM konsisten sedikit di depan (peringkat pertama 40 kali), tetapi selisihnya tetap tidak signifikan, dan ROC-AUC uji SVM (0,9570) justru terendah. #emph[Decision Tree] (`max_depth` = 3) menawarkan alternatif paling sederhana dan transparan.
3. *Pola kesalahan dan fitur dominan:* kesalahan didominasi oleh Cammeo yang diprediksi sebagai Osmancik (40 dari 326 kasus) pada biji Cammeo berukuran kecil, serta Osmancik berukuran panjang yang menyerupai Cammeo (26 dari 436 kasus) pada zona `PC1` -1 sampai +1,5. Fitur ukuran (`Major_Axis_Length`, `Area`, `Perimeter`) serta `Eccentricity` berperan utama, sedangkan `Extent` hampir tidak berpengaruh. Pelaporan #emph[macro-F1] memastikan kinerja kelas minoritas Cammeo terukur seimbang.

== Apa yang didukung data, dan apa yang tidak

Data #emph[mendukung] tiga klaim: (1) fitur morfologi tabular cukup kuat untuk memisahkan Cammeo dan Osmancik dengan sekitar 91% prediksi benar pada data uji, jauh di atas penebak mayoritas; (2) kesalahan bukan noise acak, melainkan butir berukuran menengah di zona tumpang tindih kedua varietas; dan (3) informasi ukuran mendominasi keputusan, sedangkan `Extent` tidak berguna. Sebaliknya, data #emph[tidak mendukung] klaim bahwa SVM adalah algoritme terbaik secara mutlak, peringkat pasti antarfitur di dalam blok ukuran, maupun akurasi 91% sebagai jaminan untuk beras Indonesia atau kondisi pencitraan lain. Ketiga klaim terakhir itulah yang paling mudah terucap dalam presentasi, dan justru yang paling perlu ditahan.

== Manfaat potensial

Model klasifikasi berbasis fitur morfologi ini dapat dikembangkan sebagai sistem penyortiran awal mutu beras secara otomatis. Dengan akurasi sekitar 91%, model lebih tepat diposisikan sebagai alat bantu penyaringan cepat, bukan pengganti petugas. Karena kesalahan berkumpul di zona tumpang tindih ukuran, sistem yang jujur justru meneruskan butir di zona itu ke pemeriksaan manual. Dengan begitu, beban petugas berkurang tanpa memaksakan keputusan pada kasus yang memang ambigu.

== Keterbatasan data dan metode

- *Cakupan varietas dan wilayah:* dataset hanya memuat dua varietas beras asal Turki; penerapan pada varietas lokal Indonesia memerlukan pengumpulan data baru serta kalibrasi ulang.
- *Informasi ekstraksi citra:* fitur tersedia dalam format tabular tanpa keterangan teknis pencahayaan, resolusi kamera, dan konversi piksel ke satuan fisik.
- *Skema pemisahan tunggal dan ruang pencarian:* kestabilan peringkat sudah diperiksa dengan #emph[repeated CV] 50 lipatan di data latih, tetapi angka akhir pada data uji tetap berasal dari satu pembagian 80:20 (762 observasi). Ruang pencarian parameter juga dibatasi sehingga KNN dan #emph[Decision Tree] menyentuh batas #emph[grid] sebelum diuji sensitivitasnya.
- *Evaluasi fitur kolinear dan skor model:* #emph[grouped permutation importance] mengoreksi sebagian distorsi korelasi 1,00 antara `Area` dan `Convex_Area`, tetapi urutan di dalam blok ukuran tetap tidak dapat dipastikan. Skor SVM berupa #emph[decision function] yang belum dikalibrasi, sehingga belum dapat dibaca sebagai probabilitas.

== Saran pengembangan

1. Menetapkan ambang keputusan berdasarkan biaya kesalahan nyata. Misalnya, bila salah melabeli Cammeo sebagai Osmancik lebih merugikan, ambang dapat digeser untuk menaikkan #emph[recall] Cammeo, dengan ambang dipilih melalui validasi silang data latih.
2. Mengalibrasi skor model (misalnya `CalibratedClassifierCV`) agar keluaran dapat dibaca sebagai tingkat keyakinan untuk memprioritaskan pemeriksaan manual.
3. Menghimpun data morfologi varietas beras Indonesia dengan kondisi pencitraan terstandar apabila model diadaptasi untuk penyortiran dalam negeri.

// ============================================================================
// DAFTAR PUSTAKA (HALAMAN BARU, HEADING TUNGGAL)
// ============================================================================
#pagebreak()
#set heading(numbering: none)

#heading(level: 1, numbering: none, outlined: true)[DAFTAR PUSTAKA]

#set par(hanging-indent: 1.8em, first-line-indent: 0em)

[1] Cinar, I., & Koklu, M. (2019). Classification of rice varieties using artificial intelligence methods. #emph[International Journal of Intelligent Systems and Applications in Engineering], 7(3), 188-194.

[2] UCI Machine Learning Repository. (2019). #emph[Rice (Cammeo and Osmancik)] [Dataset]. ID 545. DOI: `10.24432/C5MW4Z`. Lisensi: CC BY 4.0. `https://archive.ics.uci.edu/dataset/545/rice+cammeo+and+osmancik`.

[3] Cover, T., & Hart, P. (1967). Nearest neighbor pattern classification. #emph[IEEE Transactions on Information Theory], 13(1), 21-27.

[4] Breiman, L., Friedman, J. H., Olshen, R. A., & Stone, C. J. (1984). #emph[Classification and Regression Trees]. Wadsworth.

[5] Cortes, C., & Vapnik, V. (1995). Support-vector networks. #emph[Machine Learning], 20(3), 273-297.

[6] Sokolova, M., & Lapalme, G. (2009). A systematic analysis of performance measures for classification tasks. #emph[Information Processing & Management], 45(4), 427-437.

[7] Pedregosa, F., Varoquaux, G., Gramfort, A., Michel, V., Thirion, B., Grisel, O., et al. (2011). Scikit-learn: Machine learning in Python. #emph[Journal of Machine Learning Research], 12, 2825-2830.

[8] McNemar, Q. (1947). Note on the sampling error of the difference between correlated proportions or percentages. #emph[Psychometrika], 12(2), 153-157. DOI: `10.1007/BF02295996`.

[9] Nadeau, C., & Bengio, Y. (2003). Inference for the generalization error. #emph[Machine Learning], 52(3), 239-281.

[10] Fawcett, T. (2006). An introduction to ROC analysis. #emph[Pattern Recognition Letters], 27(8), 861-874.

[11] Hooker, G., Mentch, L., & Zhou, S. (2021). Unrestricted permutation forces extrapolation: Variable importance requires at least one more model, or there is no free variable importance. #emph[Statistics and Computing], 31(6), 82.

[12] Koklu, M., Cinar, I., & Taspinar, Y. S. (2021). Classification of rice varieties with deep learning methods. #emph[Computers and Electronics in Agriculture], 187, 106285.

[13] Badan Standardisasi Nasional. (2020). #emph[SNI 6128:2020 Beras]. Jakarta: BSN.

[14] Cawley, G. C., & Talbot, N. L. C. (2010). On over-fitting in model selection and subsequent selection bias in performance evaluation. #emph[Journal of Machine Learning Research], 11, 2079-2107.

// ============================================================================
// LAMPIRAN (HALAMAN BARU)
// ============================================================================
#pagebreak()
#set par(hanging-indent: 0em)
#set list(indent: 0.6em)

#heading(level: 1, numbering: none, outlined: true)[LAMPIRAN]

== Lampiran A: Berkas notebook dan artefak eksperimen

Seluruh eksperimen direproduksi tanpa galat pada berkas notebook dan luaran berikut di direktori kerja proyek:
#[
#set par(justify: false)
- *Notebook final:* `Topik1_Rice_Klasifikasi_Notebook_Final.ipynb` (67 sel; `execution_count` 1 sampai 31; dijalankan ulang dari awal tanpa galat pada Python 3.14.4).
- *Direktori artefak (`hasil_rice/`):* memuat 17 tabel CSV (`tabel_statistik_latih.csv`, `tabel_profil_kelas_latih.csv`, `tabel_cv_train.csv`, `tabel_cv_per_fold.csv`, `tabel_sensitivitas_fitur_cv.csv`, `tabel_uji.csv`, `confusion_matrix_terpilih.csv`, `classification_report_terpilih.csv`, `profil_kesalahan_4kelompok.csv`, `contoh_observasi_salah.csv`, `dt_feature_importance.csv`, `permutation_importance.csv`, `tabel_repeated_cv_per_lipatan.csv`, `tabel_repeated_cv_ringkas.csv`, `tabel_repeated_cv_uji_berpasangan.csv`, `tabel_roc_auc_uji.csv`, `grouped_permutation_importance.csv`), berkas ringkasan `ringkasan.txt`, serta 20 berkas visualisasi PNG di `hasil_rice/figures/`.
- *Repositori daring:* #link("https://github.com/rennoperations/proyek-akhir-ml-rice")[`https://github.com/rennoperations/proyek-akhir-ml-rice`] (notebook, artefak, dan sumber laporan).

Gambar L.1 sampai L.3 memperlihatkan cuplikan notebook final yang telah dijalankan dan halaman repositori proyek.

#figure(
  image("assets/lampiran/L1_notebook_awal.png", height: 19cm),
  caption: [Cuplikan bagian awal notebook final: identitas kelompok, sumber dataset resmi UCI, dan alur kerja.],
  kind: "lampiran",
  supplement: [Gambar],
  numbering: n => "L." + str(n),
  outlined: false,
)

#figure(
  image("assets/lampiran/L2_notebook_uji_ketahanan.png", height: 20cm),
  caption: [Cuplikan keluaran notebook pada Bagian 12 (uji ketahanan: #emph[repeated CV] dan uji berpasangan).],
  kind: "lampiran",
  supplement: [Gambar],
  numbering: n => "L." + str(n),
  outlined: false,
)

#figure(
  image("assets/lampiran/L3_repositori.png", width: 15cm),
  caption: [Halaman repositori GitHub proyek (`https://github.com/rennoperations/proyek-akhir-ml-rice`).],
  kind: "lampiran",
  supplement: [Gambar],
  numbering: n => "L." + str(n),
  outlined: false,
)
]

== Lampiran B: Tabel kontribusi anggota kelompok

Kelima anggota kelompok terlibat dalam diskusi pemilihan model, verifikasi akhir kode pada notebook, serta persiapan presentasi proyek akhir. Rincian kontribusi tiap anggota disajikan pada Tabel 14.

#figure(
  booktab(
    columns: (0.75cm, 4.35cm, 2.55cm, 1fr),
    align: (center, left, left, left),
    size: 8.8pt,
    table.header([*No.*], [*Nama*], [*NIM*], [*Kontribusi Nyata dalam Proyek*]),
    [1], [Sarah Aliyah], [M0405241016], [Perumusan masalah domain, verifikasi dokumentasi dan lisensi UCI ID 545, analisis eksploratif (rata-rata, median, korelasi, dan PCA data latih), serta penyusunan Bab 1 dan Bab 2 laporan.],
    [2], [Muhammad Ridho Dwi Kuncoro], [M0405241030], [Audit kualitas dan duplikasi dataset, desain #emph[stratified split] 80:20, penyusunan `Pipeline` prapemrosesan tanpa kebocoran data, rancangan validasi silang, serta penulisan Bab 3 laporan.],
    [3], [Nayla Shifa Aurelia], [M0405241060], [Implementasi #emph[baseline] `DummyClassifier`, pelatihan dan pencarian #emph[hyperparameter] KNN, #emph[Decision Tree], serta SVM (RBF), pemeriksaan batas #emph[grid], serta uji sensitivitas fitur pada data latih.],
    [4], [Ahmad Sauqhi Badrani], [M0405241068], [Eksekusi evaluasi tunggal pada data uji, perhitungan uji McNemar eksak antarkandidat, pemecahan analisis kesalahan empat kelompok beserta contoh sampel salah, serta interpretasi fitur pohon dan permutasi.],
    [5], [Muhammad Reza Ramadhan], [M0405241074], [Integrasi dan verifikasi ulang notebook final agar berjalan bersih dari awal sampai akhir, penyuntingan akhir laporan sesuai kaidah ilmiah dan panduan, serta integrasi materi presentasi.],
  ),
  caption: [Tabel kontribusi anggota kelompok (diurutkan berdasarkan NIM dari terendah ke tertinggi).],
) <tab_contrib>
