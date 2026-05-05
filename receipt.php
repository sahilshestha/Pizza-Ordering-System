<?php
include 'admin/db_connect.php';
session_start();

// Check if user is logged in
if (!isset($_SESSION['login_user_id'])) {
    echo "<script>alert('You are not logged in. Redirecting to home.'); location.replace('./')</script>";
    exit();
}

$user_id = $_SESSION['login_user_id'];

// Fetch user's email from user_info
$user_query = $conn->query("SELECT email FROM user_info WHERE user_id = '$user_id'");

if ($user_query && $user_query->num_rows > 0) {
    $user_data = $user_query->fetch_assoc();
    $user_email = $user_data['email'];

    // Fetch the latest order using the email
    $order = $conn->query("SELECT * FROM orders WHERE email = '$user_email' ORDER BY id DESC LIMIT 1");

    if ($order && $order->num_rows > 0) {
        $order_data = $order->fetch_assoc();
        $order_id = $order_data['id'];
        $total_price = 0;

        // Fetch order items
        $items = $conn->query("SELECT ol.qty, p.name AS product_name, p.price 
                               FROM order_list ol
                               JOIN product_list p ON ol.product_id = p.id
                               WHERE ol.order_id = '$order_id'");

        if ($items && $items->num_rows > 0) {
            while ($item = $items->fetch_assoc()) {
                $total_price += $item['price'] * $item['qty'];
                $order_items[] = $item;
            }
        } else {
            echo "<script>alert('No items found in the latest order. Redirecting to home.'); location.replace('./')</script>";
            exit();
        }
    } else {
        echo "<script>alert('No recent order found. Redirecting to home.'); location.replace('./')</script>";
        exit();
    }
} else {
    echo "<script>alert('User data not found. Redirecting to home.'); location.replace('./')</script>";
    exit();
}

// Insert into order_history
foreach ($order_items as $item) {
    $product_name = $conn->real_escape_string($item['product_name']);
    $qty = $item['qty'];
    $price = $item['price'];
    
    $conn->query("INSERT INTO order_history (user_id, order_id, product_name, qty, price, total_price) 
                  VALUES ('$user_id', '$order_id', '$product_name', '$qty', '$price', '$total_price')");
}

?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Receipt</title>
   

    <style>
        body {
            font-family: Arial, sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
            background-color:rgb(223, 223, 102);
           
           
        }
        .receipt {
            text-align: center;
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            width: 300px;
        }
        .receipt h2 {
            margin-bottom: 10px;
        }
        .items {
            text-align: left;
        }
        .total {
            font-weight: bold;
        }
        .back-button {
            margin-top: 20px;
            padding: 10px;
            background-color: #007bff;
            color: white;
            border: none;
            cursor: pointer;
            border-radius: 5px;
            
        }
        .receipt{
            background-image
            }
    </style>
   
</head>
<body>


    <div class="receipt">
        <h2>Crazy Over Pizza</h2>
        <p>Order Receipt</p>
        <div class="items">
            <?php foreach ($order_items as $item) { ?>
                <p><?php echo htmlspecialchars($item['product_name']) . " (x" . $item['qty'] . ") - $" . number_format($item['price'] * $item['qty'], 2); ?></p>
            <?php } ?>
        </div>
        <p class="total">Total: $<?php echo number_format($total_price, 2); ?></p>
        <button class="back-button" onclick="goHome()">Back to Home</button>
    </div>

    <script>
        function goHome() {
            window.location.href = "index.php";
        }
        
    </script>
</body>
</html>
