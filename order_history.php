<?php
include 'admin/db_connect.php';
session_start();

if (!isset($_SESSION['login_user_id'])) {
    echo "<script>alert('You are not logged in. Redirecting to home.'); location.replace('./')</script>";
    exit();
}

$user_id = $_SESSION['login_user_id'];

$history = $conn->query("SELECT * FROM order_history WHERE user_id = '$user_id' ORDER BY created_at DESC");
?>

<!DOCTYPE html>
<html>
<head>
    <title>Your Order History</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            padding: 30px;
            background-color:rgb(218, 219, 216);
        }
        h2 {
            text-align: center;
        }
        .order-box {
            background: white;
            padding: 20px;
            margin: 10px auto;
            max-width: 600px;
            border-radius: 10px;
            box-shadow: 0px 0px 10px rgba(0,0,0,0.1);
        }
        .order-box p {
            margin: 5px 0;
        }
        .bottom-button {
            position: centre;
            bottom: 20px;
            left: 50%;
            transform: translateX(-50%);
}

.back-button {
    padding: 10px 20px;
    background-color: #007bff;
    color: white;
    border: none;
    cursor: pointer;
    border-radius: 5px;
}
    </style>

    <div>
    <button class="back-button" onclick="goHome()">Back to Home</button>
    </div>
    
    <script>
        function goHome() {
            window.location.href = "index.php";
        }
        
    </script>
    
</head>
<body>

<h2>Your Order History</h2>

<?php
if ($history && $history->num_rows > 0) {
    $orders = [];

    // Group items by order_id
    while ($row = $history->fetch_assoc()) {
        $order_id = $row['order_id'];
        if (!isset($orders[$order_id])) {
            $orders[$order_id] = [
                'created_at' => $row['created_at'],
                'total_price' => $row['total_price'],
                'items' => []
            ];
        }
        $orders[$order_id]['items'][] = [
            'product_name' => $row['product_name'],
            'qty' => $row['qty'],
            'price' => $row['price']
        ];
    }

    // Display grouped orders
    foreach ($orders as $order_id => $order) {
        echo "<div class='order-box'>";
        echo "<h3>Order ID: {$order_id}</h3>";
        echo "<p><strong>Date:</strong> " . $order['created_at'] . "</p>";
        echo "<hr>";

        foreach ($order['items'] as $item) {
            echo "<p><strong>Product:</strong> " . $item['product_name'] . " ($" . number_format($item['price'], 2) . ")</p>";
            echo "<p><strong>Quantity:</strong> " . $item['qty'] . "</p>";
            echo "<p><strong>Price:</strong> $" . number_format($item['price'], 2) . "</p>";
            echo "<hr>";
        }

        echo "<p><strong>Total Price:</strong> $" . number_format($order['total_price'], 2) . "</p>";
        echo "</div><br>";
    }

} else {
    echo "<p style='text-align:center;'>No order history found.</p>";
}
?>


</body>
</html>
