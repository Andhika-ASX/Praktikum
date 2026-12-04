# ==============================================================================
# Judul  : Pembuatan Fungsi untuk Struktur Sekuensial dan Percabangan di R
# Materi : Function, Struktur Sekuensial, If-Else, dan Switch
# ==============================================================================

# ------------------------------------------------------------------------------
# 1. STRUKTUR SEKUENSIAL (Menghitung Keliling Persegi Panjang)
# ------------------------------------------------------------------------------
kelilingpersegipanjang <- function(panjang, lebar) {
  keliling <- 2 * (panjang + lebar)
  cat("Keliling dari persegi panjang tersebut adalah =", keliling, "\n")
}

# Contoh pemanggilan fungsi
kelilingpersegipanjang(4, 5)


# ------------------------------------------------------------------------------
# 2. PERCABANGAN IF - ELSE IF - ELSE (Konversi Nilai Angka ke Huruf)
# ------------------------------------------------------------------------------
HitungNilai <- function(nilai) {
  if (nilai > 100 | nilai < 0) {
    sprintf("Nilai harus 0-100")
  } else {
    if (nilai >= 80) {
      sprintf("A")
    } else if (nilai >= 70) {
      sprintf("B")
    } else if (nilai >= 60) {
      sprintf("C")
    } else if (nilai >= 50) {
      sprintf("D")
    } else {
      sprintf("E")
    }
  }
}

# Contoh pemanggilan fungsi
HitungNilai(82)
HitungNilai(40)


# ------------------------------------------------------------------------------
# 3. PERCABANGAN INTERAKTIF DENGAN INPUT PENGGUNA (Luas & Volume Tabung)
# ------------------------------------------------------------------------------
tabung <- function(r, t) {
  cat("Informasi Pilihan Anda:\n")
  cat("\tTekan L untuk menghitung luas permukaan tabung\n")
  cat("\tTekan V untuk menghitung volume tabung\n")
  
  pilih <- toupper(readline("Masukkan pilihan Anda (L/V) = "))
  
  if (pilih == "L") {
    ltabung <- 2 * 3.14 * r * (r + t)
    cat("Luas permukaan tabung dengan jari-jari", r, "dan tinggi", t, "adalah", ltabung, "\n")
  } else if (pilih == "V") {
    vtabung <- 3.14 * r^2 * t
    cat("Volume tabung dengan jari-jari", r, "dan tinggi", t, "adalah", vtabung, "\n")
  } else {
    cat("Maaf... pilihan Anda tidak tersedia\n")
  }
}

# Contoh pemanggilan fungsi
tabung(8, 2)


# ------------------------------------------------------------------------------
# 4. PERCABANGAN SWITCH (Klasifikasi Jenis Bilangan)
# ------------------------------------------------------------------------------
jenisBil <- function(n) {
  switch(
    n,
    "ganjil" = c(1, 3, 5, 7),
    "genap"  = c(2, 4, 6, 8),
    "bulat"  = c(-1, 0, 1, 2),
    "prima"  = c(11, 13, 17, 19)
  )
}

# Contoh pemanggilan fungsi
jenisBil("ganjil")
