<?php
session_start();
include('admin/db_connect.php');

if (isset($_POST['order_id'])) {
    $order_id = $_POST['order_id'];

    // Update order status to confirmed
    $update = $conn->query("UPDATE orders SET status = 'Confirmed' WHERE id = $order_id");

    if ($update) {
        // Insert notification for the user
        $conn->query("INSERT INTO notifications (user_id, order_id, message, status) 
                      SELECT user_id, $order_id, 'Your order has been confirmed!', 0 FROM orders WHERE id = $order_id");

        echo "success";
    } else {
        echo "error";
    }
}
?>
