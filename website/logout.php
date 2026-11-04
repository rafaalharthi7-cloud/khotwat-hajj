<?php
require_once 'config/db.php';
require_once 'includes/functions.php';
$lang = $_SESSION['lang'] ?? 'ar';
$_SESSION = [];
session_destroy();
session_start();
$_SESSION['lang'] = $lang;
header('Location: index.php');
exit;
