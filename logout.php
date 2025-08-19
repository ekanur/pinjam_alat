<?php
session_start();

session_unset();
session_destroy(); //hapus session dari proses_login.php

header("location: login.php"); //redirect ke halaman login.php
?>