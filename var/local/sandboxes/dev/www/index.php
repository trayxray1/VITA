<?php
header('Content-Type: application/json');
$info = [
	'app' => 'vita-test',
	'php_version' => PHP_VERSION,
	'sapi' => php_sapi_name(),
	'time' => date('c'),
];
echo json_encode($info, JSON_PRETTY_PRINT | JSON_UNESCAPED_SLASHES); 