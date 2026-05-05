<?php
$conn = new mysqli("localhost", "root", "", "opos_db");

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

$sql = "SELECT * FROM notifications ORDER BY created_at DESC";
$result = $conn->query($sql);

while ($row = $result->fetch_assoc()) {
    echo "<p>" . $row["message"] . " - " . $row["created_at"] . "</p>";
}

$conn->close();
?>
