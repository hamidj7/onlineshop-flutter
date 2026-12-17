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
$return["error"] = false;
$return["message"] = "";

$connection = mysqli_connect($host, $username, $password, $db);

$val = isset($_POST['username']) && isset($_POST['password']);
if ($val) {
    $username = $_POST['username'];
    $password = $_POST['password'];

    if (strlen($username) != 11) {
        $return["error"] = true;
        $return["message"] = "نام کاربری باید 11 رقم باشد";
    }
    $checkQuery = "SELECT * FROM users WHERE username = '$username'";
    $result_checkQuery = mysqli_query($connection, $checkQuery);
    if (mysqli_num_rows($result_checkQuery) > 0) {
        $return["error"] = true;
        $return["message"] = "نام کاربری قبلا ثبت شده است";
    }

    if ($return["error"] == false) {
        $username = mysqli_real_escape_string($connection, $username);
        $password = mysqli_real_escape_string($connection, $password);
        $insertQuery = "INSERT INTO users SET username ='$username', password = '$password'";
        $resultInsertQuery = mysqli_query($connection, $insertQuery);
        if ($resultInsertQuery) {
            $return["error"] = false;
            $return["message"] = "کاربر با موفقیت ثبت شد";
        } else {
            $return["error"] = true;
            $return["message"] = "ثبت کاربر با خطا مواجه شد";
        }
    }
} else {
    $return["error"] = true;
    $return["message"] = "لطفا نام کاربری و رمز عبور را به درستی وارد کنید";
}

mysqli_close($connection);
header('Content-Type: application/json');
echo json_encode($return);
