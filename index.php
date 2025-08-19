<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PinjamAlat Apps: Solusi kebutuhan Peminjaman Alat</title>
</head>
<body>
    <h1>PinjamAlat Apps</h1>

<?php
//memanggil file koneksi.php
include "koneksi.php";

//query menampilkan semua data pada tabel alat
$sql = "select * from alat";

//menjalankan query melalu methode query()
$statement = $pdo->query($sql);

//menampung hasil query yg telah dijalankan sebelumnya
$data = $statement->fetchAll();

//menampilkan data yang diperoleh ke halaman web
foreach ($data as $alat) {
    echo "
    <img src='img/".$alat["gambar"]."' width='120px' height='80px'/>
    <p><strong>".$alat["nama_alat"]."</strong></p>
    <ul>
    <li>Jumlah : ".$alat["quantity"]."</li>
    <li>kondisi : ".$alat["kondisi"]."</li>
    <li>".$alat['deskripsi']."</li>
    </ul>
    ";
}

?>
</body>
</html>