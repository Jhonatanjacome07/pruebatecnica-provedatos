<?php
// Encabezados (CORS y JSON)
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json; charset=UTF-8");
header("Access-Control-Allow-Methods: OPTIONS,GET,POST,PUT,DELETE");
header("Access-Control-Allow-Headers: Content-Type, Access-Control-Allow-Headers, Authorization, X-Requested-With");

if ($_SERVER['REQUEST_METHOD'] == 'OPTIONS') {
    http_response_code(200);
    exit(0);
}

// Cargar las dependencias
require_once __DIR__ . '/api/core/Database.php';
require_once __DIR__ . '/api/core/Router.php'; //

// Configuración de la BD
$dbConfig = [
    'host' => '127.0.0.1:3307', // Usar '127.0.0.1:3307' si el puerto es 3307 o directamente localhost
    'db'   => 'prueba_tecnica_db',
    'user' => 'root',
    'pass' => '' 
];

// Probar conexión e iniciar Router
try {
    $database = new Database($dbConfig);
    $db = $database->getConnection();

    // ---  ROUTER! ---
    $router = new Router($db);
    $router->handleRequest($_GET['url'] ?? '');

} catch (Exception $e) {
    // --- ¡ERROR! ---
    http_response_code(500);
    echo json_encode([
        "status" => "error",
        "mensaje" => $e->getMessage()
    ]);
    exit;
}