<?php session_start(); ?> 
<!-- pemanggilan session_start karena ingin menggunakan variable $_SESSION -->
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Halaman Dashboard</title>
</head>
<link rel="stylesheet" href="style.css">
<body>
    <div id="menu">
        <ul>
            <li><h3>PinjamAlat Apps</h3></li>
            <li><a href="dashboard.php">Home</a></li>
            <li><a href="user.php">Profile</a></li>
            <li><a href="logout.php">Logout</a></li>
        </ul>
    </div>

    <h1>Selamat Datang, <?php echo $_SESSION['username'] ?></h1>
</body>
</html>