<?php
// Copy values from your local config; never commit real credentials.
$host = "localhost";
$user = getenv('DB_USER') ?: 'your_db_user';
$password = getenv('DB_PASS') ?: 'your_db_password';
$database = "cyber_lab";

$conn = new mysqli($host, $user, $password, $database);

if ($conn->connect_error) {
    die("Database Connection Failed: " . $conn->connect_error);
}
?>
