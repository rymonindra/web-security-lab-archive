<?php
// Copy values from your local config; never commit real credentials.
$host = "localhost";
$user = getenv('DB_USER') ?: 'your_db_user';
$password = getenv('DB_PASS') ?: 'your_db_password';
$database = "cyber_lab";

$conn = mysqli_connect($host, $user, $password, $database);
if (!$conn) {
    die("Database connection failed: " . mysqli_connect_error());
}
session_start();
?>
