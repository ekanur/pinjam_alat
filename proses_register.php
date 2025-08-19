<?php
// panggil file koneksi untuk file php yang membutuhkan akses ke db
include "koneksi.php";

// menampung data yang diinputkan melalui form
$nama_lengkap   = $_POST['nama_lengkap'];
$username       = $_POST['username'];
$password       = $_POST['password'];
$kelas          = $_POST['kelas'];


//Tambahkan data yang didapat dari form ke database
$query = "insert into user(nama_lengkap, kelas, tipe_user, username, password) values (?, ?, ?, ?, ?)";

$proses = $pdo->prepare($query);
$proses->execute([$nama_lengkap, $kelas, "siswa", $username, $password]);