<?php 
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: POST, GET, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");
header("Content-Type: application/json; charset=UTF-8");

// اگر درخواست OPTIONS بود (preflight)، فقط هدرها را برگردان
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    exit(0);
}

$db = "flutteronlineshop";
$username = "root";
$password = "";
$host = "localhost";

$connection = mysqli_connect($host, $username, $password, $db);
if (!$connection) {
    echo "خطا در دیتابیس";
    exit();
}
mysqli_set_charset($connection, "utf8");

$selectQuery = "SELECT * FROM products";
$result = mysqli_query($connection, $selectQuery);
if (!$result) {
    echo "خطا در اجرای کوئری";
}
$products = array();
while ($row = mysqli_fetch_assoc($result)) {
    $products[] = $row;
}

echo json_encode($products);

mysqli_close($connection);

?>