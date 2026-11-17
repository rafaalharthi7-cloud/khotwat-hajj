<?php
// يعرض صورة إثبات الاستحقاق: لصاحبها أو لفريق «verify» فقط (المجلد private_docs ممنوع فتحه مباشرة)
require_once 'includes/db_connect.php';
require_once 'includes/functions.php';
$me = current_user();
if (!$me) { http_response_code(403); exit; }
$uid = (int)($_GET['u'] ?? $me['user_id']);
if ($uid !== (int)$me['user_id'] && !(is_staff_role($me['role']) && staff_can($me['role'], 'verify'))) { http_response_code(403); exit; }
$doc = scalar("SELECT verify_doc FROM `USER` WHERE user_id = ?", 'i', [$uid]);
$path = $doc ? verify_dir() . '/' . basename($doc) : '';
if (!$path || !is_file($path)) { http_response_code(404); exit; }
$types = ['jpg' => 'image/jpeg', 'png' => 'image/png', 'webp' => 'image/webp', 'pdf' => 'application/pdf'];
header('Content-Type: ' . ($types[strtolower(pathinfo($path, PATHINFO_EXTENSION))] ?? 'application/octet-stream'));
header('Content-Disposition: inline');
header('Cache-Control: private, no-store');
header('X-Content-Type-Options: nosniff');
readfile($path);
