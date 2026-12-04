# ==============================================================================
# Judul  : Jenis-Jenis Struktur Data Objek di R
# Materi : Vektor, Matriks, Data Frame, dan List (Dataset Morfometri Burung)
# ==============================================================================

# ------------------------------------------------------------------------------
# 1. VEKTOR (VECTOR)
# ------------------------------------------------------------------------------
Wingcrd <- c(59, 55, 53.5, 55, 52.5, 57.5, 53, 55)
Wingcrd                # Menampilkan seluruh elemen vektor Wingcrd
mode(Wingcrd)          # Mengecek tipe data objek
length(Wingcrd)        # Mengecek jumlah elemen

# Indexing & Slicing Vektor
Wingcrd[1]             # Elemen pertama
Wingcrd[c(2, 8)]       # Elemen ke-2 dan ke-8
Wingcrd[-3]            # Semua elemen kecuali elemen ke-3
Wingcrd[-c(4, 5)]      # Semua elemen kecuali elemen ke-4 dan ke-5
Wingcrd[Wingcrd > 57]  # Elemen dengan nilai lebih besar dari 57

# Membuat vektor variabel lainnya
Tarsus <- c(22.3, 19.7, 20.8, 20.3, 20.8, 21.5, 20.6, 21.5)
Tarsus
mode(Tarsus)
length(Tarsus)

Head <- c(31.2, 20.4, 30.6, 30.3, 30.3, 30.8, 32.5, NA)
Head

Wt <- c(9.5, 13.8, 14.8, 15.2, 15.5, 15.6, 15.6, 15.7)
Wt

# Menggabungkan seluruh vektor menjadi satu vektor panjang
BirdData <- c(Wingcrd, Tarsus, Head, Wt)
BirdData


# ------------------------------------------------------------------------------
# 2. MATRIKS (MATRIX)
# ------------------------------------------------------------------------------
# Cara 1: Mengisi matriks kosong per kolom (ordo 8x4)
Dmat <- matrix(nrow = 8, ncol = 4)
Dmat[, 1] <- c(59, 55, 53.5, 55, 52.5, 57.5, 53, 55)        # Data Wingcrd
Dmat[, 2] <- c(22.3, 19.7, 20.8, 20.3, 20.8, 21.5, 20.6, 21.5) # Data Tarsus
Dmat[, 3] <- c(31.2, 30.4, 30.6, 30.3, 30.3, 30.8, 32.5, NA)   # Data Head
Dmat[, 4] <- c(9.5, 13.8, 14.8, 15.2, 15.5, 15.6, 15.6, 15.7)  # Data Wt
Dmat

# Cara 2: Membuat matriks dari vektor gabungan dan cbind()
MatriksBird <- matrix(BirdData, nrow = 8, ncol = 4)
MatriksBird

MatriksBird <- as.matrix(cbind(Wingcrd, Tarsus, Head, Wt)) # Otomatis memberi nama kolom
MatriksBird

# Mengubah nilai spesifik (baris ke-8, kolom ke-3)
MatriksBird[8, 3] <- 31.5
MatriksBird

# Operasi Aritmatika & Aljabar Matriks
MatriksBird * MatriksBird                  # Perkalian antar elemen (element-wise)

Matriks_A <- matrix(c(1:32), nrow = 4, ncol = 8)
Matriks_A

perkalianmatriks <- MatriksBird %*% Matriks_A # Perkalian matriks
perkalianmatriks

outer <- MatriksBird %o% MatriksBird       # Outer product
t(MatriksBird)                             # Transpose matriks

Matriks_B <- matrix(c(5, 4, 7, 9), nrow = 2)
Matriks_B

invers <- solve(Matriks_B)                 # Invers matriks
invers
crossprod(Matriks_B)                       # Cross-product matriks


# ------------------------------------------------------------------------------
# 3. DATA FRAME
# ------------------------------------------------------------------------------
Dfrm <- data.frame(Wc = Wingcrd, TS = Tarsus, HD = Head, W = Wt)
Dfrm

# Mengakses elemen Data Frame
Dfrm[8, 2]                 # Elemen baris ke-8, kolom ke-2
Dfrm["W"]                  # Kolom W (output tetap berupa data frame)
Dfrm[, 4]                  # Kolom ke-4 (output berubah menjadi vektor)

# Mempertahankan format data frame saat mengambil satu kolom
as.data.frame(Dfrm[, 4])

cek <- as.data.frame(Dfrm[, 4])
names(cek) <- "W"
cek


# ------------------------------------------------------------------------------
# 4. LIST
# ------------------------------------------------------------------------------
VarNames <- c("Wingcrd", "Tarsus", "Head", "Wt")
Id <- rep(VarNames, each = 8)              # Mengulang tiap nama variabel 8 kali
Z <- cbind(Wingcrd, Tarsus, Head, Wt)

# Menggabungkan berbagai tipe objek ke dalam satu List
AllData <- list(
  DataUnggas = BirdData,
  Kode       = Id,
  Matriksnya = Z,
  NamaKolom  = VarNames
)

AllData
mode(AllData)
length(AllData)
