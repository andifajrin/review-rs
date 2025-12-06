<?php
include "db.php";

$nama   = $_POST['nama'];
$rating = (int) $_POST['rating'];
$pesan  = $_POST['pesan'];

$stmt = $conn->prepare("INSERT INTO reviews (nama, rating, pesan) VALUES (?, ?, ?)");
$stmt->bind_param("sis", $nama, $rating, $pesan);
$stmt->execute();

if ($rating >= 4) {
    $google_review_url = "https://search.google.com/local/writereview?placeid=ChIJA8rWu-bivi0R1FXKk1Ct5JE"; 
    header("Location: $google_review_url");
    exit;
} else {
    echo "<div style='text-align:center;margin-top:50px;'>
            <h3>Terima kasih atas review Anda 🙏</h3>
            <p>Review ini akan kami gunakan untuk perbaikan layanan.</p>
            <a href='index.php'>Kembali</a>
          </div>";
}
