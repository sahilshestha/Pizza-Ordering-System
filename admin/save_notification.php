<?php
$servername = "localhost"; // Change if necessary
$username = "root"; // Change your DB username
$password = ""; // Change your DB password
$dbname = "opos_db"; // Change to your actual DB name

$conn = new mysqli($servername, $username, $password, $dbname);

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

$message = "Your order has been successfully processed!";

$sql = "INSERT INTO notifications (message) VALUES ('$message')";

if ($conn->query($sql) === TRUE) {
    echo json_encode(["status" => "success", "message" => "Notification saved successfully!"]);
} else {
    echo json_encode(["status" => "error", "message" => "Error saving notification: " . $conn->error]);
}

$conn->close();
?>

<div class="modal-footer">
    <button type="button" class="btn btn-primary" id="confirm">Continue</button>
    <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
</div>

<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
    $(document).ready(function () {
        $("#confirm").click(function () {
            $.ajax({
                url: "save_notification.php", // Ensure this path is correct
                type: "POST",
                success: function (response) {
                    let result = JSON.parse(response);
                    if (result.status === "success") {
                        alert(result.message); // Show success notification
                    } else {
                        alert("Error: " + result.message);
                    }
                }
            });
        });
    });
</script>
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


<?php
header('Content-Type: application/json');

$servername = "localhost";
$username = "root";
$password = "";
$dbname = "opos_db";

$conn = new mysqli($servername, $username, $password, $dbname);

if ($conn->connect_error) {
    die(json_encode(["status" => "error", "message" => "Database connection failed!"]));
}

// Get message from AJAX request (optional if dynamic messages are needed)
$message = isset($_POST['message']) ? $_POST['message'] : "Your order has been successfully processed!";

$sql = "INSERT INTO notifications (message) VALUES ('$message')";

if ($conn->query($sql) === TRUE) {
    echo json_encode(["status" => "success", "message" => "Notification saved successfully!"]);
} else {
    echo json_encode(["status" => "error", "message" => "Error saving notification: " . $conn->error]);
}

$conn->close();
?>
