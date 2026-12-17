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
$return = array();
$return["error"] = false;
$return["message"] = "";
$connection = mysqli_connect($host, $username, $password, $db);

if (!$connection) {
    $return["error"] = true;
    $return["message"] = "اتصال به سرور برقرار نشد!!!";
}

$value = isset($_POST["username"]) && isset($_POST["password"]);
if ($value) {
    $username = $_POST["username"];
    $password = $_POST["password"];
    if (strlen($username) != 11 || !is_numeric($username)) {
        $return["error"] = true;
        $return["message"] = "نام کاربری باید 11 رقم باشد و فقط عدد باشد";
    }
    if ($return["error"] == false) {
        $checkUserQuery = "SELECT * FROM users WHERE username ='$username' AND password = '$password'";
        $checkUserQuery = mysqli_query($connection, $checkUserQuery);
        if (mysqli_num_rows($checkUserQuery) > 0) {
            $row = mysqli_fetch_assoc($checkUserQuery);
            if ($row) {
                $return["id"] = $row["id"];
                $return["username"] = $row["username"];
                $return["password"] = $row["password"];
            }

            $return["error"] = false;
            $return["message"] = "با موفقیت وارد شدید";
        } else {
            $return["error"] = true;
            $return["message"] = "نام کاربری یا رمز عبور اشتباه است";
        }
    }
} else {
    $return["error"] = true;
    $return["message"] = "لطفا نام کاربری و رمز عبور را به درستی وارد کنید";
}

mysqli_close($connection);
header("Content-Type: application/json");
echo json_encode($return);
