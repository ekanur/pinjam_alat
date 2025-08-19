<?php

$dsn = "mysql:host=localhost;dbname=pinjam_alat;charset=UTF8";

try {
    // gunakan user:password selain root
    $pdo = new PDO($dsn, "phpmyadmin", "123");
} catch (PDOException $e) {
    echo $e->getMessage();
}
// var_dump($pdo); //mengecek isi suatu variable

//1. menggunakan PDO
//2. user yang digunakan adl user non-root
