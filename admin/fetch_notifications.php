<?php
include('admin/db_connect.php'); // Database connection

session_start();
if (isset($_SESSION['login_user_id'])) {
    $user_id = $_SESSION['login_user_id'];
    $notifications = $conn->query("SELECT * FROM notifications WHERE user_id='$user_id' AND status='unread'");

    $response = [];
    while ($notif = $notifications->fetch_assoc()) {
        $response[] = $notif;

        // Mark notification as read after fetching
        $conn->query("UPDATE notifications SET status='read' WHERE id='{$notif['id']}'");
    }
    echo json_encode($response);
}
?>
