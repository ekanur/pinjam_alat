<?php

session_start(); //pembuatan session di baris awal kode memanggil session_start()
ini_set( "session.gc_maxlifetime", 5 );
ini_set( "session.cookie_lifetime", 5 );


include "koneksi.php";

$username = $_POST["name"]; //membuat variable $username utk menampung input pada username
$psw = $_POST["password"]; //membuat variable $psw utk menampung input pada password

$query = "select * from user where username = '".$username."' AND password = '".$psw."'";

$run_query = $pdo->query($query);
$data = $run_query->fetchAll();

// var_dump($data);

if($data != null){
    $_SESSION['username'] = $data[0]["username"]; //pembuatan session bernama $_SESSION['username']
    $_SESSION['nama_lengkap'] = $data[0]["nama_lengkap"];
    $_SESSION['id'] = $data[0]["id"];

    header("location: dashboard.php"); //redirect ke file dashboard.php

}else{
    header("location: login.php");
}