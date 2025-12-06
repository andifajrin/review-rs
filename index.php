<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Review Rumah Sakit</title>
    <meta name="viewport" content="width=device-width, initial-scale=1"> <!-- penting untuk mobile -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
    <style>
        body {
            background: #f8f9fa;
            font-size: 1.1rem; /* font agak besar */
        }
        .card {
            border-radius: 15px; /* sudut membulat */
        }
        .card-header {
            font-size: 1.7rem;
            font-weight: bold;
            text-align: center;
        }
        .form-control {
            font-size: 1.3rem;
            padding: 12px; /* lebih lega */
        }
        button {
            font-size: 1.1rem;
            padding: 12px;
            border-radius: 10px;
        }
    </style>
</head>
<body>

<div class="container mt-4">
    <div class="row justify-content-center">
        <div class="col-lg-6 col-md-8 col-sm-12"> <!-- penuh di HP, tengah di desktop -->
            <div class="card shadow">
                <div style="text-align: center" bg-success><img src="hermina.jpg"></div>
                <div class="card-header bg-success text-white">
                    FORM ULASAN RS HERMINA MAKASSAR
                </div>
                <div class="card-body">
                    <form method="POST" action="submit.php">
                        <div class="form-group">
                            <label for="nama">Nama:</label>
                            <input type="text" id="nama" name="nama" class="form-control" placeholder="Masukkan nama Anda" required>
                        </div>
                        <div class="form-group">
                            <label for="rating">Rating (1-5):</label>
                            <select id="rating" name="rating" class="form-control" required>
                                <option value="">-- Pilih --</option>
                                <option value="1">⭐ Sangat Buruk</option>
                                <option value="2">⭐⭐ Buruk</option>
                                <option value="3">⭐⭐⭐ Cukup</option>
                                <option value="4">⭐⭐⭐⭐ Baik</option>
                                <option value="5">⭐⭐⭐⭐⭐ Sangat Baik</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="pesan">Pesan & Kesan:</label>
                            <textarea id="pesan" name="pesan" class="form-control" rows="4" placeholder="Tuliskan pesan dan kesan Anda..." required></textarea>
                        </div>
                        <button type="submit" class="btn btn-success btn-block" style="border-radius: 20px; font-size: 1.3rem; font-weight: bold" >
                            Kirim Review ✅ 
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>
